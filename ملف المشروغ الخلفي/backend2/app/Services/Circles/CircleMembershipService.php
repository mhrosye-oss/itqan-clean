<?php

namespace App\Services\Circles;

use App\Models\Circles\Circle;
use App\Models\Circles\CircleMember;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class CircleMembershipService
{
    public function leave(int $circleId, int $userId): void
    {
        DB::transaction(function () use ($circleId, $userId) {
            $circle = Circle::findOrFail($circleId);

            if ($circle->owner_id === $userId) {
                throw ValidationException::withMessages([
                    'circle' => 'لا يمكنك مغادرة دائرة أنت مالكها. احذف الدائرة بدلاً من ذلك.',
                ]);
            }

            $member = CircleMember::where('circle_id', $circleId)
                ->where('user_id', $userId)
                ->where('status', 'active')
                ->first();

            if (!$member) {
                throw ValidationException::withMessages([
                    'circle' => 'أنت لست عضواً نشطاً في هذه الدائرة.',
                ]);
            }

            $member->update([
                'status' => 'left',
                'left_at' => now(),
            ]);
        });
    }

    public function removeMember(int $circleId, int $ownerId, int $targetUserId): void
    {
        DB::transaction(function () use ($circleId, $ownerId, $targetUserId) {
            $circle = Circle::findOrFail($circleId);

            if ($circle->owner_id !== $ownerId) {
                throw ValidationException::withMessages([
                    'circle' => 'فقط مالك الدائرة يمكنه إزالة الأعضاء.',
                ]);
            }

            if ($targetUserId === $ownerId) {
                throw ValidationException::withMessages([
                    'circle' => 'لا يمكن للمالك إزالة نفسه.',
                ]);
            }

            $member = CircleMember::where('circle_id', $circleId)
                ->where('user_id', $targetUserId)
                ->where('status', 'active')
                ->first();

            if (!$member) {
                throw ValidationException::withMessages([
                    'circle' => 'العضو غير موجود أو غير نشط.',
                ]);
            }

            $member->update([
                'status' => 'removed',
                'left_at' => now(),
            ]);
        });
    }
}
