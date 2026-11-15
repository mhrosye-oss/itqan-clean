<?php

namespace App\Services\Gamification;

use App\Models\Gamification\GamificationActivity;
use App\Models\Gamification\GamificationStage;
use Illuminate\Support\Facades\DB;

class GamificationStageService
{
    public function sync(int $appUserId): array
    {
        $stages = GamificationStage::query()
            ->where('is_active', true)
            ->orderBy('stage_number')
            ->lockForUpdate()
            ->get();

        if ($stages->isEmpty()) {
            return [];
        }

        $counts = GamificationActivity::query()
            ->where('app_user_id', $appUserId)
            ->where('verification_status', 'approved')
            ->selectRaw('activity_type, COUNT(*) as total')
            ->groupBy('activity_type')
            ->pluck('total', 'activity_type');

        $results = [];

        foreach ($stages as $stage) {
            $now = now();

            DB::table('gamification_stage_progress')->insertOrIgnore([
                'app_user_id' => $appUserId,
                'stage_id' => $stage->id,
                'status' => 'locked',
                'created_at' => $now,
                'updated_at' => $now,
            ]);

            $progress = DB::table('gamification_stage_progress')
                ->where('app_user_id', $appUserId)
                ->where('stage_id', $stage->id)
                ->lockForUpdate()
                ->first();

            // لا نعيد قفل مرحلة سبق إكمالها أو فتحها.
            if ($progress->status === 'completed') {
                continue;
            }

            $previousCompleted = $stage->stage_number === 1
                || DB::table('gamification_stage_progress as gp')
                    ->join('gamification_stages as gs', 'gs.id', '=', 'gp.stage_id')
                    ->where('gp.app_user_id', $appUserId)
                    ->where('gs.stage_number', $stage->stage_number - 1)
                    ->where('gp.status', 'completed')
                    ->exists();

            if (!$previousCompleted) {
                continue;
            }

            if ($progress->status === 'locked') {
                DB::table('gamification_stage_progress')
                    ->where('id', $progress->id)
                    ->update([
                        'status' => 'unlocked',
                        'unlocked_at' => $now,
                        'updated_at' => $now,
                    ]);
            }

            $requirements = $stage->requirements ?? [];
            $details = [];
            $complete = true;

            foreach ($requirements as $activityType => $target) {
                $current = (int) ($counts[$activityType] ?? 0);
                $target = max(1, (int) $target);

                $details[$activityType] = [
                    'current' => $current,
                    'target' => $target,
                    'completed' => $current >= $target,
                ];

                if ($current < $target) {
                    $complete = false;
                }
            }

            if ($complete) {
                DB::table('gamification_stage_progress')
                    ->where('id', $progress->id)
                    ->update([
                        'status' => 'completed',
                        'completed_at' => $now,
                        'updated_at' => $now,
                    ]);

                $results[] = [
                    'stage_number' => $stage->stage_number,
                    'stage_key' => $stage->stage_key,
                    'status' => 'completed',
                    'requirements' => $details,
                ];

                continue;
            }

            $results[] = [
                'stage_number' => $stage->stage_number,
                'stage_key' => $stage->stage_key,
                'status' => 'unlocked',
                'requirements' => $details,
            ];

            // لا نفتح المرحلة التالية قبل إكمال الحالية.
            break;
        }

        return $results;
    }
}
