<?php
namespace App\Http\Controllers\Api;

use App\Models\Circles\Circle;
use App\Models\Circles\CircleDirectInvitation;
use App\Models\Circles\CircleMember;
use App\Services\NotificationDispatcher;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class DirectInvitationController
{
    protected function currentUser(Request $request)
    {
        $u = $request->attributes->get('app_user');
        if (!$u) abort(401, 'Unauthenticated');
        return $u;
    }

    protected function maskEmail(string $email): string
    {
        $parts = explode('@', $email);
        if (count($parts) !== 2) return '***';
        $local = $parts[0];
        $domain = $parts[1];
        if (strlen($local) <= 2) {
            return $local[0] . '***@' . $domain;
        }
        return substr($local, 0, 1) . str_repeat('*', max(1, strlen($local) - 2)) . substr($local, -1) . '@' . $domain;
    }

    // GET /api/v1/circles/{uuid}/search-user?email=xxx
    public function searchUser(Request $request, string $circleUuid)
    {
        $current = $this->currentUser($request);
        $circle = Circle::where('uuid', $circleUuid)->firstOrFail();

        // Only owner/admin can search
        $myRole = DB::table('circle_members')
            ->where('circle_id', $circle->id)
            ->where('user_id', $current->id)
            ->where('status', 'active')
            ->whereIn('role', ['owner', 'admin'])
            ->value('role');
        if (!$myRole) abort(403, 'فقط القائد أو المشرف يمكنه البحث عن أعضاء');

        $data = $request->validate(['email' => 'required|string|min:3|max:150']);
        $term = trim(strtolower($data['email']));

        $users = DB::table('app_users')
            ->where(function ($q) use ($term) {
                $q->whereRaw('LOWER(email) LIKE ?', ["%{$term}%"])
                  ->orWhereRaw('LOWER(name) LIKE ?', ["%{$term}%"]);
            })
            ->where('id', '!=', $current->id)
            ->select('id', 'name', 'email')
            ->limit(15)
            ->get();

        $users = $users->map(function ($u) use ($circle) {
            $isMember = DB::table('circle_members')
                ->where('circle_id', $circle->id)
                ->where('user_id', $u->id)
                ->where('status', 'active')
                ->exists();

            $hasPending = DB::table('circle_direct_invitations')
                ->where('circle_id', $circle->id)
                ->where('invited_user_id', $u->id)
                ->where('status', 'pending')
                ->exists();

            return [
                'id' => $u->id,
                'name' => $u->name,
                'email_masked' => $this->maskEmail($u->email),
                'is_member' => $isMember,
                'has_pending_invitation' => $hasPending,
            ];
        });

        return response()->json(['success' => true, 'data' => $users]);
    }

    // POST /api/v1/circles/{uuid}/direct-invitations
    public function send(Request $request, string $circleUuid)
    {
        $current = $this->currentUser($request);
        $circle = Circle::where('uuid', $circleUuid)->firstOrFail();

        $myRole = DB::table('circle_members')
            ->where('circle_id', $circle->id)
            ->where('user_id', $current->id)
            ->where('status', 'active')
            ->whereIn('role', ['owner', 'admin'])
            ->value('role');
        if (!$myRole) abort(403, 'فقط القائد أو المشرف يمكنه إرسال دعوات');

        $data = $request->validate([
            'user_id' => 'required|integer|exists:app_users,id',
            'message' => 'nullable|string|max:500',
        ]);

        $targetId = (int) $data['user_id'];
        if ($targetId === (int) $current->id) abort(422, 'لا يمكنك دعوة نفسك');

        $alreadyMember = DB::table('circle_members')
            ->where('circle_id', $circle->id)
            ->where('user_id', $targetId)
            ->where('status', 'active')
            ->exists();
        if ($alreadyMember) abort(409, 'المستخدم عضو بالفعل في الدائرة');

        $existingPending = CircleDirectInvitation::where('circle_id', $circle->id)
            ->where('invited_user_id', $targetId)
            ->where('status', 'pending')
            ->where(function ($q) {
                $q->whereNull('expires_at')->orWhere('expires_at', '>', now());
            })
            ->exists();
        if ($existingPending) abort(409, 'دعوة معلقة موجودة بالفعل لهذا المستخدم');

        $pendingCount = CircleDirectInvitation::where('circle_id', $circle->id)
            ->where('status', 'pending')
            ->count();
        if ($pendingCount >= 50) abort(429, 'تجاوزت الحد الأقصى للدعوات المعلقة (50)');

        $invitation = CircleDirectInvitation::create([
            'circle_id' => $circle->id,
            'invited_user_id' => $targetId,
            'invited_by' => $current->id,
            'status' => 'pending',
            'message' => $data['message'] ?? null,
            'expires_at' => now()->addDays(7),
        ]);

        return response()->json([
            'success' => true,
            'message' => 'تم إرسال الدعوة',
            'data' => ['uuid' => $invitation->uuid],
        ]);
    }

    // GET /api/v1/me/invitations
    public function myInvitations(Request $request)
    {
        $current = $this->currentUser($request);

        $invitations = CircleDirectInvitation::where('invited_user_id', $current->id)
            ->where('status', 'pending')
            ->where(function ($q) {
                $q->whereNull('expires_at')->orWhere('expires_at', '>', now());
            })
            ->orderByDesc('created_at')
            ->get()
            ->map(function ($inv) {
                $circle = DB::table('circles')->find($inv->circle_id);
                $inviter = DB::table('app_users')->find($inv->invited_by);
                return [
                    'uuid' => $inv->uuid,
                    'circle_id' => $inv->circle_id,
                    'circle_name' => $circle->name ?? '?',
                    'circle_uuid' => $circle->uuid ?? '',
                    'circle_type' => $circle->type_id ?? null,
                    'inviter_name' => $inviter->name ?? '?',
                    'message' => $inv->message,
                    'expires_at' => $inv->expires_at,
                    'created_at' => $inv->created_at,
                ];
            });

        return response()->json(['success' => true, 'data' => $invitations]);
    }

    // POST /api/v1/me/invitations/{uuid}/accept
    public function accept(Request $request, string $invitationUuid)
    {
        $current = $this->currentUser($request);
        $invitation = CircleDirectInvitation::where('uuid', $invitationUuid)->firstOrFail();

        if ((int) $invitation->invited_user_id !== (int) $current->id) {
            abort(403, 'هذه الدعوة ليست لك');
        }
        if ($invitation->status !== 'pending') {
            abort(409, 'الدعوة لم تعد صالحة');
        }
        if ($invitation->expires_at && $invitation->expires_at < now()) {
            $invitation->update(['status' => 'expired']);
            abort(410, 'انتهت صلاحية الدعوة');
        }

        // تحقق: هل أصبح عضواً بالفعل؟
        $alreadyMember = DB::table('circle_members')
            ->where('circle_id', $invitation->circle_id)
            ->where('user_id', $current->id)
            ->where('status', 'active')
            ->exists();
        if ($alreadyMember) {
            $invitation->update(['status' => 'accepted', 'accepted_at' => now()]);
            abort(409, 'أنت عضو بالفعل في هذه الدائرة');
        }

        $invitation->update([
            'status' => 'accepted',
            'accepted_at' => now(),
        ]);

        // إضافة العضو (Eloquent → يُطلق Observer → يُشعر المالك)
        try {
            CircleMember::create([
                'uuid' => (string) Str::uuid(),
                'circle_id' => $invitation->circle_id,
                'user_id' => $current->id,
                'role' => 'member',
                'status' => 'active',
                'joined_at' => now(),
            ]);
        } catch (\Throwable $e) {
            \Log::error('Failed to add member on direct invitation accept', ['err' => $e->getMessage(), 'invitation' => $invitationUuid]);
        }

        // إشعار للداعي (إن كان غير المالك)
        try {
            app(NotificationDispatcher::class)->directInvitationAccepted((int) $invitation->id);
        } catch (\Throwable $e) {
            \Log::warning('Accepted notification failed', ['err' => $e->getMessage()]);
        }

        return response()->json(['success' => true, 'message' => 'تم قبول الدعوة']);
    }

    // POST /api/v1/me/invitations/{uuid}/decline
    public function decline(Request $request, string $invitationUuid)
    {
        $current = $this->currentUser($request);
        $invitation = CircleDirectInvitation::where('uuid', $invitationUuid)->firstOrFail();

        if ((int) $invitation->invited_user_id !== (int) $current->id) {
            abort(403, 'هذه الدعوة ليست لك');
        }
        if ($invitation->status !== 'pending') {
            abort(409, 'الدعوة لم تعد صالحة');
        }

        $invitation->update([
            'status' => 'declined',
            'declined_at' => now(),
        ]);

        // إشعار للداعي
        try {
            app(NotificationDispatcher::class)->directInvitationDeclined((int) $invitation->id);
        } catch (\Throwable $e) {
            \Log::warning('Declined notification failed', ['err' => $e->getMessage()]);
        }

        return response()->json(['success' => true, 'message' => 'تم رفض الدعوة']);
    }
}
