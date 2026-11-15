<?php

namespace App\Http\Controllers;

use App\Config\Database;
use App\Services\GamificationService;
use App\Services\LevelCalculationService;
use App\Services\StreakService;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use PDO;

class GamificationController {
    public function getProfile(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يلزم تسجيل الدخول.']], 401);
        }

        $pdo = Database::getConnection();
        $userId = $user['id'];
        $totalPoints = (int)($user['points'] ?? 0);
        $totalCoins = (int)($user['coins'] ?? 0);

        // حساب معلومات المستوى
        $levelInfo = LevelCalculationService::calculateLevelInfo($totalPoints);

        // حساب الأوسمة
        $totalAch = (int)$pdo->query("SELECT COUNT(*) FROM achievements")->fetchColumn();
        $achStmt = $pdo->prepare("SELECT COUNT(*) FROM user_achievements WHERE user_id = ?");
        $achStmt->execute([$userId]);
        $earnedAch = (int)$achStmt->fetchColumn();

        // حساب المهام
        $todayKey = date('Y-m-d');
        $totalTasks = (int)$pdo->query("SELECT COUNT(*) FROM itqan_tasks")->fetchColumn();
        $compTasksStmt = $pdo->prepare("SELECT COUNT(*) FROM user_task_progress WHERE user_id = ? AND period_key = ? AND is_completed = 1");
        $compTasksStmt->execute([$userId, $todayKey]);
        $compTasks = (int)$compTasksStmt->fetchColumn();

        // حساب السلسلة
        $streak = StreakService::getStreak($userId);

        // إحصائيات الركائز الأربع
        $pillars = [
            'quran' => 'واحة القرآن: متصل',
            'adhkar' => 'حديقة الأذكار: نشط',
            'dua' => 'بستان الأدعية: مستمر',
            'share' => 'ميدان الخير: فعال',
        ];

