<?php

namespace App\Circles\Services;

use App\Config\Database;
use PDO;

class CirclePermissionService {
    protected PDO $pdo;

    public function __construct() {
        $this->pdo = Database::getConnection();
    }

    /**
     * التحقق من عضوية المستخدم وصلاحيته المحددة داخل نطاق الدائرة (Scope Isolation)
     */
    public function can(int|string $circleIdentifier, int $userId, string $permissionKey): bool {
        $circleId = $this->resolveCircleId($circleIdentifier);
        if (!$circleId) return false;

        $member = $this->getMember($circleId, $userId);
        if (!$member || $member['status'] !== 'active') {
            return false;
        }

        $memberId = (int)$member['id'];

        // 1. فحص الاستثناءات الفردية أولاً (Overrides)
        $overrideStmt = $this->pdo->prepare("
            SELECT o.effect 
            FROM circle_member_permission_overrides o
            JOIN circle_permissions p ON o.permission_id = p.id
            WHERE o.circle_member_id = ? AND p.key = ?
            ORDER BY o.id DESC LIMIT 1
        ");
        $overrideStmt->execute([$memberId, $permissionKey]);
        $override = $overrideStmt->fetchColumn();

        if ($override === 'deny') return false;
        if ($override === 'grant') return true;

        // 2. فحص الصلاحيات المرتبطة بأدوار العضو في الدائرة
        $rolePermStmt = $this->pdo->prepare("
            SELECT COUNT(*) 
            FROM circle_member_roles mr
            JOIN circle_role_permissions rp ON mr.role_id = rp.role_id
            JOIN circle_permissions p ON rp.permission_id = p.id
            WHERE mr.circle_member_id = ? AND p.key = ?
        ");
        $rolePermStmt->execute([$memberId, $permissionKey]);
        return (int)$rolePermStmt->fetchColumn() > 0;
    }

    /**
     * جلب قائمة كافة المفاتيح المصرح بها لهذا العضو في الدائرة
     */
    public function getMemberPermissions(int $circleId, int $userId): array {
        $member = $this->getMember($circleId, $userId);
        if (!$member || $member['status'] !== 'active') {
            return [];
        }

        $memberId = (int)$member['id'];

        // جلب صلاحيات الأدوار
        $stmt = $this->pdo->prepare("
            SELECT DISTINCT p.key 
            FROM circle_member_roles mr
            JOIN circle_role_permissions rp ON mr.role_id = rp.role_id
            JOIN circle_permissions p ON rp.permission_id = p.id
            WHERE mr.circle_member_id = ?
        ");
        $stmt->execute([$memberId]);
        $permissions = $stmt->fetchAll(PDO::FETCH_COLUMN);

        // تطبيق الاستثناءات
        $overridesStmt = $this->pdo->prepare("
            SELECT p.key, o.effect
            FROM circle_member_permission_overrides o
            JOIN circle_permissions p ON o.permission_id = p.id
            WHERE o.circle_member_id = ?
        ");
        $overridesStmt->execute([$memberId]);
        $overrides = $overridesStmt->fetchAll();

        $permSet = array_flip($permissions);
        foreach ($overrides as $ov) {
            if ($ov['effect'] === 'deny') {
                unset($permSet[$ov['key']]);
            } elseif ($ov['effect'] === 'grant') {
                $permSet[$ov['key']] = true;
            }
        }

        return array_keys($permSet);
    }

    public function getMember(int $circleId, int $userId): ?array {
        $stmt = $this->pdo->prepare("
            SELECT * FROM circle_members 
            WHERE circle_id = ? AND user_id = ? AND status = 'active'
            LIMIT 1
        ");
        $stmt->execute([$circleId, $userId]);
        $res = $stmt->fetch();
        return $res ?: null;
    }

    public function resolveCircleId(int|string $identifier): ?int {
        if (is_numeric($identifier)) {
            return (int)$identifier;
        }
        $stmt = $this->pdo->prepare("SELECT id FROM circles WHERE uuid = ? LIMIT 1");
        $stmt->execute([$identifier]);
        $id = $stmt->fetchColumn();
        return $id ? (int)$id : null;
    }
}
