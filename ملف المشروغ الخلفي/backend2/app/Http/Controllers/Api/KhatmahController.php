<?php
namespace App\Http\Controllers\Api;

use App\Models\Circles\KhatmahAssignment;
use App\Models\Circles\KhatmahSession;
use App\Services\NotificationDispatcher;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class KhatmahController
{
    protected function currentUser(Request $request)
    {
        $u = $request->attributes->get('app_user');
        if (!$u) abort(401, 'Unauthenticated');
        return $u;
    }

    protected function assertMember(int $circleId, int $userId): void
    {
        $ok = DB::table('circle_members')
            ->where('circle_id', $circleId)->where('user_id', $userId)
            ->where('status', 'active')->exists();
        if (!$ok) abort(403, 'أنت لست عضواً في هذه الدائرة');
    }

    protected function assertOwnerOrAdmin(int $circleId, int $userId): void
    {
        $role = DB::table('circle_members')
            ->where('circle_id', $circleId)->where('user_id', $userId)
            ->where('status', 'active')->whereIn('role', ['owner', 'admin'])
            ->value('role');
        if (!$role) abort(403, 'فقط القائد أو المشرف يمكنه إدارة الختمة');
    }

    // ═══════════════════════════════════════════════════════
    // POST /api/v1/circles/{uuid}/khatmahs
    // إنشاء ختمة + توزيع تلقائي
    // ═══════════════════════════════════════════════════════
    public function create(Request $request, string $circleUuid)
    {
        $current = $this->currentUser($request);

        $circle = DB::table('circles')->where('uuid', $circleUuid)->first();
        if (!$circle) abort(404, 'الدائرة غير موجودة');
        $this->assertOwnerOrAdmin((int) $circle->id, (int) $current->id);

        $data = $request->validate([
            'title' => 'required|string|max:200',
            'description' => 'nullable|string|max:1000',
            'deadline_at' => 'nullable|date|after:today',
        ]);

        // الأعضاء النشطون
        $memberIds = DB::table('circle_members')
            ->where('circle_id', $circle->id)
            ->where('status', 'active')
            ->pluck('user_id')->toArray();

        if (count($memberIds) === 0) abort(422, 'لا يوجد أعضاء نشطون في الدائرة');

        $session = null;
        DB::transaction(function () use ($circle, $current, $data, $memberIds, &$session) {
            $session = KhatmahSession::create([
                'circle_id' => $circle->id,
                'created_by' => $current->id,
                'title' => $data['title'],
                'description' => $data['description'] ?? null,
                'total_parts' => 30,
                'completed_parts' => 0,
                'status' => 'active',
                'started_at' => now(),
                'deadline_at' => $data['deadline_at'] ?? null,
            ]);

            // توزيع الأجزاء بالتساوي على الأعضاء
            // عضو واحد قد يأخذ أكثر من جزء
            $memberCount = count($memberIds);
            for ($part = 1; $part <= 30; $part++) {
                $ownerId = $memberIds[($part - 1) % $memberCount];
                KhatmahAssignment::create([
                    'khatmah_id' => $session->id,
                    'user_id' => $ownerId,
                    'part_number' => $part,
                    'status' => 'pending',
                ]);
            }
        });

        return response()->json([
            'success' => true,
            'message' => 'تم إنشاء الختمة وتوزيع الأجزاء',
            'data' => [
                'uuid' => $session->uuid,
                'title' => $session->title,
                'total_parts' => $session->total_parts,
                'members_count' => count($memberIds),
            ],
        ]);
    }

    // ═══════════════════════════════════════════════════════
    // GET /api/v1/circles/{uuid}/khatmahs
    // ═══════════════════════════════════════════════════════
    public function index(Request $request, string $circleUuid)
    {
        $current = $this->currentUser($request);
        $circle = DB::table('circles')->where('uuid', $circleUuid)->first();
        if (!$circle) abort(404, 'الدائرة غير موجودة');
        $this->assertMember((int) $circle->id, (int) $current->id);

        $sessions = KhatmahSession::where('circle_id', $circle->id)
            ->orderByDesc('created_at')
            ->limit(20)
            ->get()
            ->map(function ($s) use ($current) {
                $myAssignment = KhatmahAssignment::where('khatmah_id', $s->id)
                    ->where('user_id', $current->id)
                    ->first();
                return [
                    'uuid' => $s->uuid,
                    'title' => $s->title,
                    'status' => $s->status,
                    'total_parts' => (int) $s->total_parts,
                    'completed_parts' => (int) $s->completed_parts,
                    'progress_percent' => (int) round((($s->completed_parts ?? 0) / max(1, (int) $s->total_parts)) * 100),
                    'deadline_at' => $s->deadline_at?->format('c'),
                    'my_parts' => $myAssignment ? [
                        'uuid' => $myAssignment->uuid,
                        'part_number' => (int) $myAssignment->part_number,
                        'status' => $myAssignment->status,
                    ] : null,
                ];
            });

        return response()->json(['success' => true, 'data' => $sessions]);
    }

    // ═══════════════════════════════════════════════════════
    // GET /api/v1/khatmahs/{uuid}
    // تفاصيل الختمة
    // ═══════════════════════════════════════════════════════
    public function show(Request $request, string $khatmahUuid)
    {
        $current = $this->currentUser($request);
        $session = KhatmahSession::where('uuid', $khatmahUuid)->first();
        if (!$session) abort(404, 'الختمة غير موجودة');
        $this->assertMember((int) $session->circle_id, (int) $current->id);

        $assignments = KhatmahAssignment::where('khatmah_id', $session->id)
            ->join('app_users', 'app_users.id', '=', 'khatmah_assignments.user_id')
            ->select(
                'khatmah_assignments.uuid',
                'khatmah_assignments.user_id',
                'app_users.name as user_name',
                'khatmah_assignments.part_number',
                'khatmah_assignments.status',
                'khatmah_assignments.completed_at'
            )
            ->orderBy('khatmah_assignments.part_number')
            ->get();

        $myAssignments = $assignments->where('user_id', $current->id)->values();

        $circle = DB::table('circles')->find($session->circle_id);

        return response()->json(['success' => true, 'data' => [
            'uuid' => $session->uuid,
            'title' => $session->title,
            'description' => $session->description,
            'status' => $session->status,
            'total_parts' => (int) $session->total_parts,
            'completed_parts' => (int) $session->completed_parts,
            'progress_percent' => (int) round((($session->completed_parts ?? 0) / max(1, (int) $session->total_parts)) * 100),
            'circle_name' => $circle->name ?? '?',
            'deadline_at' => $session->deadline_at?->format('c'),
            'assignments' => $assignments,
            'my_assignments' => $myAssignments,
        ]]);
    }

    // ═══════════════════════════════════════════════════════
    // POST /api/v1/khatmah-assignments/{uuid}/complete
    // إكمال جزء
    // ═══════════════════════════════════════════════════════
    public function completePart(Request $request, string $assignmentUuid)
    {
        $current = $this->currentUser($request);
        $assignment = KhatmahAssignment::where('uuid', $assignmentUuid)->first();
        if (!$assignment) abort(404, 'الجزء غير موجود');

        $session = KhatmahSession::find($assignment->khatmah_id);
        if (!$session) abort(404, 'الختمة غير موجودة');

        if ((int) $assignment->user_id !== (int) $current->id) {
            abort(403, 'هذا الجزء ليس مسنداً إليك');
        }
        if ($assignment->status === 'completed') {
            abort(409, 'أكملت هذا الجزء بالفعل');
        }
        if ($session->status !== 'active') {
            abort(409, 'الختمة ليست نشطة');
        }

        $sessionCompleted = false;
        DB::transaction(function () use ($assignment, $session, &$sessionCompleted) {
            $assignment->update([
                'status' => 'completed',
                'completed_at' => now(),
            ]);

            // زيادة ذرّية
            DB::table('khatmah_sessions')->where('id', $session->id)->update([
                'completed_parts' => DB::raw('LEAST(completed_parts + 1, total_parts)'),
                'updated_at' => now(),
            ]);

            $session->refresh();
            if ((int) $session->completed_parts >= (int) $session->total_parts) {
                $session->update([
                    'status' => 'completed',
                    'completed_at' => now(),
                ]);
                $sessionCompleted = true;
            }
        });

        // إشعار جماعي عند الاكتمال
        if ($sessionCompleted) {
            try {
                app(NotificationDispatcher::class)->khatmahCompleted((int) $session->id);
            } catch (\Throwable $e) {
                \Log::warning('khatmah notification failed', ['err' => $e->getMessage()]);
            }
        }

        $session->refresh();
        return response()->json([
            'success' => true,
            'completed_parts' => (int) $session->completed_parts,
            'total_parts' => (int) $session->total_parts,
            'session_completed' => $sessionCompleted,
        ]);
    }
}