        return Response::json([
            'data' => [
                'user' => [
                    'id' => (int)$user['id'],
                    'name' => $user['name'],
                    'email' => $user['email'],
                    'phone' => $user['phone'],
                    'referral_code' => $user['referral_code'] ?? '',
                    'member_since' => substr($user['created_at'], 0, 10),
                ],
                'stats' => [
                    'total_xp' => $totalPoints,
                    'total_coins' => $totalCoins,
                    'level' => $levelInfo,
                    'achievements' => [
                        'earned' => $earnedAch,
                        'total' => $totalAch,
                    ],
                    'tasks' => [
                        'completed_total' => $compTasks,
                        'total_available' => $totalTasks,
                    ],
                    'streak' => [
                        'current' => $streak['current_streak'],
                        'longest' => $streak['longest_streak'],
                    ],
                    'active_today' => $streak['active_today'],
                    'pillars' => $pillars,
                ]
            ]
        ]);
    }

    public function getTasks(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يلزم تسجيل الدخول.']], 401);
        }

        $pdo = Database::getConnection();
        $userId = $user['id'];
        $todayKey = date('Y-m-d');

        $tasks = $pdo->query("SELECT * FROM itqan_tasks ORDER BY zone_number ASC, id ASC")->fetchAll();

        $progStmt = $pdo->prepare("SELECT task_id, progress_count, is_completed FROM user_task_progress WHERE user_id = ? AND period_key = ?");
        $progStmt->execute([$userId, $todayKey]);
        $progressMap = [];
        foreach ($progStmt->fetchAll() as $p) {
            $progressMap[$p['task_id']] = $p;
        }

        $taskList = [];
        $completedCount = 0;

        foreach ($tasks as $t) {
            $taskId = $t['id'];
            $prog = $progressMap[$taskId] ?? null;
            $currentProg = $prog ? (int)$prog['progress_count'] : 0;
            $isComp = $prog ? (bool)$prog['is_completed'] : false;

            if ($isComp) {
                $status = 'completed';
                $completedCount++;
            } elseif ($currentProg > 0) {
                $status = 'in_progress';
            } else {
                $status = 'not_started';
            }

            $taskList[] = [
                'id' => (int)$taskId,
                'key' => $t['task_key'],
                'title' => $t['title'],
                'description' => $t['description'],
                'pillar' => $t['pillar'],
                'cadence' => $t['cadence'],
                'target' => (int)$t['target_count'],
                'progress' => $currentProg,
                'status' => $status,
                'completed' => $isComp,
                'xp_reward' => (int)$t['xp_reward'],
                'coin_reward' => (int)$t['coin_reward'],
                'period_key' => $todayKey,
            ];
        }

        return Response::json([
            'data' => [
                'counts' => [
                    'total' => count($taskList),
                    'completed' => $completedCount,
                ],
                'tasks' => $taskList,
            ]
        ]);
    }

    public function getJourney(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يلزم تسجيل الدخول.']], 401);
        }

        $totalPoints = (int)($user['points'] ?? 0);
        $stageId = min(5, max(1, floor($totalPoints / 300) + 1));

        $zones = [
            1 => ['name' => 'واحة القرآن', 'title' => 'واحة القرآن الشريف'],
            2 => ['name' => 'حديقة الأذكار', 'title' => 'حديقة الأذكار وحصن المسلم'],
            3 => ['name' => 'بستان الأدعية', 'title' => 'بستان الأدعية والمناجاة'],
            4 => ['name' => 'ميدان الخير', 'title' => 'ميدان الخير ونشر الأثر'],
            5 => ['name' => 'قمة الإتقان', 'title' => 'قمة الإتقان وبلوغ التمام'],
        ];

        return Response::json([
            'data' => [
                'journey' => [
                    'total_stages' => 5,
                    'completed_stages' => max(0, $stageId - 1),
                    'current_stage' => [
                        'id' => $stageId,
                        'name' => $zones[$stageId]['name'],
                        'title' => $zones[$stageId]['title'],
                    ],
                ]
            ]
        ]);
    }

    public function getStreak(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يلزم تسجيل الدخول.']], 401);
        }

        $streak = StreakService::getStreak($user['id']);
        return Response::json([
            'data' => $streak
        ]);
    }

    public function getAchievements(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يلزم تسجيل الدخول.']], 401);
        }

        $pdo = Database::getConnection();
        $userId = $user['id'];

        $allAch = $pdo->query("SELECT * FROM achievements ORDER BY id ASC")->fetchAll();

        $userAchStmt = $pdo->prepare("SELECT achievement_id, earned_at FROM user_achievements WHERE user_id = ?");
        $userAchStmt->execute([$userId]);
        $earnedMap = [];
        foreach ($userAchStmt->fetchAll() as $row) {
            $earnedMap[$row['achievement_id']] = $row['earned_at'];
        }

        $items = [];
        $earnedCount = 0;
        foreach ($allAch as $a) {
            $id = $a['id'];
            $isEarned = isset($earnedMap[$id]);
            if ($isEarned) $earnedCount++;

            $items[] = [
                'id' => (int)$id,
                'key' => $a['badge_key'],
                'title' => $a['title'],
                'description' => $a['description'],
                'pillar' => $a['pillar'],
                'rarity' => $a['rarity'],
                'icon' => $a['icon_name'],
                'is_earned' => $isEarned,
                'earned_at' => $earnedMap[$id] ?? null,
            ];
        }

        return Response::json([
            'data' => [
                'total' => count($items),
                'earned' => $earnedCount,
                'achievements' => $items,
            ]
        ]);
    }

    public function getLeaderboard(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        $currentUserId = $user ? $user['id'] : 0;

        $pdo = Database::getConnection();
        $limit = min(50, max(1, (int)$request->query('limit', 10)));

        $stmt = $pdo->query("SELECT id, name, points, coins, level FROM app_users ORDER BY points DESC, id ASC LIMIT $limit");
        $rows = $stmt->fetchAll();

        $top = [];
        $rank = 1;
        $userInTop = false;

        foreach ($rows as $r) {
            $lvlInfo = LevelCalculationService::calculateLevelInfo($r['points']);
            $isMe = ((int)$r['id'] === (int)$currentUserId);
            if ($isMe) $userInTop = true;

            $top[] = [
                'rank' => $rank,
                'user_id' => (int)$r['id'],
                'name' => $r['name'],
                'level' => $lvlInfo['number'],
                'level_title' => $lvlInfo['title'],
                'score' => (int)$r['points'],
            ];
            $rank++;
        }

        // إيجاد رتبة المستخدم الحالي إذا لم يكن في العشرة الأوائل
        $myRank = null;
        $myScore = 0;
        $myLevel = 1;
        $myLevelTitle = 'المبتدئ';

        if ($user) {
            $myScore = (int)$user['points'];
            $myLvl = LevelCalculationService::calculateLevelInfo($myScore);
            $myLevel = $myLvl['number'];
            $myLevelTitle = $myLvl['title'];

            if ($userInTop) {
                foreach ($top as $t) {
                    if ($t['user_id'] == $currentUserId) {
                        $myRank = $t['rank'];
                        break;
                    }
                }
            } else {
                $rankStmt = $pdo->prepare("SELECT COUNT(*) + 1 as user_rank FROM app_users WHERE points > ?");
                $rankStmt->execute([$myScore]);
                $myRank = (int)$rankStmt->fetchColumn();
            }
        }

        return Response::json([
            'data' => [
                'period' => 'all_time',
                'score_type' => 'نقطة إتقان',
                'top' => $top,
                'me' => [
                    'rank' => $myRank,
                    'user_id' => (int)$currentUserId,
                    'name' => $user ? $user['name'] : 'أنت',
                    'level' => $myLevel,
                    'level_title' => $myLevelTitle,
                    'score' => $myScore,
                    'in_top' => $userInTop,
                ]
            ]
        ]);
    }

    public function recordActivity(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'انتهت الجلسة.']], 401);
        }

        $activityType = $request->input('activity_type');
        $idempotencyKey = $request->input('idempotency_key');
        $sourceType = $request->input('source_type');
        $sourceId = $request->input('source_id');
        $metadata = $request->input('metadata');

        if (empty($activityType) || empty($idempotencyKey)) {
            return Response::json([
                'error' => [
                    'status' => 422,
                    'message' => 'نوع النشاط ومفتاح الأمان (idempotency_key) مطلوبان.',
                ]
            ], 422);
        }

        try {
            $result = GamificationService::recordActivity(
                $user['id'],
                $activityType,
                $idempotencyKey,
                $sourceType,
                $sourceId,
                $metadata
            );

            return Response::json([
                'status' => 'success',
                'data' => $result
            ]);
        } catch (\Exception $e) {
            return Response::json([
                'error' => [
                    'status' => 500,
                    'message' => 'تعذر تسجيل النشاط: ' . $e->getMessage(),
                ]
            ], 500);
        }
    }
}

