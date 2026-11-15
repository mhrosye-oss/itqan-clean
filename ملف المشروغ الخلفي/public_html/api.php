<?php
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') { http_response_code(200); exit(); }

$host = '127.0.0.1';
$dbname = 'u581192920_Itqan1';
$username = 'u581192920_Itqan1';
$password = 'Alanesi@1';
$gemini_api_key = 'AQ.REDACTED_GOOGLE_API_KEY'; 

$headers = getallheaders();
if (($headers['Authorization'] ?? '') !== 'Bearer MySecretToken123!') {
    http_response_code(401);
    die(json_encode(['status' => 'error', 'message' => 'Unauthorized']));
}

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    http_response_code(500);
    die(json_encode(['status' => 'error', 'message' => 'DB Error: ' . $e->getMessage()]));
}

// دالة تهيئة مخطط قاعدة البيانات لنظام كود الإحالة ونقاط إتقان بأمان
function ensureReferralSchema($pdo, $dbname) {
    try {
        $check = $pdo->query("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = '$dbname' AND TABLE_NAME = 'app_users' AND COLUMN_NAME = 'referral_code'")->fetch();
        if (!$check) {
            $pdo->exec("ALTER TABLE app_users ADD COLUMN referral_code VARCHAR(20) NULL");
            $pdo->exec("ALTER TABLE app_users ADD UNIQUE (referral_code)");
        }
        $check2 = $pdo->query("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = '$dbname' AND TABLE_NAME = 'app_users' AND COLUMN_NAME = 'referred_by_code'")->fetch();
        if (!$check2) {
            $pdo->exec("ALTER TABLE app_users ADD COLUMN referred_by_code VARCHAR(20) NULL");
        }
        $check3 = $pdo->query("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = '$dbname' AND TABLE_NAME = 'app_users' AND COLUMN_NAME = 'points'")->fetch();
        if (!$check3) {
            $pdo->exec("ALTER TABLE app_users ADD COLUMN points INT DEFAULT 0");
        }
        $pdo->exec("CREATE TABLE IF NOT EXISTS user_referrals (
            id INT AUTO_INCREMENT PRIMARY KEY,
            referrer_user_id INT NOT NULL,
            referred_user_id INT NOT NULL,
            referral_code VARCHAR(20) NOT NULL,
            reward_points INT DEFAULT 100,
            status VARCHAR(20) DEFAULT 'completed',
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            UNIQUE KEY unique_referred_user (referred_user_id)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
    } catch (Exception $ignored) {}
}

ensureReferralSchema($pdo, $dbname);

// دالة توليد كود إحالة فريد خاص بمستخدم إتقان
function generateUniqueReferralCode($pdo, $userId = null) {
    $chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    $maxAttempts = 12;
    while ($maxAttempts-- > 0) {
        $rand = '';
        for ($i = 0; $i < 4; $i++) {
            $rand .= $chars[random_int(0, strlen($chars) - 1)];
        }
        $code = ($userId && $userId > 0) ? "ITQ-{$userId}{$rand}" : "ITQ-" . substr($chars, random_int(0, 20), 2) . $rand;
        $stmt = $pdo->prepare("SELECT id FROM app_users WHERE referral_code = ?");
        $stmt->execute([$code]);
        if (!$stmt->fetch()) {
            return $code;
        }
    }
    return 'ITQ-' . strtoupper(substr(md5(uniqid()), 0, 6));
}

$input = json_decode(file_get_contents('php://input'), true);
$action = $input['action'] ?? '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // 1. إنشاء ختمة جماعية
    if ($action === 'create_khatmah') {
        $name = $input['name'];
        $creator = $input['creator'];
        $members = $input['members']; 
        $groupCode = strtoupper(substr(md5(uniqid()), 0, 6)); 
        
        $stmt = $pdo->prepare("INSERT INTO khatmahs (name, access_code, creator_name) VALUES (?, ?, ?)");
        $stmt->execute([$name, $groupCode, $creator]);
        $khatmah_id = $pdo->lastInsertId();
        
        $totalPages = 604;
        $pagesPerPerson = ceil($totalPages / count($members));
        $stmtMember = $pdo->prepare("INSERT INTO khatmah_members (khatmah_id, member_name, start_page, end_page, member_code) VALUES (?, ?, ?, ?, ?)");
        $returnedMembers = [];
        
        foreach ($members as $index => $memberName) {
            $start = $index * $pagesPerPerson + 1;
            $end = ($index + 1) * $pagesPerPerson;
            if ($end > $totalPages) $end = $totalPages;
            $personalCode = 'M-' . strtoupper(substr(md5(uniqid($memberName, true)), 0, 5));
            $stmtMember->execute([$khatmah_id, $memberName, $start, $end, $personalCode]);
            $returnedMembers[] = ['name' => $memberName, 'start_page' => $start, 'end_page' => $end, 'code' => $personalCode];
        }
        echo json_encode(['status' => 'success', 'group_code' => $groupCode, 'members' => $returnedMembers]);
    }
    
    // 2. الانضمام لختمة بكود شخصي
    elseif ($action === 'join_by_personal_code') {
        $memberCode = $input['member_code'];
        $stmt = $pdo->prepare("SELECT k.id, k.name, m.member_name, m.start_page, m.end_page FROM khatmah_members m JOIN khatmahs k ON m.khatmah_id = k.id WHERE m.member_code = ?");
        $stmt->execute([$memberCode]);
        $memberData = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!$memberData) die(json_encode(['status' => 'error', 'message' => 'الكود الشخصي غير صحيح']));
        echo json_encode(['status' => 'success', 'data' => $memberData]);
    }

    // 3. إنشاء تحدي حفظ
    elseif ($action === 'create_hifz') {
        $name = $input['name'];
        $creator = $input['creator'];
        $members = $input['members']; 
        $surahs = $input['surahs']; // قائمة السور المطلوب حفظها
        
        $stmt = $pdo->prepare("INSERT INTO hifz_challenges (name, creator_name) VALUES (?, ?)");
        $stmt->execute([$name, $creator]);
        $challenge_id = $pdo->lastInsertId();
        
        $stmtMember = $pdo->prepare("INSERT INTO hifz_members (challenge_id, member_name, member_code, assigned_surah) VALUES (?, ?, ?, ?)");
        $returnedMembers = [];
        
        $surahsPerPerson = ceil(count($surahs) / count($members));
        
        foreach ($members as $index => $memberName) {
            $assigned = implode(', ', array_slice($surahs, $index * $surahsPerPerson, $surahsPerPerson));
            $personalCode = 'H-' . strtoupper(substr(md5(uniqid($memberName, true)), 0, 5));
            $stmtMember->execute([$challenge_id, $memberName, $personalCode, $assigned]);
            $returnedMembers[] = ['name' => $memberName, 'assigned_surah' => $assigned, 'code' => $personalCode];
        }
        echo json_encode(['status' => 'success', 'members' => $returnedMembers]);
    }

    // 4. الانضمام لتحدي حفظ بكود شخصي
    elseif ($action === 'join_hifz_by_code') {
        $memberCode = $input['member_code'];
        $stmt = $pdo->prepare("SELECT c.id, c.name, m.member_name, m.assigned_surah FROM hifz_members m JOIN hifz_challenges c ON m.challenge_id = c.id WHERE m.member_code = ?");
        $stmt->execute([$memberCode]);
        $memberData = $stmt->fetch(PDO::FETCH_ASSOC);
        if (!$memberData) die(json_encode(['status' => 'error', 'message' => 'كود الحفظ غير صحيح']));
        echo json_encode(['status' => 'success', 'data' => $memberData]);
    }

    // 5. ميزة الذكاء الاصطناعي
    elseif ($action === 'ask_ai') {
        $prompt = $input['prompt'] ?? '';
        if (empty($prompt)) die(json_encode(['status' => 'error', 'message' => 'السؤال فارغ']));
        $systemInstruction = "أنت مساعد إسلامي ذكي داخل تطبيق إتقان. أجب عن أسئلة العبادات والتفسير باختصار ووضوح. استند إلى القرآن والسنة. إذا سئلت عن فتوى معقدة، انصح المستخدم بمراجعة أهل العلم. لا تؤلف فتاوى من عندك.";
        $data = ["contents" => [["parts" => [["text" => $systemInstruction . "\n\nسؤال المستخدم: " . $prompt]]]]];
        $ch = curl_init("https://generativelanguage.googleapis.com/v1beta/models/gemini-3.8-flash:generateContent?key=" . $gemini_api_key);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($data));
        curl_setopt($ch, CURLOPT_HTTPHEADER, ['Content-Type: application/json']);
        $response = curl_exec($ch);
        curl_close($ch);
        $result = json_decode($response, true);
        if (isset($result['error'])) die(json_encode(['status' => 'error', 'message' => 'API Error: ' . $result['error']['message']]));
        $aiText = $result['candidates'][0]['content']['parts'][0]['text'] ?? 'عذراً، لم أتمكن من الإجابة حالياً.';
        echo json_encode(['status' => 'success', 'answer' => $aiText]);
    }

    // 6. جلب إحصائيات الصدقة الجارية
    elseif ($action === 'get_waqf_stats') {
        $stmt = $pdo->prepare("SELECT * FROM waqf_stats WHERE user_id = 'user_1'");
        $stmt->execute();
        $stats = $stmt->fetch(PDO::FETCH_ASSOC);
        echo json_encode(['status' => 'success', 'data' => $stats]);
    }
    // 7. تحديث الإحصائيات
    elseif ($action === 'add_waqf_activity') {
        $type = $input['type'] ?? '';
        $field = '';
        if ($type == 'ayah') $field = 'ayahs_read';
        if ($type == 'tasbih') $field = 'tasbih_count';
        if ($type == 'khatmah') $field = 'khatmahs_completed';

        if ($field) {
            $pdo->exec("UPDATE waqf_stats SET $field = $field + 1 WHERE user_id = 'user_1'");
        }
        echo json_encode(['status' => 'success']);
    }

    // 8. تسجيل مستخدم جديد مع دعم كود الإحالة
    elseif ($action === 'register') {
        $name = trim($input['name'] ?? '');
        $email = trim($input['email'] ?? '');
        $password = $input['password'] ?? '';
        $phone = $input['phone'] ?? null;
        $inputReferralCode = strtoupper(trim($input['referral_code'] ?? ''));

        if (empty($name) || empty($email) || empty($password)) {
            die(json_encode(['status' => 'error', 'message' => 'الاسم والبريد وكلمة المرور مطلوبة']));
        }

        // التحقق من عدم وجود الإيميل
        $stmt = $pdo->prepare("SELECT id FROM app_users WHERE email = ?");
        $stmt->execute([$email]);
        if ($stmt->fetch()) {
            die(json_encode(['status' => 'error', 'message' => 'هذا البريد مسجل بالفعل']));
        }

        // التحقق من كود الإحالة المدخل إن وُجد ومنع الإحالة الذاتية
        $referrerId = null;
        if (!empty($inputReferralCode)) {
            $stmtRef = $pdo->prepare("SELECT id, name FROM app_users WHERE referral_code = ?");
            $stmtRef->execute([$inputReferralCode]);
            $referrer = $stmtRef->fetch(PDO::FETCH_ASSOC);
            if (!$referrer) {
                die(json_encode(['status' => 'error', 'message' => 'كود الإحالة المدخل غير صحيح']));
            }
            $referrerId = $referrer['id'];
        }

        // تشفير كلمة المرور
        $hashed_password = password_hash($password, PASSWORD_BCRYPT);

        $pdo->beginTransaction();
        try {
            $stmt = $pdo->prepare("INSERT INTO app_users (name, email, password, phone, referred_by_code) VALUES (?, ?, ?, ?, ?)");
            $stmt->execute([$name, $email, $hashed_password, $phone, !empty($inputReferralCode) ? $inputReferralCode : null]);
            $newUserId = $pdo->lastInsertId();

            // توليد كود إحالة خاص بهذا المستخدم الجديد
            $myReferralCode = generateUniqueReferralCode($pdo, $newUserId);
            $stmtUpdateCode = $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?");
            $stmtUpdateCode->execute([$myReferralCode, $newUserId]);

            // إذا انضم عبر كود إحالة صحيح
            if ($referrerId && $referrerId != $newUserId) {
                $rewardPoints = 100;
                $stmtReferral = $pdo->prepare("INSERT INTO user_referrals (referrer_user_id, referred_user_id, referral_code, reward_points) VALUES (?, ?, ?, ?)");
                $stmtReferral->execute([$referrerId, $newUserId, $inputReferralCode, $rewardPoints]);

                $stmtPoints = $pdo->prepare("UPDATE app_users SET points = points + ? WHERE id = ?");
                $stmtPoints->execute([$rewardPoints, $referrerId]);
            }

            $pdo->commit();

            echo json_encode([
                'status' => 'success',
                'message' => 'تم التسجيل بنجاح',
                'user' => [
                    'id' => $newUserId,
                    'name' => $name,
                    'email' => $email,
                    'referral_code' => $myReferralCode
                ]
            ]);
        } catch (Exception $e) {
            $pdo->rollBack();
            die(json_encode(['status' => 'error', 'message' => 'حدث خطأ أثناء التسجيل: ' . $e->getMessage()]));
        }
    }

    // 9. تسجيل الدخول
    elseif ($action === 'login') {
        $email = trim($input['email'] ?? '');
        $password = $input['password'] ?? '';

        if (empty($email) || empty($password)) {
            die(json_encode(['status' => 'error', 'message' => 'يرجى إدخال البريد وكلمة المرور']));
        }

        $stmt = $pdo->prepare("SELECT * FROM app_users WHERE email = ?");
        $stmt->execute([$email]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($user && password_verify($password, $user['password'])) {
            $myCode = $user['referral_code'] ?? null;
            if (empty($myCode)) {
                $myCode = generateUniqueReferralCode($pdo, $user['id']);
                $stmtSet = $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?");
                $stmtSet->execute([$myCode, $user['id']]);
            }

            echo json_encode([
                'status' => 'success',
                'message' => 'تم الدخول بنجاح',
                'user' => [
                    'id' => $user['id'],
                    'name' => $user['name'],
                    'email' => $user['email'],
                    'referral_code' => $myCode,
                    'points' => (int)($user['points'] ?? 0)
                ]
            ]);
        } else {
            echo json_encode(['status' => 'error', 'message' => 'البريد أو كلمة المرور غير صحيحة']);
        }
    }

    // 10. التحقق من كود الإحالة
    elseif ($action === 'verify_referral_code') {
        $code = strtoupper(trim($input['code'] ?? ''));
        $currentUserId = $input['user_id'] ?? null;

        if (empty($code)) {
            die(json_encode(['status' => 'error', 'message' => 'يرجى إدخال الكود']));
        }

        $stmt = $pdo->prepare("SELECT id, name FROM app_users WHERE referral_code = ?");
        $stmt->execute([$code]);
        $owner = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$owner) {
            die(json_encode(['status' => 'error', 'message' => 'كود الإحالة غير صحيح أو غير موجود']));
        }

        if ($currentUserId && $owner['id'] == $currentUserId) {
            die(json_encode(['status' => 'error', 'message' => 'لا يمكنك استخدام كود الإحالة الخاص بك']));
        }

        echo json_encode([
            'status' => 'success',
            'valid' => true,
            'owner_name' => $owner['name']
        ]);
    }

    // 11. إحصائيات الإحالة للمستخدم
    elseif ($action === 'get_referral_stats') {
        $userId = $input['user_id'] ?? null;
        if (!$userId) die(json_encode(['status' => 'error', 'message' => 'معرف المستخدم مطلوب']));

        $stmtUser = $pdo->prepare("SELECT referral_code, points FROM app_users WHERE id = ?");
        $stmtUser->execute([$userId]);
        $u = $stmtUser->fetch(PDO::FETCH_ASSOC);

        $stmtCount = $pdo->prepare("SELECT COUNT(*) as ref_count, COALESCE(SUM(reward_points), 0) as total_earned FROM user_referrals WHERE referrer_user_id = ?");
        $stmtCount->execute([$userId]);
        $stats = $stmtCount->fetch(PDO::FETCH_ASSOC);

        echo json_encode([
            'status' => 'success',
            'referral_code' => $u['referral_code'] ?? '',
            'referral_count' => (int)($stats['ref_count'] ?? 0),
            'points_earned' => (int)($stats['total_earned'] ?? 0),
            'total_points' => (int)($u['points'] ?? 0)
        ]);
    }

    // 12. تطبيق كود إحالة بعد تسجيل الدخول (مثل Google Login)
    elseif ($action === 'apply_referral_after_login') {
        $userId = $input['user_id'] ?? null;
        $code = strtoupper(trim($input['code'] ?? ''));

        if (!$userId || empty($code)) {
            die(json_encode(['status' => 'error', 'message' => 'البيانات غير مكتملة']));
        }

        $stmtUser = $pdo->prepare("SELECT id, referral_code, referred_by_code FROM app_users WHERE id = ?");
        $stmtUser->execute([$userId]);
        $user = $stmtUser->fetch(PDO::FETCH_ASSOC);

        if (!$user) die(json_encode(['status' => 'error', 'message' => 'المستخدم غير موجود']));

        if (!empty($user['referred_by_code'])) {
            die(json_encode(['status' => 'error', 'message' => 'تم تطبيق كود إحالة لهذا الحساب مسبقاً']));
        }

        if ($user['referral_code'] === $code) {
            die(json_encode(['status' => 'error', 'message' => 'لا يمكنك استخدام كودك الشخصي']));
        }

        $stmtOwner = $pdo->prepare("SELECT id FROM app_users WHERE referral_code = ?");
        $stmtOwner->execute([$code]);
        $owner = $stmtOwner->fetch(PDO::FETCH_ASSOC);

        if (!$owner) die(json_encode(['status' => 'error', 'message' => 'كود الإحالة غير صحيح']));

        $pdo->beginTransaction();
        try {
            $stmtUp = $pdo->prepare("UPDATE app_users SET referred_by_code = ? WHERE id = ?");
            $stmtUp->execute([$code, $userId]);

            $rewardPoints = 100;
            $stmtIns = $pdo->prepare("INSERT INTO user_referrals (referrer_user_id, referred_user_id, referral_code, reward_points) VALUES (?, ?, ?, ?)");
            $stmtIns->execute([$owner['id'], $userId, $code, $rewardPoints]);

            $stmtAdd = $pdo->prepare("UPDATE app_users SET points = points + ? WHERE id = ?");
            $stmtAdd->execute([$rewardPoints, $owner['id']]);

            $pdo->commit();
            echo json_encode(['status' => 'success', 'message' => 'تم تفعيل كود الإحالة بنجاح وبدء الرحلة']);
        } catch (Exception $e) {
            $pdo->rollBack();
            die(json_encode(['status' => 'error', 'message' => 'حدث خطأ: ' . $e->getMessage()]));
        }
    }

    // 13. جلب المساهمين
    elseif ($action === 'get_contributors') {
        $stmt = $pdo->query("
            SELECT c.name, c.country, c.amount, c.currency, c.message, c.is_anonymous, c.show_amount, 
                   t.name as tier_name, t.color_hex, t.icon_name 
            FROM contributors c 
            JOIN contributor_tiers t ON c.tier_id = t.id 
            WHERE c.status = 'approved' 
            ORDER BY t.min_amount DESC, c.created_at DESC
        ");
        $contributors = $stmt->fetchAll(PDO::FETCH_ASSOC);
        foreach ($contributors as &$c) {
            if ($c['is_anonymous']) $c['name'] = 'فاعل خير';
        }
        echo json_encode(['status' => 'success', 'data' => $contributors]);
    }

    // 14. تسجيل مساهم
    elseif ($action === 'register_contributor') {
        $name = $input['name'] ?? 'فاعل خير';
        $country = $input['country'] ?? '';
        $amount = $input['amount'] ?? 0;
        $message = $input['message'] ?? '';
        $show_amount = $input['show_amount'] ? 1 : 0;
        $is_anonymous = $input['is_anonymous'] ? 1 : 0;

        $stmt = $pdo->prepare("SELECT id FROM contributor_tiers WHERE min_amount <= ? ORDER BY min_amount DESC LIMIT 1");
        $stmt->execute([$amount]);
        $tier = $stmt->fetch(PDO::FETCH_ASSOC);
        $tier_id = $tier ? $tier['id'] : 4;

        $stmt = $pdo->prepare("INSERT INTO contributors (name, country, amount, message, show_amount, is_anonymous, tier_id) VALUES (?, ?, ?, ?, ?, ?, ?)");
        if ($stmt->execute([$name, $country, $amount, $message, $show_amount, $is_anonymous, $tier_id])) {
            echo json_encode(['status' => 'success', 'message' => 'تم استلام طلبك، شكراً لك!']);
        } else {
            echo json_encode(['status' => 'error', 'message' => 'حدث خطأ']);
        }
    }
}
?>