<?php

namespace App\Circles\Controllers;

use App\Config\Database;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use PDO;

class CircleAdminController {
    protected PDO $pdo;

    public function __construct() {
        $this->pdo = Database::getConnection();
    }

    /**
     * نظرة عامة على صحة المنظومة والدوائر
     * (خالية تماماً من مراقبة عبادات الأفراد أو الصلوات أو الهمسات)
     */
    public function overview(Request $request) {
        $totalCircles = (int)$this->pdo->query("SELECT COUNT(*) FROM circles WHERE deleted_at IS NULL")->fetchColumn();
        $activeCircles = (int)$this->pdo->query("SELECT COUNT(*) FROM circles WHERE status = 'active' AND deleted_at IS NULL")->fetchColumn();
        $suspendedCircles = (int)$this->pdo->query("SELECT COUNT(*) FROM circles WHERE status = 'suspended' AND deleted_at IS NULL")->fetchColumn();
        $totalMemberships = (int)$this->pdo->query("SELECT COUNT(*) FROM circle_members WHERE status = 'active'")->fetchColumn();

        // التوزيع حسب نوع الدائرة
        $typeStats = $this->pdo->query("
            SELECT t.name as type_name, t.key as type_key, COUNT(c.id) as circle_count
            FROM circle_types t
            LEFT JOIN circles c ON t.id = c.type_id AND c.deleted_at IS NULL
            GROUP BY t.id, t.name, t.key
        ")->fetchAll();

        // إجمالي الأنشطة التشاركية
        $totalActivities = (int)$this->pdo->query("SELECT COUNT(*) FROM circle_activities")->fetchColumn();

        return Response::json([
            'status' => 'success',
            'data' => [
                'total_circles' => $totalCircles,
                'active_circles' => $activeCircles,
                'suspended_circles' => $suspendedCircles,
                'total_memberships' => $totalMemberships,
                'total_activities' => $totalActivities,
                'type_distribution' => $typeStats
            ]
        ]);
    }

    /**
     * قائمة الدوائر للأغراض الإدارية
     */
    public function circles(Request $request) {
        $stmt = $this->pdo->query("
            SELECT 
                c.uuid, c.name, c.status, c.privacy_mode, c.created_at,
                t.name as type_name, t.key as type_key,
                u.name as owner_name, u.email as owner_email,
                (SELECT COUNT(*) FROM circle_members cm WHERE cm.circle_id = c.id AND cm.status = 'active') as members_count
            FROM circles c
            JOIN circle_types t ON c.type_id = t.id
            JOIN app_users u ON c.owner_id = u.id
            WHERE c.deleted_at IS NULL
            ORDER BY c.created_at DESC LIMIT 50
        ");
        $circles = $stmt->fetchAll();

        return Response::json([
            'status' => 'success',
            'data' => $circles
        ]);
    }

    /**
     * تعليق أو إعادة تفعيل دائرة
     */
    public function toggleStatus(Request $request, string $uuid) {
        $status = $request->input('status', 'active');
        if (!in_array($status, ['active', 'suspended'])) {
            return Response::json(['error' => 'حالة غير صالحة'], 422);
        }

        $stmt = $this->pdo->prepare("UPDATE circles SET status = ? WHERE uuid = ?");
        $stmt->execute([$status, $uuid]);

        return Response::json([
            'status' => 'success',
            'message' => "تم تعديل حالة الدائرة إلى $status"
        ]);
    }

    /**
     * سجل الأحداث الإدارية والأمنية
     */
    public function auditLogs(Request $request) {
        $stmt = $this->pdo->query("
            SELECT 
                l.id, l.action, l.metadata_json, l.created_at,
                c.name as circle_name, c.uuid as circle_uuid
            FROM circle_audit_logs l
            JOIN circles c ON l.circle_id = c.id
            ORDER BY l.created_at DESC LIMIT 50
        ");
        $logs = $stmt->fetchAll();

        return Response::json([
            'status' => 'success',
            'data' => $logs
        ]);
    }
}
