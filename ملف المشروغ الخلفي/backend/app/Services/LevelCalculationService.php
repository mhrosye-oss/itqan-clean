<?php

namespace App\Services;

class LevelCalculationService {
    // مصفوفة المستويات ونقاط العتبة وألقاب الإتقان
    protected static $levels = [
        1 => ['title' => 'المبتدئ في الرحلة', 'min_points' => 0],
        2 => ['title' => 'المواظب', 'min_points' => 150],
        3 => ['title' => 'رفيق الذكر', 'min_points' => 400],
        4 => ['title' => 'تالي القرآن', 'min_points' => 800],
        5 => ['title' => 'صاحب الإحسان', 'min_points' => 1400],
        6 => ['title' => 'المتقن', 'min_points' => 2200],
        7 => ['title' => 'سفير الإتقان', 'min_points' => 3200],
        8 => ['title' => 'قدوة الخير', 'min_points' => 4500],
        9 => ['title' => 'رائد الإتقان', 'min_points' => 6000],
        10 => ['title' => 'نور الإتقان التام', 'min_points' => 8000],
    ];

    public static function calculateLevelInfo($totalPoints) {
        $totalPoints = max(0, (int)$totalPoints);
        $currentLevel = 1;

        foreach (self::$levels as $lvl => $info) {
            if ($totalPoints >= $info['min_points']) {
                $currentLevel = $lvl;
            } else {
                break;
            }
        }

        $currentTitle = self::$levels[$currentLevel]['title'];
        $currentThreshold = self::$levels[$currentLevel]['min_points'];
        $isMaxLevel = $currentLevel >= count(self::$levels);

        if ($isMaxLevel) {
            return [
                'number' => $currentLevel,
                'title' => $currentTitle,
                'current_threshold' => $currentThreshold,
                'next_threshold' => null,
                'progress_percentage' => 100,
                'xp_to_next_level' => 0,
                'is_max_level' => true,
            ];
        }

        $nextLevel = $currentLevel + 1;
        $nextThreshold = self::$levels[$nextLevel]['min_points'];
        $range = $nextThreshold - $currentThreshold;
        $progressInRange = $totalPoints - $currentThreshold;
        $percentage = round(($progressInRange / max(1, $range)) * 100, 1);
        $xpToNext = max(0, $nextThreshold - $totalPoints);

        return [
            'number' => $currentLevel,
            'title' => $currentTitle,
            'current_threshold' => $currentThreshold,
            'next_threshold' => $nextThreshold,
            'progress_percentage' => min(100.0, max(0.0, $percentage)),
            'xp_to_next_level' => $xpToNext,
            'is_max_level' => false,
        ];
    }
}

