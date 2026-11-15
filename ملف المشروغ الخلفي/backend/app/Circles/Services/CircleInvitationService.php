<?php

namespace App\Circles\Services;

use App\Config\Database;
use PDO;
use Exception;

class CircleInvitationService {
    protected PDO $pdo;
    protected CirclePermissionService $permissions;

    public function __construct() {
        $this->pdo = Database::getConnection();
        $this->permissions = new CirclePermissionService();
    }

    /**
     * توليد كوبون دعوة آمن وعالي الإنتروبيا (يخزن الـ Hash فقط)
     */
    public function createInvitation(string $circleUuid, int $userId, array $data): array {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        if (!$this->permissions->can($circleId, $userId, 'members.invite')) {
            throw new Exception('ليس لديك صلاحية دعوة أعضاء إلى هذه الدائرة');
        }

        $targetRoleKey = $data['role'] ?? 'member';
        $relationshipKey = $data['relationship'] ?? null;
        $memberProfileUuid = $data['member_profile_uuid'] ?? null;
        $expiresInMinutes = (int)($data['expires_in_minutes'] ?? 15);

        // جلب معرف الدور
        $roleStmt = $this->pdo->prepare("SELECT id FROM circle_roles WHERE key = ? LIMIT 1");
        $roleStmt->execute([$targetRoleKey]);
        $targetRoleId = $roleStmt->fetchColumn() ?: null;

        // جلب معرف العلاقة إن وُجدت
        $relTypeId = null;
        if ($relationshipKey) {
            $relStmt = $this->pdo->prepare("SELECT id FROM circle_relationship_types WHERE key = ? LIMIT 1");
            $relStmt->execute([$relationshipKey]);
            $relTypeId = $relStmt->fetchColumn() ?: null;
        }

        // ربط ملف عضوية مستقل إن وجد
        $profileId = null;
        if ($memberProfileUuid) {
            $profStmt = $this->pdo->prepare("SELECT id FROM circle_member_profiles WHERE uuid = ? LIMIT 1");
            $profStmt->execute([$memberProfileUuid]);
            $profileId = $profStmt->fetchColumn() ?: null;
        }

        // توليد رمز الكوبون العشوائي
        $chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
        $part1 = '';
        $part2 = '';
        for ($i = 0; $i < 4; $i++) {
            $part1 .= $chars[random_int(0, strlen($chars) - 1)];
            $part2 .= $chars[random_int(0, strlen($chars) - 1)];
        }
        $rawToken = "ITQ-{$part1}-{$part2}";
        $tokenHash = hash('sha256', $rawToken);
        $tokenPrefix = substr($rawToken, 0, 7);

        $invitationUuid = CircleService::generateUuid();
        $expiresAt = date('Y-m-d H:i:s', time() + ($expiresInMinutes * 60));

        $stmt = $this->pdo->prepare("
            INSERT INTO circle_invitations (
                uuid, circle_id, created_by, target_role_id, relationship_type_id,
                member_profile_id, token_hash, token_prefix, status, expires_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'pending', ?)
        ");
        $stmt->execute([
            $invitationUuid,
            $circleId,
            $userId,
            $targetRoleId,
            $relTypeId,
            $profileId,
            $tokenHash,
            $tokenPrefix,
            $expiresAt
        ]);

        return [
            'uuid' => $invitationUuid,
            'token' => $rawToken,
            'token_prefix' => $tokenPrefix,
            'expires_at' => $expiresAt,
            'expires_in_minutes' => $expiresInMinutes,
            'qr_data' => "itqan://circle/invite?code={$rawToken}"
        ];
    }

    /**
     * معاينة تفاصيل الدعوة دون استهلاك الرمز
     */
    public function previewInvitation(string $rawToken): array {
        $rawToken = strtoupper(trim($rawToken));
        $tokenHash = hash('sha256', $rawToken);

        $stmt = $this->pdo->prepare("
            SELECT 
                i.uuid as invitation_uuid, i.status, i.expires_at,
                c.uuid as circle_uuid, c.name as circle_name, c.description as circle_desc,
                t.key as circle_type, t.name as circle_type_name,
                r.name as role_name, r.key as role_key,
                rt.name as relationship_name,
                u.name as inviter_name
            FROM circle_invitations i
            JOIN circles c ON i.circle_id = c.id
            JOIN circle_types t ON c.type_id = t.id
            JOIN app_users u ON i.created_by = u.id
            LEFT JOIN circle_roles r ON i.target_role_id = r.id
            LEFT JOIN circle_relationship_types rt ON i.relationship_type_id = rt.id
            WHERE i.token_hash = ?
            LIMIT 1
        ");
        $stmt->execute([$tokenHash]);
        $inv = $stmt->fetch();

        if (!$inv) {
            throw new Exception('رمز الدعوة غير صحيح أو غير موجود');
        }

        if ($inv['status'] !== 'pending') {
            throw new Exception('رمز الدعوة تم استخدامه مسبقاً أو تم إلغاؤه');
        }

        if (strtotime($inv['expires_at']) < time()) {
            throw new Exception('انتهت صلاحية رمز الدعوة');
        }

        return [
            'circle' => [
                'uuid' => $inv['circle_uuid'],
                'name' => $inv['circle_name'],
                'description' => $inv['circle_desc'],
                'type_key' => $inv['circle_type'],
                'type_name' => $inv['circle_type_name'],
            ],
            'inviter_name' => $inv['inviter_name'],
            'target_role' => $inv['role_name'] ?? 'عضو',
            'relationship' => $inv['relationship_name'] ?? null,
            'expires_at' => $inv['expires_at']
        ];
    }

    /**
     * قبول الدعوة والانضمام الذري للدائرة
     */
    public function redeemInvitation(string $rawToken, int $userId, array $deviceData = []): array {
        $rawToken = strtoupper(trim($rawToken));
        $tokenHash = hash('sha256', $rawToken);

        $this->pdo->beginTransaction();
        try {
            $stmt = $this->pdo->prepare("
                SELECT * FROM circle_invitations 
                WHERE token_hash = ?
                LIMIT 1
            ");
            $stmt->execute([$tokenHash]);
            $inv = $stmt->fetch();

            if (!$inv) {
                throw new Exception('رمز الدعوة غير صحيح');
            }

            if ($inv['status'] !== 'pending') {
                throw new Exception('رمز الدعوة مستخدم بالفعل أو ملغى');
            }

            if (strtotime($inv['expires_at']) < time()) {
                $this->pdo->prepare("UPDATE circle_invitations SET status = 'expired' WHERE id = ?")->execute([(int)$inv['id']]);
                throw new Exception('رمز الدعوة منتهي الصلاحية');
            }

            $circleId = (int)$inv['circle_id'];

            // 1. استهلاك الرمز ذرياً
            $upd = $this->pdo->prepare("
                UPDATE circle_invitations 
                SET status = 'redeemed', redeemed_at = CURRENT_TIMESTAMP, redeemed_by_user_id = ?
                WHERE id = ? AND status = 'pending'
            ");
            $upd->execute([$userId, (int)$inv['id']]);

            // 2. التحقق مما إذا كان المستخدم عضواً بالفعل في الدائرة
            $existingMemberStmt = $this->pdo->prepare("
                SELECT id, uuid FROM circle_members 
                WHERE circle_id = ? AND user_id = ? AND status = 'active'
                LIMIT 1
            ");
            $existingMemberStmt->execute([$circleId, $userId]);
            $existing = $existingMemberStmt->fetch();

            if ($existing) {
                $memberId = (int)$existing['id'];
                $memberUuid = $existing['uuid'];
            } else {
                $memberUuid = CircleService::generateUuid();
                $insMember = $this->pdo->prepare("
                    INSERT INTO circle_members (uuid, circle_id, user_id, status)
                    VALUES (?, ?, ?, 'active')
                ");
                $insMember->execute([$memberUuid, $circleId, $userId]);
                $memberId = (int)$this->pdo->lastInsertId();

                // إسناد الدور المحدد
                $roleId = $inv['target_role_id'];
                if (!$roleId) {
                    $defRoleStmt = $this->pdo->prepare("SELECT id FROM circle_roles WHERE key = 'member' LIMIT 1");
                    $defRoleStmt->execute();
                    $roleId = $defRoleStmt->fetchColumn() ?: 4;
                }

                $this->pdo->prepare("
                    INSERT INTO circle_member_roles (circle_member_id, role_id, assigned_by)
                    VALUES (?, ?, ?)
                ")->execute([$memberId, (int)$roleId, (int)$inv['created_by']]);

                // إسناد العلاقة إن وُجدت
                if (!empty($inv['relationship_type_id'])) {
                    $this->pdo->prepare("
                        INSERT INTO circle_member_relationships (circle_member_id, relationship_type_id)
                        VALUES (?, ?)
                    ")->execute([$memberId, (int)$inv['relationship_type_id']]);
                }
            }

            // 3. ربط جلسة جهاز إن توفرت
            if (!empty($deviceData['refresh_token'])) {
                $sessionUuid = CircleService::generateUuid();
                $refTokenHash = hash('sha256', $deviceData['refresh_token']);
                $deviceLabel = $deviceData['device_label'] ?? 'جهاز عضو';
                $sessionExpiry = date('Y-m-d H:i:s', time() + (30 * 86400)); // 30 يوماً

                $this->pdo->prepare("
                    INSERT INTO circle_device_sessions (
                        uuid, member_id, refresh_token_hash, device_label, expires_at
                    ) VALUES (?, ?, ?, ?, ?)
                ")->execute([$sessionUuid, $memberId, $refTokenHash, $deviceLabel, $sessionExpiry]);
            }

            // 4. تسجيل في السجل الأمني
            $this->pdo->prepare("
                INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json)
                VALUES (?, ?, 'invitation.redeemed', ?)
            ")->execute([$circleId, $memberId, json_encode(['invitation_uuid' => $inv['uuid'], 'user_id' => $userId])]);

            $this->pdo->commit();

            $circleService = new CircleService();
            $circleUuidStmt = $this->pdo->prepare("SELECT uuid FROM circles WHERE id = ?");
            $circleUuidStmt->execute([$circleId]);
            $circleUuid = $circleUuidStmt->fetchColumn();

            return $circleService->getCircleDetails($circleUuid, $userId);
        } catch (Exception $e) {
            $this->pdo->rollBack();
            throw $e;
        }
    }
}
