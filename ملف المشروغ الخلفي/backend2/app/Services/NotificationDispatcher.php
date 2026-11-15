<?php
namespace App\Services;

use App\Models\AppUser;
use App\Models\Setting;
use Illuminate\Support\Facades\DB;

class NotificationDispatcher
{
    public function __construct(protected PushNotificationService $push) {}

    protected function enabled(string $key): bool
    {
        if (Setting::get('push_notifications_enabled', '1') !== '1') return false;
        return Setting::get($key, '1') === '1';
    }


    protected function getUserLocale(int $userId): string
    {
        return DB::table('app_users')->where('id', $userId)->value('locale') ?? 'ar';
    }

    protected function circleName(int $id): string
    {
        return DB::table('circles')->where('id', $id)->value('name') ?? 'دائرة';
    }

    protected function circleUuid(int $id): string
    {
        return DB::table('circles')->where('id', $id)->value('uuid') ?? '';
    }

    protected function userName(?int $id): string
    {
        if (!$id) return 'مستخدم';
        return AppUser::where('id', $id)->value('name') ?? 'مستخدم';
    }

    public function taskAssigned(int $taskId, int $assigneeUserId, int $assignerUserId, int $circleId): array
    {
        if (!$this->enabled('push_task_alerts_enabled')) return ['skipped' => 'disabled'];
        $task = DB::table('circle_tasks')->find($taskId);
        if (!$task) return ['skipped' => 'no_task'];

        return $this->push->sendTemplate('task_assigned', [
            'task_title'    => $task->title ?? 'مهمة',
            'task_uuid'     => $task->uuid ?? '',
            'assigner_name' => $this->userName($assignerUserId),
            'circle_name'   => $this->circleName($circleId),
        ], 'user', $assigneeUserId, null, $this->getUserLocale($assigneeUserId));
    }

    public function taskCompleted(int $taskId, int $circleId, int $completedByUserId): array
    {
        if (!$this->enabled('push_task_alerts_enabled')) return ['skipped' => 'disabled'];
        $task = DB::table('circle_tasks')->find($taskId);
        if (!$task) return ['skipped' => 'no_task'];
        $recipientId = $task->created_by ?? null;
        if (!$recipientId || $recipientId == $completedByUserId) return ['skipped' => 'no_recipient'];

        return $this->push->sendTemplate('task_completed', [
            'task_title'  => $task->title ?? 'مهمة',
            'task_uuid'   => $task->uuid ?? '',
            'user_name'   => $this->userName($completedByUserId),
            'circle_name' => $this->circleName($circleId),
        ], 'user', (int) $recipientId, null, $this->getUserLocale((int) $recipientId));
    }

    public function taskOverdue(int $taskId, int $assigneeUserId, int $circleId): array
    {
        if (!$this->enabled('push_task_alerts_enabled')) return ['skipped' => 'disabled'];
        $task = DB::table('circle_tasks')->find($taskId);
        if (!$task) return ['skipped' => 'no_task'];

        return $this->push->sendTemplate('task_overdue', [
            'task_title'  => $task->title ?? 'مهمة',
            'task_uuid'   => $task->uuid ?? '',
            'circle_name' => $this->circleName($circleId),
        ], 'user', $assigneeUserId, null, $this->getUserLocale($assigneeUserId));
    }

    public function whisperReceived(int $whisperId): array
    {
        if (!$this->enabled('push_whisper_alerts_enabled')) return ['skipped' => 'disabled'];
        $w = DB::table('circle_whispers')->find($whisperId);
        if (!$w) return ['skipped' => 'no_whisper'];
        if (!$w->recipient_user_id) return ['skipped' => 'no_recipient'];

        return $this->push->sendTemplate('whisper_received', [
            'sender_name'  => $w->is_anonymous ? 'مجهول' : $this->userName($w->sender_id),
            'circle_name'  => $this->circleName($w->circle_id),
            'whisper_uuid' => $w->uuid ?? '',
        ], 'user', (int) $w->recipient_user_id, null, $this->getUserLocale((int) $w->recipient_user_id));
    }

    public function circleMemberJoined(int $circleId, int $newMemberUserId): array
    {
        if (!$this->enabled('push_circle_alerts_enabled')) return ['skipped' => 'disabled'];
        $ownerId = DB::table('circles')->where('id', $circleId)->value('owner_id');
        if (!$ownerId || $ownerId == $newMemberUserId) return ['skipped' => 'no_owner'];

        return $this->push->sendTemplate('circle_member_joined', [
            'member_name' => $this->userName($newMemberUserId),
            'circle_name' => $this->circleName($circleId),
            'circle_uuid' => $this->circleUuid($circleId),
        ], 'user', (int) $ownerId, null, $this->getUserLocale((int) $ownerId));
    }

    public function circleMemberLeft(int $circleId, int $leftUserId): array
    {
        if (!$this->enabled('push_circle_alerts_enabled')) return ['skipped' => 'disabled'];
        $ownerId = DB::table('circles')->where('id', $circleId)->value('owner_id');
        if (!$ownerId || $ownerId == $leftUserId) return ['skipped' => 'no_owner'];

        return $this->push->sendTemplate('circle_member_left', [
            'member_name' => $this->userName($leftUserId),
            'circle_name' => $this->circleName($circleId),
            'circle_uuid' => $this->circleUuid($circleId),
        ], 'user', (int) $ownerId, null, $this->getUserLocale((int) $ownerId));
    }

