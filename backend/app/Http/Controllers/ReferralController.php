<?php

namespace App\Http\Controllers;

use App\Config\Database;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use PDO;
use Exception;

class ReferralController {
    public function verify(Request $request) {
        $code = strtoupper(trim($request->input('code', '')));
        $user = AuthController::getAuthenticatedUser($request);
        $currentUserId = $user ? $user['id'] : null;

        if (empty($code)) {
            return Response::json(['error' => ['message' => 'يرجى إدخال كود الإحالة']], 422);
        }

        $pdo = Database::getConnection();
        $stmt = $pdo->prepare("SELECT id, name, referral_code FROM app_users WHERE referral_code = ?");
        $stmt->execute([$code]);
        $owner = $stmt->fetch();

        if (!$owner) {
            return Response::json(['error' => ['message' => 'كود الإحالة غير صحيح أو غير موجود']], 404);
        }

        if ($currentUserId && (int)$owner['id'] === (int)$currentUserId) {
            return Response::json(['error' => ['message' => 'لا يمكن استخدام كود الإحالة الخاص بك']], 422);
        }

        return Response::json([
            'status' => 'success',
            'data' => [
                'valid' => true,
                'code' => $owner['referral_code'],
                'referrer_name' => $owner['name']
            ]
        ]);
    }

    public function stats(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يلزم تسجيل الدخول.']], 401);
        }

        $pdo = Database::getConnection();
        $userId = $user['id'];

        $countStmt = $pdo->prepare("SELECT COUNT(*) as invited_count, COALESCE(SUM(reward_points), 0) as total_earned FROM user_referrals WHERE referrer_user_id = ?");
        $countStmt->execute([$userId]);
        $stats = $countStmt->fetch();

        return Response::json([
            'status' => 'success',
            'data' => [
                'referral_code' => $user['referral_code'] ?? '',
                'referral_count' => (int)($stats['invited_count'] ?? 0),
                'points_earned' => (int)($stats['total_earned'] ?? 0),
                'total_points' => (int)($user['points'] ?? 0),
            ]
        ]);
    }

    public function apply(Request $request) {
        $user = AuthController::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يلزم تسجيل الدخول.']], 401);
        }

        $code = strtoupper(trim($request->input('code', '')));
        if (empty($code)) {
            return Response::json(['error' => ['message' => 'يرجى إدخال كود الإحالة']], 422);
        }

        $userId = $user['id'];
        $pdo = Database::getConnection();

        if (!empty($user['referred_by_code'])) {
            return Response::json(['error' => ['message' => 'تم تسجيل كود إحالة لهذا الحساب مسبقاً']], 422);
        }

        if ($user['referral_code'] === $code) {
            return Response::json(['error' => ['message' => 'لا يمكنك استخدام كودك الشخصي']], 422);
        }

        $ownerStmt = $pdo->prepare("SELECT id, name FROM app_users WHERE referral_code = ?");
        $ownerStmt->execute([$code]);
        $owner = $ownerStmt->fetch();

        if (!$owner) {
            return Response::json(['error' => ['message' => 'كود الإحالة غير صحيح']], 404);
        }

        $pdo->beginTransaction();
        try {
            $up = $pdo->prepare("UPDATE app_users SET referred_by_code = ? WHERE id = ?");
            $up->execute([$code, $userId]);

            $ins = $pdo->prepare("INSERT INTO user_referrals (referrer_user_id, referred_user_id, referral_code, reward_points) VALUES (?, ?, ?, 100)");
            $ins->execute([$owner['id'], $userId, $code]);

            $add = $pdo->prepare("UPDATE app_users SET points = points + 100 WHERE id = ?");
            $add->execute([$owner['id']]);

            $pdo->commit();
            return Response::json([
                'status' => 'success',
                'message' => 'تم تفعيل كود الإحالة بنجاح وبدء الرحلة!',
                'data' => [
                    'applied_code' => $code,
                    'referrer_name' => $owner['name']
                ]
            ]);
        } catch (Exception $e) {
            $pdo->rollBack();
            return Response::json(['error' => ['message' => 'حدث خطأ: ' . $e->getMessage()]], 500);
        }
    }
}

