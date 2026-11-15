<?php

namespace App\Circles\Services;

use App\Config\Database;
use PDO;
use Exception;

class CircleService {
    protected PDO $pdo;
    protected CirclePermissionService $permissions;

    public function __construct() {
        $this->pdo = Database::getConnection();
        $this->permissions = new CirclePermissionService();
    }

    public static function generateUuid(): string {
        $data = random_bytes(16);
        $data[6] = chr((ord($data[6]) & 0x0f) | 0x40); // UUID v4
        $data[8] = chr((ord($data[8]) & 0x3f) | 0x80);
        return vsprintf('%s%s-%s-%s-%s-%s%s%s', str_split(bin2hex($data), 4));
    }

    /**
     * جلب كافة الدوائر التي ينتمي إليها المستخدم مع دوره وعلاقته في كل دائرة
     */
    public function getUserCircles(int $userId): array {
        $stmt = $this->pdo->prepare("
            SELECT 
                c.id, c.uuid, c.name, c.description, c.status, c.privacy_mode, c.created_at,
                t.key as type_key, t.name as type_name,
                m.id as member_id, m.uuid as member_uuid, m.status as member_status, m.joined_at,
                (SELECT COUNT(*) FROM circle_members cm WHERE cm.circle_id = c.id AND cm.status = 'active') as members_count,
                (SELECT COUNT(*) FROM circle_activities ca WHERE ca.circle_id = c.id AND ca.status = 'active') as active_activities_count
            FROM circle_members m
            JOIN circles c ON m.circle_id = c.id
            JOIN circle_types t ON c.type_id = t.id
            WHERE m.user_id = ? AND m.status = 'active' AND c.deleted_at IS NULL
            ORDER BY m.joined_at DESC
        ");
        $stmt->execute([$userId]);
        $rows = $stmt->fetchAll();

        $circles = [];
        foreach ($rows as $r) {
            $memberId = (int)$r['member_id'];
            
            // جلب أدوار العضو في هذه الدائرة
            $rolesStmt = $this->pdo->prepare("
                SELECT r.key, r.name 
                FROM circle_member_roles mr
                JOIN circle_roles r ON mr.role_id = r.id
                WHERE mr.circle_member_id = ?
            ");
            $rolesStmt->execute([$memberId]);
            $roles = $rolesStmt->fetchAll();

            // جلب علاقة العضو في هذه الدائرة
            $relStmt = $this->pdo->prepare("
                SELECT rt.key, rt.name 
                FROM circle_member_relationships mr
                JOIN circle_relationship_types rt ON mr.relationship_type_id = rt.id
                WHERE mr.circle_member_id = ?
                LIMIT 1
            ");
            $relStmt->execute([$memberId]);
            $relationship = $relStmt->fetch() ?: null;

            $circles[] = [
                'uuid' => $r['uuid'],
                'name' => $r['name'],
                'description' => $r['description'],
                'type' => [
                    'key' => $r['type_key'],
                    'name' => $r['type_name']
                ],
                'status' => $r['status'],
                'privacy_mode' => $r['privacy_mode'],
                'members_count' => (int)$r['members_count'],
                'active_activities_count' => (int)$r['active_activities_count'],
                'my_membership' => [
                    'uuid' => $r['member_uuid'],
                    'roles' => $roles,
                    'relationship' => $relationship
                ]
            ];
        }

        return $circles;
    }

    /**
     * إنشاء دائرة جديدة من قبل المستخدم بحساب موحد
     */
    public function createCircle(int $userId, array $data): array {
        $name = trim($data['name'] ?? '');
        $typeKey = trim($data['type'] ?? 'family');
        $description = trim($data['description'] ?? '');
        $privacyMode = trim($data['privacy_mode'] ?? 'private');
        $relationshipKey = trim($data['relationship'] ?? '');

        if (empty($name)) {
            throw new Exception('اسم الدائرة مطلوب');
        }

        // التحقق من نوع الدائرة
        $typeStmt = $this->pdo->prepare("SELECT id, key, name FROM circle_types WHERE key = ? AND is_active = 1");
        $typeStmt->execute([$typeKey]);
        $circleType = $typeStmt->fetch();
        if (!$circleType) {
            throw new Exception('نوع الدائرة غير صالح أو غير مفعل');
        }

        $typeId = (int)$circleType['id'];
        $circleUuid = self::generateUuid();
        $memberUuid = self::generateUuid();

        $this->pdo->beginTransaction();
        try {
            // 1. إنشاء الدائرة
            $insCircle = $this->pdo->prepare("
                INSERT INTO circles (uuid, type_id, owner_id, name, description, status, privacy_mode)
                VALUES (?, ?, ?, ?, ?, 'active', ?)
            ");
            $insCircle->execute([$circleUuid, $typeId, $userId, $name, $description, $privacyMode]);
            $circleId = (int)$this->pdo->lastInsertId();

            // 2. إنشاء عضوية المنشئ
            $insMember = $this->pdo->prepare("
                INSERT INTO circle_members (uuid, circle_id, user_id, status)
                VALUES (?, ?, ?, 'active')
            ");
            $insMember->execute([$memberUuid, $circleId, $userId]);
            $memberId = (int)$this->pdo->lastInsertId();

            // 3. إسناد دور القائد (Leader) للمنشئ
            $leaderRoleStmt = $this->pdo->prepare("SELECT id FROM circle_roles WHERE key = 'leader' LIMIT 1");
            $leaderRoleStmt->execute();
            $leaderRoleId = (int)$leaderRoleStmt->fetchColumn();

            $insRole = $this->pdo->prepare("
                INSERT INTO circle_member_roles (circle_member_id, role_id, assigned_by)
                VALUES (?, ?, ?)
            ");
            $insRole->execute([$memberId, $leaderRoleId, $userId]);

            // 4. توثيق صلة القرابة/العلاقة إن حددت
            if (!empty($relationshipKey)) {
                $relTypeStmt = $this->pdo->prepare("
                    SELECT id FROM circle_relationship_types 
                    WHERE key = ? AND (circle_type_id = ? OR circle_type_id IS NULL)
                    LIMIT 1
                ");
                $relTypeStmt->execute([$relationshipKey, $typeId]);
                $relTypeId = $relTypeStmt->fetchColumn();
                if ($relTypeId) {
                    $this->pdo->prepare("
                        INSERT INTO circle_member_relationships (circle_member_id, relationship_type_id)
                        VALUES (?, ?)
                    ")->execute([$memberId, (int)$relTypeId]);
                }
            }

            // 5. تسجيل حدث إداري
            $this->pdo->prepare("
                INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json)
                VALUES (?, ?, 'circle.created', ?)
            ")->execute([$circleId, $memberId, json_encode(['creator_user_id' => $userId, 'name' => $name])]);

            $this->pdo->commit();

            return $this->getCircleDetails($circleUuid, $userId);
        } catch (Exception $e) {
            $this->pdo->rollBack();
            throw $e;
        }
    }

    /**
     * جلب تفاصيل دائرة وسياق المستخدم النشط
     */
    public function getCircleDetails(string $circleUuid, int $userId): array {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) {
            throw new Exception('الدائرة غير موجودة');
        }

        $stmt = $this->pdo->prepare("
            SELECT c.*, t.key as type_key, t.name as type_name,
                   (SELECT COUNT(*) FROM circle_members cm WHERE cm.circle_id = c.id AND cm.status = 'active') as members_count
            FROM circles c
            JOIN circle_types t ON c.type_id = t.id
            WHERE c.id = ? AND c.deleted_at IS NULL
        ");
        $stmt->execute([$circleId]);
        $circle = $stmt->fetch();
        if (!$circle) {
            throw new Exception('الدائرة غير موجودة أو محذوفة');
        }

        $member = $this->permissions->getMember($circleId, $userId);
        if (!$member) {
            throw new Exception('ليس لديك إذن للوصول إلى هذه الدائرة');
        }

        $memberId = (int)$member['id'];

        // جلب أدوار وعلاقة وصلاحيات العضو
        $rolesStmt = $this->pdo->prepare("
            SELECT r.key, r.name 
            FROM circle_member_roles mr
            JOIN circle_roles r ON mr.role_id = r.id
            WHERE mr.circle_member_id = ?
        ");
        $rolesStmt->execute([$memberId]);
        $roles = $rolesStmt->fetchAll();

        $relStmt = $this->pdo->prepare("
            SELECT rt.key, rt.name 
            FROM circle_member_relationships mr
            JOIN circle_relationship_types rt ON mr.relationship_type_id = rt.id
            WHERE mr.circle_member_id = ?
            LIMIT 1
        ");
        $relStmt->execute([$memberId]);
        $relationship = $relStmt->fetch() ?: null;

        $permissions = $this->permissions->getMemberPermissions($circleId, $userId);

        // تحديد الوحدات المفعلة بحسب نوع الدائرة
        $enabledModules = $this->getEnabledModulesForType($circle['type_key']);

        return [
            'circle' => [
                'uuid' => $circle['uuid'],
                'name' => $circle['name'],
                'description' => $circle['description'],
                'type' => [
                    'key' => $circle['type_key'],
                    'name' => $circle['type_name']
                ],
                'status' => $circle['status'],
                'privacy_mode' => $circle['privacy_mode'],
                'members_count' => (int)$circle['members_count'],
                'created_at' => $circle['created_at']
            ],
            'membership' => [
                'uuid' => $member['uuid'],
                'roles' => $roles,
                'relationship' => $relationship
            ],
            'permissions' => $permissions,
            'experience' => [
                'dashboard_key' => $circle['type_key'] . '_' . ($roles[0]['key'] ?? 'member'),
                'enabled_modules' => $enabledModules
            ]
        ];
    }

    /**
     * لوحة معلومات الدائرة التفاعلية
     */
    public function getCircleDashboard(string $circleUuid, int $userId): array {
        $details = $this->getCircleDetails($circleUuid, $userId);
        $circleId = $this->permissions->resolveCircleId($circleUuid);

        // جلب الأنشطة النشطة
        $actStmt = $this->pdo->prepare("
            SELECT a.uuid, a.title, a.status, t.key as type_key, t.name as type_name,
                   c.current_count, c.target_count
            FROM circle_activities a
            JOIN circle_activity_types t ON a.activity_type_id = t.id
            LEFT JOIN circle_activity_counters c ON c.activity_id = a.id
            WHERE a.circle_id = ? AND a.status = 'active'
            ORDER BY a.created_at DESC LIMIT 5
        ");
        $actStmt->execute([$circleId]);
        $activities = $actStmt->fetchAll();

        // جلب آخر همسة واردة للمستخدم أو للدائرة ككل
        $whispStmt = $this->pdo->prepare("
            SELECT w.uuid, wt.content, w.created_at
            FROM circle_whispers w
            JOIN circle_whisper_templates wt ON w.template_id = wt.id
            WHERE w.circle_id = ? AND w.status = 'active'
            ORDER BY w.created_at DESC LIMIT 1
        ");
        $whispStmt->execute([$circleId]);
        $latestWhisper = $whispStmt->fetch() ?: null;

        return array_merge($details, [
            'dashboard' => [
                'recent_activities' => $activities,
                'latest_whisper' => $latestWhisper
            ]
        ]);
    }

    protected function getEnabledModulesForType(string $typeKey): array {
        return match ($typeKey) {
            'family' => ['garden', 'whispers', 'tasbeeh', 'khatmah', 'guardianship'],
            'classroom' => ['curriculum', 'recitation', 'hifz_review', 'tasks'],
            'study_circle' => ['majlis', 'recitation', 'wird', 'khatmah'],
            'goodness' => ['initiatives', 'tasks', 'volunteer_roster'],
            'companions' => ['wird', 'tasbeeh', 'khatmah', 'whispers'],
            default => ['tasbeeh', 'wird', 'tasks']
        };
    }
}
