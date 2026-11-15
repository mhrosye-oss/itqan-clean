<?php

namespace App\Http\Controllers;

use App\Config\Database;
use App\Services\LevelCalculationService;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use PDO;
use Exception;

class AuthController {
    public function register(Request $request) {
        $pdo = Database::getConnection();
        $name = trim($request->input('name', ''));
        $email = trim($request->input('email', ''));
        $password = $request->input('password', '');
        $phone = $request->input('phone');
        $referralInput = strtoupper(trim($request->input('referral_code', '')));

        if (empty($name) || empty($email) || strlen($password) < 8) {
            return Response::json([
                'errors' => ['password' => 'الاسم والبريد مطلوبان، وكلمة المرور 8 أحرف على الأقل.']
            ], 422);
        }

        // فحص وجود البريد مسبقاً
        $check = $pdo->prepare("SELECT id FROM app_users WHERE email = ?");
        $check->execute([$email]);
        if ($check->fetch()) {
            return Response::json([
                'errors' => ['email' => 'البريد الإلكتروني مسجل بالفعل.']
            ], 422);
        }

        // فحص كود الإحالة إن وُجد
        $referrerId = null;
        if (!empty($referralInput)) {
            $refCheck = $pdo->prepare("SELECT id, name FROM app_users WHERE referral_code = ?");
            $refCheck->execute([$referralInput]);
            $referrer = $refCheck->fetch();
            if (!$referrer) {
                return Response::json([
                    'errors' => ['referral_code' => 'كود الإحالة غير صحيح أو غير موجود.']
                ], 422);
            }
            $referrerId = $referrer['id'];
        }

        $hashed = password_hash($password, PASSWORD_BCRYPT);
        $pdo->beginTransaction();
        try {
            $stmt = $pdo->prepare("INSERT INTO app_users (name, email, password, phone, referred_by_code) VALUES (?, ?, ?, ?, ?)");
            $stmt->execute([$name, $email, $hashed, $phone, !empty($referralInput) ? $referralInput : null]);
            $userId = $pdo->lastInsertId();

            // توليد كود إحالة فريد خاص به
            $myReferralCode = self::generateUniqueReferralCode($pdo, $userId);
            $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?")->execute([$myReferralCode, $userId]);

            // إنشاء توكن الجلسة
            $token = bin2hex(random_bytes(32));
            $pdo->prepare("INSERT INTO personal_access_tokens (user_id, token) VALUES (?, ?)")->execute([$userId, $token]);

            // تسجيل مكافأة الإحالة إذا دخل عبر كود
            if ($referrerId && $referrerId != $userId) {
                $pdo->prepare("INSERT INTO user_referrals (referrer_user_id, referred_user_id, referral_code, reward_points) VALUES (?, ?, ?, 100)")
                    ->execute([$referrerId, $userId, $referralInput]);
                $pdo->prepare("UPDATE app_users SET points = points + 100 WHERE id = ?")->execute([$referrerId]);
            }

            $pdo->commit();

            return Response::json([
                'status' => 'success',
                'data' => [
                    'token' => $token,
                    'user' => [
                        'id' => (int)$userId,
                        'name' => $name,
                        'email' => $email,
                        'referral_code' => $myReferralCode,
                    ]
                ]
            ], 201);
        } catch (Exception $e) {
            $pdo->rollBack();
            return Response::json(['errors' => ['server' => 'تعذر التسجيل: ' . $e->getMessage()]], 500);
        }
    }

    public function login(Request $request) {
        $pdo = Database::getConnection();
        $email = trim($request->input('email', ''));
        $password = $request->input('password', '');

        if (empty($email) || empty($password)) {
            return Response::json(['errors' => ['login' => 'يرجى إدخال البريد وكلمة المرور.']], 422);
        }

        $stmt = $pdo->prepare("SELECT * FROM app_users WHERE email = ?");
        $stmt->execute([$email]);
        $user = $stmt->fetch();

        if (!$user || !password_verify($password, $user['password'])) {
            return Response::json(['errors' => ['auth' => 'البريد أو كلمة المرور غير صحيحة.']], 401);
        }

        $userId = $user['id'];
        $token = bin2hex(random_bytes(32));
        $pdo->prepare("INSERT INTO personal_access_tokens (user_id, token) VALUES (?, ?)")->execute([$userId, $token]);

        // ضمان وجود كود إحالة للمستخدم القديم
        $myCode = $user['referral_code'];
        if (empty($myCode)) {
            $myCode = self::generateUniqueReferralCode($pdo, $userId);
            $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?")->execute([$myCode, $userId]);
        }

        return Response::json([
            'status' => 'success',
            'data' => [
                'token' => $token,
                'user' => [
                    'id' => (int)$user['id'],
                    'name' => $user['name'],
                    'email' => $user['email'],
                    'referral_code' => $myCode,
                ]
            ]
        ]);
    }

