<?php
namespace App\Console\Commands;

use App\Services\NotificationDispatcher;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;

class SendOverdueTaskNotifications extends Command
{
    protected $signature = 'notifications:overdue-tasks';
    protected $description = 'إرسال إشعارات للمهام المتأخرة';

    public function handle(NotificationDispatcher $d): int
    {
        $overdue = DB::table('circle_tasks')
            ->join('circle_task_assignments', 'circle_task_assignments.task_id', '=', 'circle_tasks.id')
            ->where('circle_tasks.due_at', '<', now())
            ->where('circle_task_assignments.status', 'pending')
            ->whereNull('circle_task_assignments.completed_at')
            ->select(
                'circle_tasks.id as task_id',
                'circle_task_assignments.user_id',
                'circle_tasks.circle_id'
            )
            ->limit(200)
            ->get();

        if ($overdue->isEmpty()) {
            $this->info('لا توجد مهام متأخرة');
            return self::SUCCESS;
        }

        $sent = 0;
        foreach ($overdue as $row) {
            $r = $d->taskOverdue((int) $row->task_id, (int) $row->user_id, (int) $row->circle_id);
            if (isset($r['success']) && $r['success'] > 0) $sent++;
        }

        $this->info("تمت معالجة " . count($overdue) . " مهمة، نجح {$sent}");
        return self::SUCCESS;
    }
}
