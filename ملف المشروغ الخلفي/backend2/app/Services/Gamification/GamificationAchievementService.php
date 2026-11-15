<?php

namespace App\Services\Gamification;

use App\Models\Gamification\GamificationAchievement;
use App\Models\Gamification\GamificationActivity;
use Illuminate\Support\Facades\DB;

class GamificationAchievementService
{
    public function sync(int $appUserId): array
    {
        $counts = GamificationActivity::query()
            ->where('app_user_id', $appUserId)
            ->where('verification_status', 'approved')
            ->selectRaw('activity_type, COUNT(*) as total')
            ->groupBy('activity_type')
            ->pluck('total', 'activity_type');

        $total = (int) $counts->sum();

        $achievements = GamificationAchievement::query()
            ->where('is_active', true)
            ->orderBy('sort_order')
            ->get();

        $earned = [];

        foreach ($achievements as $achievement) {
            $requirements = $achievement->requirements ?? [];
            $qualified = true;

            foreach ($requirements as $metric => $target) {
                $current = $metric === '_total'
                    ? $total
                    : (int) ($counts[$metric] ?? 0);

                if ($current < (int) $target) {
                    $qualified = false;
                    break;
                }
            }

            if (!$qualified) {
                continue;
            }

            $now = now();

            $inserted = DB::table('gamification_user_achievements')
                ->insertOrIgnore([
                    'app_user_id' => $appUserId,
                    'achievement_id' => $achievement->id,
                    'earned_at' => $now,
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);

            if ($inserted > 0) {
                $earned[] = [
                    'id' => $achievement->id,
                    'key' => $achievement->achievement_key,
                    'title' => $achievement->title,
                    'rarity' => $achievement->rarity,
                    'earned_at' => $now->toISOString(),
                ];
            }
        }

        return $earned;
    }
}
