<?php

namespace App\Services\Gamification;

class LevelResolver
{
    public function forXp(int $xp): array
    {
        $xp = max(0, $xp);
        $thresholds = config('itqan.levels.thresholds', []);
        $titles = config('itqan.levels.titles', []);
        ksort($thresholds);

        $currentLevel = 1;
        $currentThreshold = 0;
        $nextThreshold = null;

        foreach ($thresholds as $lvl => $thr) {
            if ($xp >= $thr) {
                $currentLevel = $lvl;
                $currentThreshold = $thr;
            } else {
                $nextThreshold = $thr;
                break;
            }
        }

        $maxLevel = max(array_keys($thresholds));
        if ($currentLevel >= $maxLevel) {
            return [
                'number' => $currentLevel,
                'title' => $titles[$currentLevel] ?? null,
                'current_threshold' => $currentThreshold,
                'next_threshold' => null,
                'progress_percentage' => 100,
                'xp_to_next_level' => 0,
                'is_max_level' => true,
            ];
        }

        $span = $nextThreshold - $currentThreshold;
        $into = $xp - $currentThreshold;
        $pct = $span > 0 ? (int) floor(($into / $span) * 100) : 0;

        return [
            'number' => $currentLevel,
            'title' => $titles[$currentLevel] ?? null,
            'current_threshold' => $currentThreshold,
            'next_threshold' => $nextThreshold,
            'progress_percentage' => $pct,
            'xp_to_next_level' => max(0, $nextThreshold - $xp),
            'is_max_level' => false,
        ];
    }
}
