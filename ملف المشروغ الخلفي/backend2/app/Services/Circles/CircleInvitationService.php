<?php

namespace App\Services\Circles;

use App\Models\Circles\Circle;
use App\Models\Circles\CircleAuditLog;
use App\Models\Circles\CircleInvitation;
use App\Models\Circles\CircleMember;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class CircleInvitationService
{
    /**
     * Generate invitation. Returns plain code (only shown once) + invitation model.
     */
    public function create(int $circleId, int $creatorId, string $suggestedRole = 'member', int $maxUses = 1, ?int $validHours = 168): array
    {
        $circle = Circle::findOrFail($circleId);

        if ($circle->owner_id !== $creatorId) {
            throw ValidationException::withMessages([
                'circle' => 'فقط مالك الدائرة يمكنه إنشاء دعوات.',
            ]);
        }

        $plainCode = 'ITQ-' . strtoupper(Str::random(4)) . '-' . strtoupper(Str::random(4));
        $codeHash = hash('sha256', $plainCode);

        $invitation = CircleInvitation::create([
            'uuid' => (string) Str::uuid(),
            'circle_id' => $circleId,
            'created_by' => $creatorId,
            'code_hash' => $codeHash,
            'suggested_role' => $suggestedRole,
            'max_uses' => $maxUses,
            'uses_count' => 0,
            'expires_at' => $validHours ? now()->addHours($validHours) : null,
        ]);

        CircleAuditLog::create([
            'circle_id' => $circleId,
            'actor_id' => $creatorId,
            'event_type' => 'invitation_created',
            'description' => "تم إنشاء دعوة بدور: {$suggestedRole}",
        ]);

        return [
            'invitation' => $invitation,
            'plain_code' => $plainCode,
        ];
    }

    public function preview(string $plainCode): array
    {
        $invitation = CircleInvitation::where('code_hash', hash('sha256', $plainCode))
            ->with(['circle.type', 'creator'])
            ->first();

        if (!$invitation || !$invitation->isUsable()) {
            throw ValidationException::withMessages([
                'code' => 'كود الدعوة غير صالح أو منتهي أو مستنفد.',
            ]);
        }

        return [
            'circle_name' => $invitation->circle->name,
            'circle_type' => $invitation->circle->type->name,
            'invited_by' => $invitation->creator->name ?? 'مستخدم',
            'suggested_role' => $invitation->suggested_role,
            'expires_at' => $invitation->expires_at?->toIso8601String(),
        ];
    }

    public function redeem(string $plainCode, int $userId): array
    {
        return DB::transaction(function () use ($plainCode, $userId) {
            $invitation = CircleInvitation::where('code_hash', hash('sha256', $plainCode))
                ->lockForUpdate()
                ->first();

            if (!$invitation || !$invitation->isUsable()) {
                throw ValidationException::withMessages([
                    'code' => 'كود الدعوة غير صالح أو منتهي أو مستنفد.',
                ]);
            }

            $circle = $invitation->circle;

            // Check if already a member
            $existing = CircleMember::where('circle_id', $circle->id)
                ->where('user_id', $userId)
                ->where('status', 'active')
                ->exists();

            if ($existing) {
                throw ValidationException::withMessages([
                    'code' => 'أنت عضو بالفعل في هذه الدائرة.',
                ]);
            }

            // Add member (reactivate if previously left)
            $member = CircleMember::where('circle_id', $circle->id)
                ->where('user_id', $userId)
                ->first();

            if ($member) {
                $member->update([
                    'status' => 'active',
                    'role' => $invitation->suggested_role,
                    'joined_at' => now(),
                    'left_at' => null,
                ]);
            } else {
                CircleMember::create([
                    'uuid' => CircleMember::generateUuid(),
                    'circle_id' => $circle->id,
                    'user_id' => $userId,
                    'role' => $invitation->suggested_role,
                    'status' => 'active',
                    'joined_at' => now(),
                ]);
            }

            $invitation->increment('uses_count');

            CircleAuditLog::create([
                'circle_id' => $circle->id,
                'actor_id' => $userId,
                'event_type' => 'member_joined',
                'description' => "عضو جديد انضم للدائرة",
            ]);

            return [
                'circle_uuid' => $circle->uuid,
                'circle_name' => $circle->name,
                'role' => $invitation->suggested_role,
            ];
        });
    }
}
