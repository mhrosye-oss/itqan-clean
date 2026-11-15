<?php

namespace App\Services\Gamification;

use App\Models\Gamification\GamificationActivity;
use Illuminate\Support\Facades\DB;

class GamificationStreakService
{
    public function sync(GamificationActivity $activity): array
    {
        $userId = (int) $activity->app_user_id;
        $date = $activity->recorded_at
            ? $activity->recorded_at->toDateString()
            : now()->toDateString();

        $now = now();

        DB::table('gamification_activity_days')->insertOrIgnore([
            'app_user_id' => $userId,
            'activity_date' => $date,
            'activity_count' => 0,
            'pillars' => json_encode([]),
            'created_at' => $now,
            'updated_at' => $now,
        ]);

        $day = DB::table('gamification_activity_days')
            ->where('app_user_id', $userId)
            ->where('activity_date', $date)
            ->lockForUpdate()
            ->first();

        $pillars = json_decode($day->pillars ?? '{}', true) ?: [];
        $pillar = $this->pillarFor($activity->activity_type);

        if ($pillar) {
            $pillars[$pillar] = ($pillars[$pillar] ?? 0) + 1;
        }

        DB::table('gamification_activity_days')
            ->where('id', $day->id)
            ->update([
                'activity_count' => ((int) $day->activity_count) + 1,
                'pillars' => json_encode($pillars),
                'updated_at' => $now,
            ]);

        DB::table('gamification_user_streaks')->insertOrIgnore([
            'app_user_id' => $userId,
            'current_streak' => 0,
            'longest_streak' => 0,
            'created_at' => $now,
            'updated_at' => $now,
        ]);

        $streak = DB::table('gamification_user_streaks')
            ->where('app_user_id', $userId)
            ->lockForUpdate()
            ->first();

        $lastDate = $streak->last_active_date;

        // لا نزيد السلسلة أكثر من مرة في اليوم.
        if ($lastDate !== $date) {
            $yesterday = now()->parse($date)->subDay()->toDateString();

            $newCurrent = $lastDate === $yesterday
                ? ((int) $streak->current_streak + 1)
                : 1;

            $newLongest = max(
                (int) $streak->longest_streak,
                $newCurrent
            );

            DB::table('gamification_user_streaks')
                ->where('id', $streak->id)
                ->update([
                    'current_streak' => $newCurrent,
                    'longest_streak' => $newLongest,
                    'last_active_date' => $date,
                    'longest_streak_achieved_at' => $newCurrent > (int) $streak->longest_streak
                        ? $date
                        : $streak->longest_streak_achieved_at,
                    'updated_at' => $now,
                ]);

            $streak->current_streak = $newCurrent;
            $streak->longest_streak = $newLongest;
            $streak->last_active_date = $date;
        }

        return [
            'current_streak' => (int) $streak->current_streak,
            'longest_streak' => (int) $streak->longest_streak,
            'last_active_date' => $date,
            'active_today' => true,
        ];
    }

    private function pillarFor(string $activityType): ?string
    {
        return match ($activityType) {
            'quran.reading' => 'quran',
            'adhkar' => 'adhkar',
            'dua' => 'dua',
            'share' => 'sharing',
            default => null,
        };
    }

    public function summary(int $appUserId): array
    {
        $streak = DB::table('gamification_user_streaks')
            ->where('app_user_id', $appUserId)
            ->first();

        $today = now()->toDateString();

        $days = DB::table('gamification_activity_days')
            ->where('app_user_id', $appUserId)
            ->orderByDesc('activity_date')
            ->limit(30)
            ->get([
                'activity_date',
                'activity_count',
                'pillars',
            ]);

        $lastDate = $streak->last_active_date ?? null;

        $activeToday = $lastDate === $today;

        return [
            'current_streak' => (int) ($streak->current_streak ?? 0),
            'longest_streak' => (int) ($streak->longest_streak ?? 0),
            'last_active_date' => $lastDate,
            'active_today' => $activeToday,
            'recent_days' => $days,
            'message' => $activeToday
                ? 'أحسنت، لقد سجلت نشاطاً اليوم.'
                : 'يمكنك مواصلة رحلتك متى شئت، ومكتسباتك محفوظة.',
        ];
    }
}
