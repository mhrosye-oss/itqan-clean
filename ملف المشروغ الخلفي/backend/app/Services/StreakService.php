<?php

namespace App\Services;

use App\Config\Database;
use PDO;

class StreakService {
    public static function updateStreak($userId) {
        $pdo = Database::getConnection();
        $today = date('Y-m-d');
        $yesterday = date('Y-m-d', strtotime('-1 day'));

        $stmt = $pdo->prepare("SELECT current_streak, longest_streak, last_active_date FROM user_streaks WHERE user_id = ?");
        $stmt->execute([$userId]);
        $streak = $stmt->fetch();

        if (!$streak) {
            $insert = $pdo->prepare("INSERT INTO user_streaks (user_id, current_streak, longest_streak, last_active_date) VALUES (?, 1, 1, ?)");
            $insert->execute([$userId, $today]);
            return ['current' => 1, 'longest' => 1, 'active_today' => true];
        }

        $lastDate = $streak['last_active_date'];
        $current = (int)$streak['current_streak'];
        $longest = (int)$streak['longest_streak'];

        if ($lastDate === $today) {
            return ['current' => $current, 'longest' => $longest, 'active_today' => true];
        }

        if ($lastDate === $yesterday) {
            $current++;
            if ($current > $longest) {
                $longest = $current;
            }
        } else {
            // انقطعت السلسلة
            $current = 1;
        }

        $update = $pdo->prepare("UPDATE user_streaks SET current_streak = ?, longest_streak = ?, last_active_date = ?, updated_at = CURRENT_TIMESTAMP WHERE user_id = ?");
        $update->execute([$current, $longest, $today, $userId]);

        return ['current' => $current, 'longest' => $longest, 'active_today' => true];
    }

    public static function getStreak($userId) {
        $pdo = Database::getConnection();
        $today = date('Y-m-d');

        $stmt = $pdo->prepare("SELECT current_streak, longest_streak, last_active_date FROM user_streaks WHERE user_id = ?");
        $stmt->execute([$userId]);
        $streak = $stmt->fetch();

        if (!$streak) {
            return ['current_streak' => 0, 'longest_streak' => 0, 'active_today' => false];
        }

        $activeToday = ($streak['last_active_date'] === $today);
        return [
            'current_streak' => (int)$streak['current_streak'],
            'longest_streak' => (int)$streak['longest_streak'],
            'active_today' => $activeToday,
        ];
    }
}