    public function google(Request $request) {
        $pdo = Database::getConnection();
        $email = trim($request->input('email', ''));
        $name = trim($request->input('name', 'مسافر إتقان'));
        $googleId = trim($request->input('google_id', ''));

        if (empty($email) || empty($googleId)) {
            return Response::json(['errors' => ['google' => 'بيانات Google غير مكتملة.']], 422);
        }

        $stmt = $pdo->prepare("SELECT * FROM app_users WHERE email = ? OR google_id = ?");
        $stmt->execute([$email, $googleId]);
        $user = $stmt->fetch();

        $isNewUser = false;
        if (!$user) {
            $isNewUser = true;
            $dummyPass = password_hash(bin2hex(random_bytes(16)), PASSWORD_BCRYPT);
            $ins = $pdo->prepare("INSERT INTO app_users (name, email, password, google_id) VALUES (?, ?, ?, ?)");
            $ins->execute([$name, $email, $dummyPass, $googleId]);
            $userId = $pdo->lastInsertId();

            $myCode = self::generateUniqueReferralCode($pdo, $userId);
            $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?")->execute([$myCode, $userId]);

            $stmt = $pdo->prepare("SELECT * FROM app_users WHERE id = ?");
            $stmt->execute([$userId]);
            $user = $stmt->fetch();
        } else {
            $userId = $user['id'];
            if (empty($user['google_id'])) {
                $pdo->prepare("UPDATE app_users SET google_id = ? WHERE id = ?")->execute([$googleId, $userId]);
            }
        }

        $token = bin2hex(random_bytes(32));
        $pdo->prepare("INSERT INTO personal_access_tokens (user_id, token) VALUES (?, ?)")->execute([$userId, $token]);

        return Response::json([
            'status' => 'success',
            'data' => [
                'token' => $token,
                'is_new_user' => $isNewUser,
                'needs_referral_prompt' => ($isNewUser && empty($user['referred_by_code'])),
                'user' => [
                    'id' => (int)$user['id'],
                    'name' => $user['name'],
                    'email' => $user['email'],
                    'referral_code' => $user['referral_code'] ?? '',
                ]
            ]
        ]);
    }

    public function me(Request $request) {
        $user = self::getAuthenticatedUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'انتهت الجلسة.']], 401);
        }

        return Response::json([
            'data' => [
                'user' => [
                    'id' => (int)$user['id'],
                    'name' => $user['name'],
                    'email' => $user['email'],
                    'referral_code' => $user['referral_code'] ?? '',
                    'points' => (int)($user['points'] ?? 0),
                    'coins' => (int)($user['coins'] ?? 0),
                ]
            ]
        ]);
    }

    public function logout(Request $request) {
        $token = $request->bearerToken();
        if ($token) {
            $pdo = Database::getConnection();
            $pdo->prepare("DELETE FROM personal_access_tokens WHERE token = ?")->execute([$token]);
        }
        return Response::json(['status' => 'success', 'message' => 'تم تسجيل الخروج بنجاح.']);
    }

    public static function getAuthenticatedUser(Request $request) {
        $token = $request->bearerToken();
        if (!$token) return null;

        $pdo = Database::getConnection();
        $stmt = $pdo->prepare("SELECT u.* FROM app_users u JOIN personal_access_tokens t ON u.id = t.user_id WHERE t.token = ?");
        $stmt->execute([$token]);
        return $stmt->fetch() ?: null;
    }

    protected static function generateUniqueReferralCode(PDO $pdo, $userId) {
        $chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
        for ($i = 0; $i < 10; $i++) {
            $rand = '';
            for ($j = 0; $j < 4; $j++) {
                $rand .= $chars[random_int(0, strlen($chars) - 1)];
            }
            $code = "ITQ-{$userId}{$rand}";
            $stmt = $pdo->prepare("SELECT id FROM app_users WHERE referral_code = ?");
            $stmt->execute([$code]);
            if (!$stmt->fetch()) return $code;
        }
        return 'ITQ-' . strtoupper(substr(md5(uniqid()), 0, 6));
    }
}

