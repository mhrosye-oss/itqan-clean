<?php

namespace App\Services\Gamification;

use App\Models\Gamification\GamificationActivity;
use App\Models\Gamification\GamificationTask;
use App\Models\Gamification\GamificationTaskProgress;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Carbon;
use InvalidArgumentException;

class GamificationTaskProgressService
{
    /**
     * تحديث تقدم المهام التي يطابق نوعها النشاط المسجل.
     * يجب استدعاء هذه الخدمة داخل معاملة قاعدة بيانات.
     */
    public function apply(GamificationActivity $activity): array
    {
        $now = now();

        $tasks = GamificationTask::query()
            ->where('is_active', true)
            ->where('metric_key', $activity->activity_type)
            ->whereIn('cadence', ['core', 'daily', 'weekly'])
            ->orderBy('id')
            ->lockForUpdate()
            ->get();

        $updated = [];

        foreach ($tasks as $task) {
            $periodKey = $this->periodKey($task->cadence, $now);

            // إنشاء سجل التقدم بأمان عند وصول طلبين متزامنين.
            DB::table('gamification_task_progress')->insertOrIgnore([
                'app_user_id' => $activity->app_user_id,
                'task_id' => $task->id,
                'period_key' => $periodKey,
                'progress_value' => 0,
                'status' => 'in_progress',
                'started_at' => $now,
                'created_at' => $now,
                'updated_at' => $now,
            ]);

            $progress = GamificationTaskProgress::query()
                ->where('app_user_id', $activity->app_user_id)
                ->where('task_id', $task->id)
                ->where('period_key', $periodKey)
                ->lockForUpdate()
                ->firstOrFail();

            // لا نزيد تقدم مهمة مكتملة.
            if ($progress->status === 'completed') {
                continue;
            }

            $target = max(1, (int) $task->target_value);

            $progress->progress_value = min(
                $target,
                $progress->progress_value + 1
            );

            if ($progress->progress_value >= $target) {
                $progress->status = 'completed';
                $progress->completed_at = $now;
            }

            $progress->save();

            $updated[] = [
                'progress_id' => $progress->id,
                'task_id' => $task->id,
                'task_key' => $task->task_key,
                'progress' => $progress->progress_value,
                'target' => $target,
                'status' => $progress->status,
                'completed' => $progress->status === 'completed',
                'xp_reward' => (int) $task->xp_reward,
                'coin_reward' => (int) $task->coin_reward,
            ];
        }

        return $updated;
    }

    private function periodKey(string $cadence, Carbon $date): string
    {
        return match ($cadence) {
            'core' => 'all',
            'daily' => $date->toDateString(),
            'weekly' => $date->format('o-\WW'),
            default => throw new InvalidArgumentException(
                'نوع تكرار المهمة غير مدعوم.'
            ),
        };
    }
}
