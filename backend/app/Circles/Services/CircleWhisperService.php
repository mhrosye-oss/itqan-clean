<?php

namespace App\Circles\Services;

use App\Config\Database;
use PDO;
use Exception;

class CircleWhisperService {
    protected PDO $pdo;
    protected CirclePermissionService $permissions;

    public function __construct() {
        $this->pdo = Database::getConnection();
        $this->permissions = new CirclePermissionService();
    }

    /**
     * جلب قوالب الهمسات المعتمدة
     */
    public function getTemplates(int|string $circleIdentifier): array {
        $stmt = $this->pdo->prepare("SELECT id, key, content FROM circle_whisper_templates WHERE is_active = 1");
        $stmt->execute();
        return $stmt->fetchAll();
    }

    /**
     * جلب الهمسات النشطة للدائرة أو الموجهة للعضو
     * مع التزام صارم بعدم وجود مؤشرات قراءة (is_read / read_at)
     */
    public function getActiveWhispers(string $circleUuid, int $userId): array {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        $member = $this->permissions->getMember($circleId, $userId);
        if (!$member) throw new Exception('ليس لديك صلاحية الوصول');
        $memberId = (int)$member['id'];

        $stmt = $this->pdo->prepare("
            SELECT 
                w.uuid, w.status, w.created_at,
                wt.key as template_key, wt.content,
                (SELECT COUNT(*) FROM circle_whisper_responses wr WHERE wr.whisper_id = w.id AND wr.member_id = ?) as has_responded
            FROM circle_whispers w
            JOIN circle_whisper_templates wt ON w.template_id = wt.id
            WHERE w.circle_id = ? AND w.status = 'active'
              AND (w.recipient_member_id IS NULL OR w.recipient_member_id = ?)
            ORDER BY w.created_at DESC LIMIT 10
        ");
        $stmt->execute([$memberId, $circleId, $memberId]);
        $rows = $stmt->fetchAll();

        $whispers = [];
        foreach ($rows as $r) {
            $whispers[] = [
                'uuid' => $r['uuid'],
                'template_key' => $r['template_key'],
                'content' => $r['content'],
                'has_responded' => (int)$r['has_responded'] > 0,
                'created_at' => $r['created_at'],
                'allowed_responses' => [
                    ['key' => 'completed', 'label' => 'أتممت بحمد الله'],
                    ['key' => 'will_do', 'label' => 'سأفعل بإذن الله'],
                    ['key' => 'need_help', 'label' => 'أحتاج عوناً']
                ]
            ];
        }

        return $whispers;
    }

    /**
     * إرسال همسة روحية هادئة بالاعتماد على قالب معتمد حصراً
     */
    public function sendWhisper(string $circleUuid, int $userId, int $templateId, ?string $recipientMemberUuid = null): array {
        $circleId = $this->permissions->resolveCircleId($circleUuid);
        if (!$circleId) throw new Exception('الدائرة غير موجودة');

        if (!$this->permissions->can($circleId, $userId, 'whispers.send')) {
            throw new Exception('ليس لديك صلاحية إرسال همسات في هذه الدائرة');
        }

        $member = $this->permissions->getMember($circleId, $userId);
        if (!$member) throw new Exception('عضويتك غير صالحة');
        $senderMemberId = (int)$member['id'];

        // التحقق من صحة القالب
        $tmplStmt = $this->pdo->prepare("SELECT id, content FROM circle_whisper_templates WHERE id = ? AND is_active = 1");
        $tmplStmt->execute([$templateId]);
        $template = $tmplStmt->fetch();
        if (!$template) {
            throw new Exception('قالب الهمسة غير صالح');
        }

        $recipientMemberId = null;
        if ($recipientMemberUuid) {
            $recStmt = $this->pdo->prepare("SELECT id FROM circle_members WHERE uuid = ? AND circle_id = ? LIMIT 1");
            $recStmt->execute([$recipientMemberUuid, $circleId]);
            $recipientMemberId = $recStmt->fetchColumn() ?: null;
        }

        $whisperUuid = CircleService::generateUuid();

        $stmt = $this->pdo->prepare("
            INSERT INTO circle_whispers (
                uuid, circle_id, sender_member_id, recipient_member_id, template_id, status
            ) VALUES (?, ?, ?, ?, ?, 'active')
        ");
        $stmt->execute([
            $whisperUuid,
            $circleId,
            $senderMemberId,
            $recipientMemberId,
            $templateId
        ]);

        return [
            'uuid' => $whisperUuid,
            'content' => $template['content'],
            'status' => 'active'
        ];
    }

    /**
     * تسجيل رد محدد مسبقاً على الهمسة دون تسجيل أوقات قراءة
     */
    public function respondWhisper(string $whisperUuid, int $userId, string $responseKey): array {
        $allowed = ['completed', 'will_do', 'need_help'];
        if (!in_array($responseKey, $allowed)) {
            throw new Exception('خيار الرد غير معتمد');
        }

        $whispStmt = $this->pdo->prepare("SELECT id, circle_id FROM circle_whispers WHERE uuid = ? AND status = 'active' LIMIT 1");
        $whispStmt->execute([$whisperUuid]);
        $whisper = $whispStmt->fetch();
        if (!$whisper) throw new Exception('الهمسة غير موجودة');

        $circleId = (int)$whisper['circle_id'];
        $member = $this->permissions->getMember($circleId, $userId);
        if (!$member) throw new Exception('ليس لديك إذن');
        $memberId = (int)$member['id'];

        // تسجيل الرد
        $stmt = $this->pdo->prepare("
            INSERT INTO circle_whisper_responses (whisper_id, member_id, response_key)
            VALUES (?, ?, ?)
        ");
        $stmt->execute([(int)$whisper['id'], $memberId, $responseKey]);

        return [
            'whisper_uuid' => $whisperUuid,
            'response_key' => $responseKey,
            'status' => 'success'
        ];
    }
}
