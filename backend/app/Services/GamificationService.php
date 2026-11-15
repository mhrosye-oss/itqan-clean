<?php

namespace App\Services;

use App\Config\Database;
use PDO;
use Exception;

class GamificationService {
    public static function recordActivity($userId, $activityType, $idempotencyKey, $sourceType = null, $sourceId = null, $metadata = null) {
        $pdo = Database::getConnection();

        // 1. فحص الـ Idempotency Key لمنع التكرار والتلاعب
        $stmtCheck = $pdo->prepare("SELECT * FROM activity_logs WHERE idempotency_key = ?");
        $stmtCheck->execute([$idempotencyKey]);
        $existing = $stmtCheck->fetch();

        if ($existing) {
            // استجابة سريعة للطلب المكرر دون إعادة منح النقاط
            $userStmt = $pdo->prepare("SELECT points, coins FROM app_users WHERE id = ?");
            $userStmt->execute([$userId]);
            $userData = $userStmt->fetch();

            return [
                'duplicate' => true,
                'activity_id' => $existing['id'],
                'verification_status' => 'verified',
                'xp_earned' => (int)$existing['xp_earned'],
                'coins_earned' => (int)$existing['coins_earned'],
                'xp_balance' => (int)($userData['points'] ?? 0),
                'coin_balance' => (int)($userData['coins'] ?? 0),
                'task_progress' => [],
                'new_achievements' => [],
            ];
        }

        // 2. احتساب النقاط والعملات حسب نوع النشاط
        $xpEarned = 25;
        $coinsEarned = 5;

        switch ($activityType) {
            case 'quran.reading':
                $xpEarned = 50;
                $coinsEarned = 10;
                break;
            case 'adhkar':
                $xpEarned = 35;
                $coinsEarned = 7;
                break;
            case 'dua':
                $xpEarned = 30;
                $coinsEarned = 6;
                break;
            case 'share':
                $xpEarned = 30;
                $coinsEarned = 5;
                break;
            case 'khatmah':
                $xpEarned = 80;
                $coinsEarned = 15;
                break;
        }

        $pdo->beginTransaction();
        try {
            // تسجيل النشاط
            $stmtInsert = $pdo->prepare("INSERT INTO activity_logs (user_id, idempotency_key, activity_type, source_type, source_id, xp_earned, coins_earned, metadata_json) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
            $stmtInsert->execute([
                $userId,
                $idempotencyKey,
                $activityType,
                $sourceType,
                $sourceId,
                $xpEarned,
                $coinsEarned,
                $metadata ? json_encode($metadata) : null
            ]);
            $activityId = $pdo->lastInsertId();

            // تحديث رصيد المستخدم
            $stmtUpUser = $pdo->prepare("UPDATE app_users SET points = points + ?, coins = coins + ? WHERE id = ?");
            $stmtUpUser->execute([$xpEarned, $coinsEarned, $userId]);

            // تحديث السلسلة اليومية
            StreakService::updateStreak($userId);

            // تحديث تقدم المهام المرتبطة
            $taskProgress = self::updateLinkedTasks($pdo, $userId, $activityType);

            // فحص واستحقاق الأوسمة الجديدة
            $newAchievements = self::checkAchievements($pdo, $userId);

            // جلب الأرصدة المحدثة
            $stmtBal = $pdo->prepare("SELECT points, coins FROM app_users WHERE id = ?");
            $stmtBal->execute([$userId]);
            $bal = $stmtBal->fetch();

            $pdo->commit();

            return [
                'duplicate' => false,
                'activity_id' => $activityId,
                'verification_status' => 'verified',
                'xp_earned' => $xpEarned,
                'coins_earned' => $coinsEarned,
                'xp_balance' => (int)($bal['points'] ?? 0),
                'coin_balance' => (int)($bal['coins'] ?? 0),
                'task_progress' => $taskProgress,
                'new_achievements' => $newAchievements,
            ];
        } catch (Exception $e) {
            $pdo->rollBack();
            throw $e;
        }
    }

    private static function updateLinkedTasks(PDO $pdo, $userId, $activityType) {
        $todayKey = date('Y-m-d');
        $pillar = 'core';
        if (str_contains($activityType, 'quran')) $pillar = 'quran';
        elseif (str_contains($activityType, 'adhkar')) $pillar = 'adhkar';
        elseif (str_contains($activityType, 'dua')) $pillar = 'dua';
        elseif (str_contains($activityType, 'share')) $pillar = 'share';

        // البحث عن المهام غير المكتملة لهذه الركيزة
        $stmtTasks = $pdo->prepare("SELECT id, target_count, xp_reward, coin_reward FROM itqan_tasks WHERE pillar = ? LIMIT 2");
        $stmtTasks->execute([$pillar]);
        $tasks = $stmtTasks->fetchAll();

        $updatedProgress = [];
        foreach ($tasks as $t) {
            $taskId = $t['id'];
            $target = (int)$t['target_count'];

            $stmtCheck = $pdo->prepare("SELECT id, progress_count, is_completed FROM user_task_progress WHERE user_id = ? AND task_id = ? AND period_key = ?");
            $stmtCheck->execute([$userId, $taskId, $todayKey]);
            $row = $stmtCheck->fetch();

            if (!$row) {
                $completed = ($target <= 1) ? 1 : 0;
                $stmtIns = $pdo->prepare("INSERT INTO user_task_progress (user_id, task_id, period_key, progress_count, is_completed, completed_at) VALUES (?, ?, ?, 1, ?, ?)");
                $stmtIns->execute([$userId, $taskId, $todayKey, $completed, $completed ? date('Y-m-d H:i:s') : null]);
                $updatedProgress[] = ['task_id' => $taskId, 'progress' => 1, 'target' => $target, 'completed' => (bool)$completed];
            } elseif (!$row['is_completed']) {
                $newProg = (int)$row['progress_count'] + 1;
                $completed = ($newProg >= $target) ? 1 : 0;
                $stmtUp = $pdo->prepare("UPDATE user_task_progress SET progress_count = ?, is_completed = ?, completed_at = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?");
                $stmtUp->execute([$newProg, $completed, $completed ? date('Y-m-d H:i:s') : null, $row['id']]);
                $updatedProgress[] = ['task_id' => $taskId, 'progress' => $newProg, 'target' => $target, 'completed' => (bool)$completed];
            }
        }
        return $updatedProgress;
    }

    private static function checkAchievements(PDO $pdo, $userId) {
        $stmtAll = $pdo->query("SELECT id, badge_key, title, pillar, required_count FROM achievements");
        $all = $stmtAll->fetchAll();

        $stmtEarned = $pdo->prepare("SELECT achievement_id FROM user_achievements WHERE user_id = ?");
        $stmtEarned->execute([$userId]);
        $earnedIds = $stmtEarned->fetchAll(PDO::FETCH_COLUMN);

        $newlyEarned = [];
        // عدد الأنشطة الإجمالية للمستخدم
        $actCountStmt = $pdo->prepare("SELECT COUNT(*) FROM activity_logs WHERE user_id = ?");
        $actCountStmt->execute([$userId]);
        $actCount = (int)$actCountStmt->fetchColumn();

        foreach ($all as $ach) {
            if (in_array($ach['id'], $earnedIds)) {
                continue;
            }
            if ($actCount >= (int)$ach['required_count']) {
                $ins = $pdo->prepare("INSERT INTO user_achievements (user_id, achievement_id, earned_at) VALUES (?, ?, CURRENT_TIMESTAMP)");
                $ins->execute([$userId, $ach['id']]);
                $newlyEarned[] = [
                    'id' => $ach['id'],
                    'key' => $ach['badge_key'],
                    'title' => $ach['title'],
                ];
            }
        }
        return $newlyEarned;
    }
}

