<?php

namespace App\Circles\Services;

use App\Config\Database;
use PDO;
use Exception;

class CircleActivityService {
    protected PDO $pdo;
    protected CirclePermissionService $permissions;

    public function __construct() {
        $this->pdo = Database::getConnection();
        $this->permissions = new CirclePermissionService();
    }

    /**
     * جلب قائمة الأنشطة التشاركية للدائرة
     */
    public function getActivities(string $circleUuid, int $userId): array {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        if (!$this->permissions->can($circleId, $userId, 'activities.view')) {
            throw new Exception('ليس لديك صلاحية عرض الأنشطة');
        }

        $stmt = $this->pdo->prepare("
            SELECT 
                a.id, a.uuid, a.title, a.configuration, a.status, a.starts_at, a.ends_at, a.created_at,
                t.key as type_key, t.name as type_name,
                c.current_count, c.target_count
            FROM circle_activities a
            JOIN circle_activity_types t ON a.activity_type_id = t.id
            LEFT JOIN circle_activity_counters c ON c.activity_id = a.id
            WHERE a.circle_id = ?
            ORDER BY a.created_at DESC
        ");
        $stmt->execute([$circleId]);
        $rows = $stmt->fetchAll();

        $activities = [];
        foreach ($rows as $r) {
            $activities[] = [
                'uuid' => $r['uuid'],
                'title' => $r['title'],
                'type' => [
                    'key' => $r['type_key'],
                    'name' => $r['type_name']
                ],
                'status' => $r['status'],
                'counter' => $r['current_count'] !== null ? [
                    'current' => (int)$r['current_count'],
                    'target' => (int)$r['target_count']
                ] : null,
                'starts_at' => $r['starts_at'],
                'ends_at' => $r['ends_at'],
                'created_at' => $r['created_at']
            ];
        }

        return $activities;
    }

    /**
     * إنشاء نشاط تشاركي جديد (تسبيح جماعي، ختمة، ورد، بستان)
     */
    public function createActivity(string $circleUuid, int $userId, array $data): array {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        if (!$this->permissions->can($circleId, $userId, 'activities.create')) {
            throw new Exception('ليس لديك صلاحية إنشاء أنشطة جديدة');
        }

        $typeKey = trim($data['type'] ?? 'tasbeeh');
        $title = trim($data['title'] ?? '');
        $targetCount = (int)($data['target_count'] ?? 100);
        $config = isset($data['configuration']) ? json_encode($data['configuration']) : null;

        if (empty($title)) {
            throw new Exception('عنوان النشاط مطلوب');
        }

        $typeStmt = $this->pdo->prepare("SELECT id FROM circle_activity_types WHERE key = ? LIMIT 1");
        $typeStmt->execute([$typeKey]);
        $typeId = $typeStmt->fetchColumn();
        if (!$typeId) throw new Exception('نوع النشاط غير صالح');

        $member = $this->permissions->getMember($circleId, $userId);
        if (!$member) throw new Exception('عضويتك غير صالحة');

        $activityUuid = CircleService::generateUuid();

        $this->pdo->beginTransaction();
        try {
            $stmt = $this->pdo->prepare("
                INSERT INTO circle_activities (
                    uuid, circle_id, activity_type_id, creator_member_id, title, configuration, status
                ) VALUES (?, ?, ?, ?, ?, ?, 'active')
            ");
            $stmt->execute([
                $activityUuid,
                $circleId,
                (int)$typeId,
                (int)$member['id'],
                $title,
                $config
            ]);
            $activityId = (int)$this->pdo->lastInsertId();

            // إنشاء عداد النشاط الجماعي
            $this->pdo->prepare("
                INSERT INTO circle_activity_counters (activity_id, counter_key, current_count, target_count)
                VALUES (?, 'total', 0, ?)
            ")->execute([$activityId, $targetCount]);

            $this->pdo->commit();

            return [
                'uuid' => $activityUuid,
                'title' => $title,
                'type' => $typeKey,
                'status' => 'active',
                'counter' => [
                    'current' => 0,
                    'target' => $targetCount
                ]
            ];
        } catch (Exception $e) {
            $this->pdo->rollBack();
            throw $e;
        }
    }

    /**
     * زيادة العداد الجماعي ذرياً مع حماية منع التكرار (Idempotency)
     * مع الالتزام التام بعدم إظهار مساهمة كل عضو فردياً في لوحة القائد
     */
    public function incrementCounter(string $activityUuid, int $userId, string $idempotencyKey, int $step = 1): array {
        $actStmt = $this->pdo->prepare("SELECT id, circle_id, status FROM circle_activities WHERE uuid = ? LIMIT 1");
        $actStmt->execute([$activityUuid]);
        $activity = $actStmt->fetch();
        if (!$activity) throw new Exception('النشاط غير موجود');

        if ($activity['status'] !== 'active') {
            throw new Exception('هذا النشاط غير نشط حالياً');
        }

        $circleId = (int)$activity['circle_id'];
        $activityId = (int)$activity['id'];

        if (!$this->permissions->can($circleId, $userId, 'activities.participate')) {
            throw new Exception('ليس لديك صلاحية المشاركة في أنشطة الدائرة');
        }

        $member = $this->permissions->getMember($circleId, $userId);
        if (!$member) throw new Exception('عضويتك غير صالحة');
        $memberId = (int)$member['id'];

        // 1. فحص منع التكرار (Idempotency Key)
        $idempStmt = $this->pdo->prepare("SELECT COUNT(*) FROM circle_activity_requests WHERE idempotency_key = ?");
        $idempStmt->execute([$idempotencyKey]);
        if ((int)$idempStmt->fetchColumn() > 0) {
            // تكرار الطلب، نعيد الرصيد الإجمالي دون تكرار الزيادة
            $countStmt = $this->pdo->prepare("SELECT current_count, target_count FROM circle_activity_counters WHERE activity_id = ?");
            $countStmt->execute([$activityId]);
            $counter = $countStmt->fetch();
            return [
                'current' => (int)($counter['current_count'] ?? 0),
                'target' => (int)($counter['target_count'] ?? 0),
                'already_processed' => true
            ];
        }

        $this->pdo->beginTransaction();
        try {
            // تسجيل مفتاح الـ Idempotency
            $this->pdo->prepare("
                INSERT INTO circle_activity_requests (activity_id, member_id, idempotency_key)
                VALUES (?, ?, ?)
            ")->execute([$activityId, $memberId, $idempotencyKey]);

            // زيادة العداد ذرياً في قاعدة البيانات
            $safeStep = max(1, min($step, 100)); // حماية من القيم الشاذة
            $this->pdo->prepare("
                UPDATE circle_activity_counters 
                SET current_count = current_count + ?, updated_at = CURRENT_TIMESTAMP
                WHERE activity_id = ?
            ")->execute([$safeStep, $activityId]);

            $countStmt = $this->pdo->prepare("SELECT current_count, target_count FROM circle_activity_counters WHERE activity_id = ?");
            $countStmt->execute([$activityId]);
            $counter = $countStmt->fetch();

            $this->pdo->commit();

            return [
                'current' => (int)($counter['current_count'] ?? 0),
                'target' => (int)($counter['target_count'] ?? 0),
                'already_processed' => false
            ];
        } catch (Exception $e) {
            $this->pdo->rollBack();
            throw $e;
        }
    }
}
