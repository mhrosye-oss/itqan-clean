<?php

namespace App\Circles\Services;

use App\Config\Database;
use PDO;
use Exception;

class CircleMembershipService {
    protected PDO $pdo;
    protected CirclePermissionService $permissions;

    public function __construct() {
        $this->pdo = Database::getConnection();
        $this->permissions = new CirclePermissionService();
    }

    /**
     * جلب قائمة أعضاء الدائرة مع مراعاة كاملة لخصوصية العبادة
     * (لا يعرض تفاصيل العبادة الفردية ولا أوقات فتح الهمسات ولا لوحات مقارنة)
     */
    public function getMembers(string $circleUuid, int $userId): array {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        if (!$this->permissions->can($circleId, $userId, 'members.view')) {
            throw new Exception('ليس لديك صلاحية عرض أعضاء الدائرة');
        }

        $stmt = $this->pdo->prepare("
            SELECT 
                m.id as member_id, m.uuid as member_uuid, m.status, m.joined_at,
                m.user_id, m.member_profile_id,
                u.name as user_name, u.email as user_email,
                p.display_name as profile_name, p.age_group, p.profile_type
            FROM circle_members m
            LEFT JOIN app_users u ON m.user_id = u.id
            LEFT JOIN circle_member_profiles p ON m.member_profile_id = p.id
            WHERE m.circle_id = ? AND m.status = 'active'
            ORDER BY m.joined_at ASC
        ");
        $stmt->execute([$circleId]);
        $rows = $stmt->fetchAll();

        $members = [];
        foreach ($rows as $r) {
            $memberId = (int)$r['member_id'];

            // جلب الأدوار
            $rolesStmt = $this->pdo->prepare("
                SELECT r.key, r.name 
                FROM circle_member_roles mr
                JOIN circle_roles r ON mr.role_id = r.id
                WHERE mr.circle_member_id = ?
            ");
            $rolesStmt->execute([$memberId]);
            $roles = $rolesStmt->fetchAll();

            // جلب صلة القرابة أو العلاقة
            $relStmt = $this->pdo->prepare("
                SELECT rt.key, rt.name 
                FROM circle_member_relationships mr
                JOIN circle_relationship_types rt ON mr.relationship_type_id = rt.id
                WHERE mr.circle_member_id = ?
                LIMIT 1
            ");
            $relStmt->execute([$memberId]);
            $relationship = $relStmt->fetch() ?: null;

            $displayName = $r['user_id'] ? $r['user_name'] : $r['profile_name'];
            $isManagedProfile = !empty($r['member_profile_id']);

            $members[] = [
                'uuid' => $r['member_uuid'],
                'display_name' => $displayName,
                'is_managed_profile' => $isManagedProfile,
                'age_group' => $r['age_group'] ?? 'adult',
                'roles' => $roles,
                'relationship' => $relationship,
                'joined_at' => $r['joined_at']
            ];
        }

        return $members;
    }

    /**
     * إنشاء ملف عضوية مستقل لطفل أو فرد بدون حساب مستقل
     */
    public function createManagedProfile(string $circleUuid, int $userId, array $data): array {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        if (!$this->permissions->can($circleId, $userId, 'members.invite')) {
            throw new Exception('ليس لديك صلاحية إضافة أعضاء إلى الدائرة');
        }

        $displayName = trim($data['display_name'] ?? '');
        $ageGroup = trim($data['age_group'] ?? 'child');
        $relationshipKey = trim($data['relationship'] ?? '');

        if (empty($displayName)) {
            throw new Exception('الاسم المعروض للعضو مطلوب');
        }

        $profileUuid = CircleService::generateUuid();
        $memberUuid = CircleService::generateUuid();

        $this->pdo->beginTransaction();
        try {
            // 1. إنشاء ملف العضو المستقل
            $insProfile = $this->pdo->prepare("
                INSERT INTO circle_member_profiles (uuid, display_name, age_group, profile_type, created_by)
                VALUES (?, ?, ?, 'managed', ?)
            ");
            $insProfile->execute([$profileUuid, $displayName, $ageGroup, $userId]);
            $profileId = (int)$this->pdo->lastInsertId();

            // 2. إنشاء العضوية في الدائرة
            $insMember = $this->pdo->prepare("
                INSERT INTO circle_members (uuid, circle_id, member_profile_id, status)
                VALUES (?, ?, ?, 'active')
            ");
            $insMember->execute([$memberUuid, $circleId, $profileId]);
            $memberId = (int)$this->pdo->lastInsertId();

            // 3. إسناد دور young_member
            $roleStmt = $this->pdo->prepare("SELECT id FROM circle_roles WHERE key = 'young_member' LIMIT 1");
            $roleStmt->execute();
            $roleId = $roleStmt->fetchColumn() ?: 5;

            $this->pdo->prepare("
                INSERT INTO circle_member_roles (circle_member_id, role_id, assigned_by)
                VALUES (?, ?, ?)
            ")->execute([$memberId, (int)$roleId, $userId]);

            // 4. توثيق العلاقة (ابن، ابنة، إلخ)
            if (!empty($relationshipKey)) {
                $relTypeStmt = $this->pdo->prepare("SELECT id FROM circle_relationship_types WHERE key = ? LIMIT 1");
                $relTypeStmt->execute([$relationshipKey]);
                $relTypeId = $relTypeStmt->fetchColumn();
                if ($relTypeId) {
                    $this->pdo->prepare("
                        INSERT INTO circle_member_relationships (circle_member_id, relationship_type_id)
                        VALUES (?, ?)
                    ")->execute([$memberId, (int)$relTypeId]);
                }
            }

            // 5. ربط الوصاية الأسرية مع ولي الأمر
            $guardianMember = $this->permissions->getMember($circleId, $userId);
            if ($guardianMember) {
                $this->pdo->prepare("
                    INSERT INTO family_guardianships (circle_id, guardian_member_id, ward_member_id, scope)
                    VALUES (?, ?, ?, 'parental')
                ")->execute([$circleId, (int)$guardianMember['id'], $memberId]);
            }

            // 6. تسجيل العملية الإدارية
            $this->pdo->prepare("
                INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json)
                VALUES (?, ?, 'member.profile_created', ?)
            ")->execute([$circleId, $guardianMember['id'] ?? null, json_encode(['profile_name' => $displayName])]);

            $this->pdo->commit();

            return [
                'member_uuid' => $memberUuid,
                'display_name' => $displayName,
                'age_group' => $ageGroup,
                'status' => 'active'
            ];
        } catch (Exception $e) {
            $this->pdo->rollBack();
            throw $e;
        }
    }

    /**
     * إسناد دور تنظيمي لعضو
     */
    public function assignRole(string $circleUuid, string $targetMemberUuid, string $roleKey, int $actorUserId): void {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        if (!$this->permissions->can($circleId, $actorUserId, 'members.roles.assign')) {
            throw new Exception('ليس لديك صلاحية تعيين أدوار الأعضاء');
        }

        $targetMemberStmt = $this->pdo->prepare("SELECT id FROM circle_members WHERE uuid = ? AND circle_id = ? LIMIT 1");
        $targetMemberStmt->execute([$targetMemberUuid, $circleId]);
        $targetMemberId = $targetMemberStmt->fetchColumn();
        if (!$targetMemberId) throw new Exception('العضو المطلوب غير موجود في الدائرة');

        $roleStmt = $this->pdo->prepare("SELECT id FROM circle_roles WHERE key = ? LIMIT 1");
        $roleStmt->execute([$roleKey]);
        $roleId = $roleStmt->fetchColumn();
        if (!$roleId) throw new Exception('الدور المطلوب غير صالح');

        // التحقق من عدم وجود الدور مسبقاً
        $chk = $this->pdo->prepare("SELECT COUNT(*) FROM circle_member_roles WHERE circle_member_id = ? AND role_id = ?");
        $chk->execute([(int)$targetMemberId, (int)$roleId]);
        if ((int)$chk->fetchColumn() === 0) {
            $this->pdo->prepare("
                INSERT INTO circle_member_roles (circle_member_id, role_id, assigned_by)
                VALUES (?, ?, ?)
            ")->execute([(int)$targetMemberId, (int)$roleId, $actorUserId]);
        }
    }

    /**
     * مغادرة الدائرة بشكل اختياري (لا يؤثر على بيانات المستخدم الأساسية)
     */
    public function leaveCircle(string $circleUuid, int $userId): void {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        $member = $this->permissions->getMember($circleId, $userId);
        if (!$member) throw new Exception('أنت لست عضوًا في هذه الدائرة');

        // منشئ الدائرة لا يمكنه المغادرة ما لم ينقل الملكية
        $ownerStmt = $this->pdo->prepare("SELECT owner_id FROM circles WHERE id = ?");
        $ownerStmt->execute([$circleId]);
        $ownerId = (int)$ownerStmt->fetchColumn();
        if ($ownerId === $userId) {
            throw new Exception('قائد الدائرة لا يمكنه المغادرة. يرجى نقل القيادة أو حذف الدائرة');
        }

        $this->pdo->prepare("UPDATE circle_members SET status = 'left' WHERE id = ?")
            ->execute([(int)$member['id']]);

        $this->pdo->prepare("
            INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json)
            VALUES (?, ?, 'member.left', ?)
        ")->execute([$circleId, (int)$member['id'], json_encode(['user_id' => $userId])]);
    }

    /**
     * استبعاد أو إلغاء عضوية
     */
    public function removeMember(string $circleUuid, string $targetMemberUuid, int $actorUserId): void {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        if (!$this->permissions->can($circleId, $actorUserId, 'members.remove')) {
            throw new Exception('ليس لديك صلاحية استبعاد الأعضاء');
        }

        $targetMemberStmt = $this->pdo->prepare("SELECT id, user_id FROM circle_members WHERE uuid = ? AND circle_id = ? LIMIT 1");
        $targetMemberStmt->execute([$targetMemberUuid, $circleId]);
        $targetMember = $targetMemberStmt->fetch();
        if (!$targetMember) throw new Exception('العضو غير موجود');

        // لا يمكن لغير المالك إخراج مالك الدائرة
        $circleOwnerStmt = $this->pdo->prepare("SELECT owner_id FROM circles WHERE id = ?");
        $circleOwnerStmt->execute([$circleId]);
        $ownerId = (int)$circleOwnerStmt->fetchColumn();
        if ((int)$targetMember['user_id'] === $ownerId) {
            throw new Exception('لا يمكن استبعاد منشئ الدائرة');
        }

        $this->pdo->prepare("UPDATE circle_members SET status = 'left' WHERE id = ?")
            ->execute([(int)$targetMember['id']]);

        $actorMember = $this->permissions->getMember($circleId, $actorUserId);
        $this->pdo->prepare("
            INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json)
            VALUES (?, ?, 'member.removed', ?)
        ")->execute([$circleId, $actorMember['id'] ?? null, json_encode(['target_member' => $targetMemberUuid])]);
    }
}
