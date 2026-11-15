<?php
namespace App\Observers;

use App\Models\Circles\CircleMember;
use App\Services\NotificationDispatcher;
use Illuminate\Support\Facades\Log;

class CircleMemberObserver
{
    public function created(CircleMember $member): void
    {
        try {
            if ($member->left_at) return;
            app(NotificationDispatcher::class)
                ->circleMemberJoined((int) $member->circle_id, (int) $member->user_id);
        } catch (\Throwable $e) {
            Log::warning('CircleMemberObserver::created', ['err' => $e->getMessage()]);
        }
    }

    public function updated(CircleMember $member): void
    {
        try {
            if ($member->wasChanged('left_at') && $member->left_at) {
                app(NotificationDispatcher::class)
                    ->circleMemberLeft((int) $member->circle_id, (int) $member->user_id);
            }
        } catch (\Throwable $e) {
            Log::warning('CircleMemberObserver::updated', ['err' => $e->getMessage()]);
        }
    }
}