    public function announcementSent(string $title, string $body): array
    {
        if (!$this->enabled('push_announcement_alerts_enabled')) return ['skipped' => 'disabled'];
        return $this->push->sendToAll($title, $body);
    }

    public function welcome(int $appUserId): array
    {
        if (!$this->enabled('push_notifications_enabled')) return ['skipped' => 'disabled'];
        return $this->push->sendTemplate('welcome', [
            'name' => $this->userName($appUserId),
        ], 'user', $appUserId);
    }

    public function directInvitationReceived(int $invitationId): array
    {
        $inv = DB::table('circle_direct_invitations')->find($invitationId);
        if (!$inv) return ['skipped' => 'no_invitation'];
        if ($this->enabled('push_circle_alerts_enabled') === false) return ['skipped' => 'disabled'];

        $circle = DB::table('circles')->find($inv->circle_id);
        $inviter = DB::table('app_users')->find($inv->invited_by);
        if (!$circle || !$inviter) return ['skipped' => 'missing_data'];

        return $this->push->sendTemplate('direct_invitation_received', [
            'inviter_name' => $inviter->name,
            'circle_name' => $circle->name,
        ], 'user', $inv->invited_user_id, null, $this->getUserLocale($inv->invited_user_id));
    }

    public function directInvitationAccepted(int $invitationId): array
    {
        $inv = DB::table('circle_direct_invitations')->find($invitationId);
        if (!$inv) return ['skipped' => 'no_invitation'];

        $circle = DB::table('circles')->find($inv->circle_id);
        if (!$circle) return ['skipped' => 'no_circle'];

        if ((int) $inv->invited_by === (int) $circle->owner_id) {
            return ['skipped' => 'owner_notified_by_member_observer'];
        }

        $user = DB::table('app_users')->find($inv->invited_user_id);
        if (!$user) return ['skipped' => 'no_user'];

        return $this->push->sendTemplate('direct_invitation_accepted', [
            'user_name' => $user->name,
            'circle_name' => $circle->name,
        ], 'user', $inv->invited_by, null, $this->getUserLocale($inv->invited_by));
    }

    public function directInvitationDeclined(int $invitationId): array
    {
        $inv = DB::table('circle_direct_invitations')->find($invitationId);
        if (!$inv) return ['skipped' => 'no_invitation'];

        $circle = DB::table('circles')->find($inv->circle_id);
        $user = DB::table('app_users')->find($inv->invited_user_id);
        if (!$circle || !$user) return ['skipped' => 'missing_data'];

        return $this->push->sendTemplate('direct_invitation_declined', [
            'user_name' => $user->name,
            'circle_name' => $circle->name,
        ], 'user', $inv->invited_by, null, $this->getUserLocale($inv->invited_by));
    }


    public function collectiveTaskCompleted(int $taskId): array
    {
        $task = DB::table('circle_tasks')->find($taskId);
        if (!$task) return ['skipped' => 'no_task'];
        $circle = DB::table('circles')->find($task->circle_id);
        if (!$circle) return ['skipped' => 'no_circle'];
        $userIds = DB::table('circle_members')->where('circle_id', $task->circle_id)
            ->where('status', 'active')->pluck('user_id')->toArray();
        $s = 0; $f = 0;
        foreach ($userIds as $uid) {
            $r = $this->push->sendTemplate('collective_task_completed',
                ['task_title' => $task->title, 'circle_name' => $circle->name],
                'user', (int) $uid, null, $this->getUserLocale((int) $uid));
            $s += $r['success'] ?? 0; $f += $r['failure'] ?? 0;
        }
        return ['success' => $s, 'failure' => $f];
    }
    public function chainTaskReceived(int $taskId, int $fromUserId, int $toUserId): array
    {
        $task = DB::table('circle_tasks')->find($taskId);
        if (!$task) return ['skipped' => 'no_task'];
        $circle = DB::table('circles')->find($task->circle_id);
        $from = DB::table('app_users')->find($fromUserId);
        if (!$circle || !$from) return ['skipped' => 'missing_data'];
        return $this->push->sendTemplate('chain_task_received', [
            'task_title' => $task->title, 'from_name' => $from->name, 'circle_name' => $circle->name,
        ], 'user', $toUserId, null, $this->getUserLocale($toUserId));
    }


    public function khatmahCompleted(int $sessionId): array
    {
        $s = DB::table('khatmah_sessions')->find($sessionId);
        if (!$s) return ['skipped' => 'no_session'];
        $circle = DB::table('circles')->find($s->circle_id);
        if (!$circle) return ['skipped' => 'no_circle'];
        $userIds = DB::table('circle_members')->where('circle_id', $s->circle_id)
            ->where('status', 'active')->pluck('user_id')->toArray();
        $success = 0; $failure = 0;
        foreach ($userIds as $uid) {
            $r = $this->push->sendTemplate('khatmah_completed', [
                'title' => $s->title,
                'circle_name' => $circle->name,
            ], 'user', (int) $uid, null, $this->getUserLocale((int) $uid));
            $success += $r['success'] ?? 0;
            $failure += $r['failure'] ?? 0;
        }
        return ['success' => $success, 'failure' => $failure];
    }

}
