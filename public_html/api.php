<?php
/**
 * Itqan Unified API Gateway (بوابة واجهات إتقان الموحدة)
 * المنظومة الموحدة لدوائر إتقان، المصادقة، والأنشطة الإيمانية
 * Production-ready for cPanel / Apache / Hostinger
 */

// إعدادات الترويسات و CORS لدعم كافة الطرق والمصادقة
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With, X-Idempotency-Key");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

// إعدادات الاتصال بقاعدة البيانات
$host = '127.0.0.1';
$dbname = 'u581192920_Itqan1';
$username = 'u581192920_Itqan1';
$password = 'Alanesi@1';
$gemini_api_key = 'AQ.REDACTED_GOOGLE_API_KEY';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    // بيئة التطوير المحلية البديلة إن لم يتوفر اتصال MySQL
    $sqlitePath = __DIR__ . '/itqan_local.sqlite';
    try {
        $pdo = new PDO("sqlite:" . $sqlitePath);
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
        $pdo->exec("PRAGMA foreign_keys = ON;");
    } catch (PDOException $e2) {
        http_response_code(500);
        die(json_encode(['status' => 'error', 'message' => 'DB Connection Failed: ' . $e2->getMessage()]));
    }
}

// دالة مساعدة لتوليد UUID v4
function itqanGenerateUuid(): string {
    $data = random_bytes(16);
    $data[6] = chr((ord($data[6]) & 0x0f) | 0x40);
    $data[8] = chr((ord($data[8]) & 0x3f) | 0x80);
    return vsprintf('%s%s-%s-%s-%s-%s%s%s', str_split(bin2hex($data), 4));
}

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

// تهيئة جداول النظام وقاعدة البيانات
function ensureAllSchemas(PDO $pdo, string $dbname) {
    $driver = $pdo->getAttribute(PDO::ATTR_DRIVER_NAME);
    $autoInc = $driver === 'sqlite' ? 'INTEGER PRIMARY KEY AUTOINCREMENT' : 'INT AUTO_INCREMENT PRIMARY KEY';
    $timestampDefault = 'TIMESTAMP DEFAULT CURRENT_TIMESTAMP';

    try {
        // 1. جدول المستخدمين
        $pdo->exec("CREATE TABLE IF NOT EXISTS app_users (
            id $autoInc,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(150) NOT NULL UNIQUE,
            password VARCHAR(255) NOT NULL,
            phone VARCHAR(30) NULL,
            referral_code VARCHAR(30) NULL,
            referred_by_code VARCHAR(30) NULL,
            points INT DEFAULT 0,
            coins INT DEFAULT 0,
            google_id VARCHAR(100) NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        // ضمان وجود عمود google_id للمستخدمين القدامى في قواعد بيانات MySQL
        if ($driver === 'mysql') {
            try {
                $checkGoogle = $pdo->query("SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = '$dbname' AND TABLE_NAME = 'app_users' AND COLUMN_NAME = 'google_id'")->fetch();
                if (!$checkGoogle) {
                    $pdo->exec("ALTER TABLE app_users ADD COLUMN google_id VARCHAR(100) NULL");
                }
            } catch (Exception $e) {}
        }

        // 2. جدول توكنات الدخول
        $pdo->exec("CREATE TABLE IF NOT EXISTS personal_access_tokens (
            id $autoInc,
            user_id INT NOT NULL,
            token VARCHAR(100) NOT NULL UNIQUE,
            created_at $timestampDefault
        )");

        // 3. جدول الإحالات
        $pdo->exec("CREATE TABLE IF NOT EXISTS user_referrals (
            id $autoInc,
            referrer_user_id INT NOT NULL,
            referred_user_id INT NOT NULL,
            referral_code VARCHAR(30) NOT NULL,
            reward_points INT DEFAULT 100,
            status VARCHAR(20) DEFAULT 'completed',
            created_at $timestampDefault
        )");

        // 4. جداول الـ Gamification والسلاسل اليومية
        $pdo->exec("CREATE TABLE IF NOT EXISTS user_streaks (
            id $autoInc,
            user_id INT NOT NULL UNIQUE,
            current_streak INT DEFAULT 0,
            longest_streak INT DEFAULT 0,
            last_active_date DATE NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS activity_logs (
            id $autoInc,
            user_id INT NOT NULL,
            idempotency_key VARCHAR(100) NOT NULL UNIQUE,
            activity_type VARCHAR(50) NOT NULL,
            source_type VARCHAR(50) NULL,
            source_id VARCHAR(50) NULL,
            xp_earned INT DEFAULT 0,
            coins_earned INT DEFAULT 0,
            metadata_json TEXT NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS itqan_tasks (
            id $autoInc,
            title VARCHAR(150) NOT NULL,
            description TEXT NULL,
            reward_points INT DEFAULT 20,
            reward_coins INT DEFAULT 5,
            target_count INT DEFAULT 1,
            zone_number INT DEFAULT 1,
            activity_type VARCHAR(50) NOT NULL,
            icon_name VARCHAR(50) NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS user_task_progress (
            id $autoInc,
            user_id INT NOT NULL,
            task_id INT NOT NULL,
            progress_count INT DEFAULT 0,
            is_completed INT DEFAULT 0,
            period_key VARCHAR(20) NOT NULL,
            completed_at TIMESTAMP NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS achievements (
            id $autoInc,
            key VARCHAR(50) NOT NULL UNIQUE,
            title VARCHAR(100) NOT NULL,
            description TEXT NULL,
            icon_name VARCHAR(50) NULL,
            points_reward INT DEFAULT 50,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS user_achievements (
            id $autoInc,
            user_id INT NOT NULL,
            achievement_id INT NOT NULL,
            earned_at $timestampDefault
        )");

        // 5. جداول منظومة دوائر إتقان (24 جدولاً)
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_types (
            id $autoInc,
            key VARCHAR(50) NOT NULL UNIQUE,
            name VARCHAR(100) NOT NULL,
            description TEXT NULL,
            default_settings TEXT NULL,
            is_active INT DEFAULT 1,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circles (
            id $autoInc,
            uuid VARCHAR(36) NOT NULL UNIQUE,
            type_id INT NOT NULL,
            owner_id INT NOT NULL,
            name VARCHAR(100) NOT NULL,
            description TEXT NULL,
            status VARCHAR(20) DEFAULT 'active',
            privacy_mode VARCHAR(20) DEFAULT 'private',
            settings TEXT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault,
            deleted_at TIMESTAMP NULL
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_member_profiles (
            id $autoInc,
            uuid VARCHAR(36) NOT NULL UNIQUE,
            display_name VARCHAR(100) NOT NULL,
            age_group VARCHAR(30) DEFAULT 'child',
            profile_type VARCHAR(30) DEFAULT 'managed',
            created_by INT NOT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_members (
            id $autoInc,
            uuid VARCHAR(36) NOT NULL UNIQUE,
            circle_id INT NOT NULL,
            user_id INT NULL,
            member_profile_id INT NULL,
            status VARCHAR(20) DEFAULT 'active',
            joined_at $timestampDefault,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_roles (
            id $autoInc,
            circle_type_id INT NULL,
            key VARCHAR(50) NOT NULL,
            name VARCHAR(100) NOT NULL,
            description TEXT NULL,
            is_system INT DEFAULT 1,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_member_roles (
            id $autoInc,
            circle_member_id INT NOT NULL,
            role_id INT NOT NULL,
            assigned_by INT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_permissions (
            id $autoInc,
            key VARCHAR(80) NOT NULL UNIQUE,
            description TEXT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_role_permissions (
            id $autoInc,
            role_id INT NOT NULL,
            permission_id INT NOT NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_member_permission_overrides (
            id $autoInc,
            circle_member_id INT NOT NULL,
            permission_id INT NOT NULL,
            effect VARCHAR(10) DEFAULT 'grant',
            assigned_by INT NULL,
            reason VARCHAR(255) NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_relationship_types (
            id $autoInc,
            circle_type_id INT NULL,
            key VARCHAR(50) NOT NULL,
            name VARCHAR(100) NOT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_member_relationships (
            id $autoInc,
            circle_member_id INT NOT NULL,
            relationship_type_id INT NOT NULL,
            related_member_id INT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_invitations (
            id $autoInc,
            uuid VARCHAR(36) NOT NULL UNIQUE,
            circle_id INT NOT NULL,
            created_by INT NOT NULL,
            target_role_id INT NULL,
            relationship_type_id INT NULL,
            member_profile_id INT NULL,
            token_hash VARCHAR(64) NOT NULL,
            token_prefix VARCHAR(16) NOT NULL,
            status VARCHAR(20) DEFAULT 'pending',
            expires_at TIMESTAMP NOT NULL,
            redeemed_at TIMESTAMP NULL,
            redeemed_by_user_id INT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_device_sessions (
            id $autoInc,
            uuid VARCHAR(36) NOT NULL UNIQUE,
            member_id INT NOT NULL,
            public_key TEXT NULL,
            refresh_token_hash VARCHAR(64) NOT NULL,
            device_label VARCHAR(100) NULL,
            status VARCHAR(20) DEFAULT 'active',
            expires_at TIMESTAMP NOT NULL,
            last_rotated_at TIMESTAMP NULL,
            revoked_at TIMESTAMP NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_activity_types (
            id $autoInc,
            circle_type_id INT NULL,
            key VARCHAR(50) NOT NULL UNIQUE,
            name VARCHAR(100) NOT NULL,
            configuration_schema TEXT NULL,
            is_active INT DEFAULT 1,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_activity_templates (
            id $autoInc,
            activity_type_id INT NOT NULL,
            key VARCHAR(50) NOT NULL,
            name VARCHAR(100) NOT NULL,
            content_configuration TEXT NULL,
            is_active INT DEFAULT 1,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_activities (
            id $autoInc,
            uuid VARCHAR(36) NOT NULL UNIQUE,
            circle_id INT NOT NULL,
            activity_type_id INT NOT NULL,
            template_id INT NULL,
            creator_member_id INT NOT NULL,
            title VARCHAR(150) NOT NULL,
            configuration TEXT NULL,
            status VARCHAR(20) DEFAULT 'active',
            starts_at TIMESTAMP NULL,
            ends_at TIMESTAMP NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_activity_counters (
            id $autoInc,
            activity_id INT NOT NULL,
            counter_key VARCHAR(50) DEFAULT 'total',
            current_count BIGINT DEFAULT 0,
            target_count BIGINT DEFAULT 0,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_activity_requests (
            id $autoInc,
            activity_id INT NOT NULL,
            member_id INT NOT NULL,
            idempotency_key VARCHAR(100) NOT NULL UNIQUE,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_tasks (
            id $autoInc,
            uuid VARCHAR(36) NOT NULL UNIQUE,
            circle_id INT NOT NULL,
            activity_id INT NULL,
            created_by INT NOT NULL,
            task_type VARCHAR(50) DEFAULT 'general',
            title VARCHAR(150) NOT NULL,
            description TEXT NULL,
            visibility VARCHAR(20) DEFAULT 'circle',
            status VARCHAR(20) DEFAULT 'pending',
            due_at TIMESTAMP NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_whisper_templates (
            id $autoInc,
            circle_type_id INT NULL,
            key VARCHAR(50) NOT NULL UNIQUE,
            content VARCHAR(255) NOT NULL,
            is_active INT DEFAULT 1,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_whispers (
            id $autoInc,
            uuid VARCHAR(36) NOT NULL UNIQUE,
            circle_id INT NOT NULL,
            sender_member_id INT NOT NULL,
            recipient_member_id INT NULL,
            template_id INT NOT NULL,
            status VARCHAR(20) DEFAULT 'active',
            expires_at TIMESTAMP NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_whisper_responses (
            id $autoInc,
            whisper_id INT NOT NULL,
            member_id INT NOT NULL,
            response_key VARCHAR(50) NOT NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS family_guardianships (
            id $autoInc,
            circle_id INT NOT NULL,
            guardian_member_id INT NOT NULL,
            ward_member_id INT NOT NULL,
            scope VARCHAR(50) DEFAULT 'full',
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_audit_logs (
            id $autoInc,
            circle_id INT NOT NULL,
            actor_member_id INT NULL,
            action VARCHAR(80) NOT NULL,
            metadata_json TEXT NULL,
            created_at $timestampDefault
        )");

        // 6. جداول الميزات السابقة (الختمات، التحديات، الوقف، المساهمين)
        $pdo->exec("CREATE TABLE IF NOT EXISTS khatmahs (
            id $autoInc,
            name VARCHAR(100) NOT NULL,
            access_code VARCHAR(20) NOT NULL,
            creator_name VARCHAR(100) NOT NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS khatmah_members (
            id $autoInc,
            khatmah_id INT NOT NULL,
            member_name VARCHAR(100) NOT NULL,
            start_page INT NOT NULL,
            end_page INT NOT NULL,
            member_code VARCHAR(30) NOT NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS hifz_challenges (
            id $autoInc,
            name VARCHAR(100) NOT NULL,
            creator_name VARCHAR(100) NOT NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS hifz_members (
            id $autoInc,
            challenge_id INT NOT NULL,
            member_name VARCHAR(100) NOT NULL,
            member_code VARCHAR(30) NOT NULL,
            assigned_surah TEXT NOT NULL,
            created_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS waqf_stats (
            id $autoInc,
            user_id VARCHAR(50) NOT NULL UNIQUE,
            ayahs_read INT DEFAULT 0,
            tasbih_count INT DEFAULT 0,
            khatmahs_completed INT DEFAULT 0,
            updated_at $timestampDefault
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS contributor_tiers (
            id $autoInc,
            name VARCHAR(50) NOT NULL,
            min_amount INT NOT NULL,
            color_hex VARCHAR(20) NOT NULL,
            icon_name VARCHAR(30) NOT NULL
        )");

        $pdo->exec("CREATE TABLE IF NOT EXISTS contributors (
            id $autoInc,
            name VARCHAR(100) NOT NULL,
            country VARCHAR(100) NULL,
            amount DECIMAL(10,2) NOT NULL,
            currency VARCHAR(10) DEFAULT 'USD',
            message TEXT NULL,
            is_anonymous INT DEFAULT 0,
            show_amount INT DEFAULT 1,
            tier_id INT NOT NULL,
            status VARCHAR(20) DEFAULT 'approved',
            created_at $timestampDefault
        )");

        // بذر البيانات الأولية
        seedInitialDefaults($pdo);

    } catch (Exception $e) {
        // تجاهل أخطاء وجود الجداول
    }
}

function seedInitialDefaults(PDO $pdo) {
    // بذر أنواع الدوائر الخمس
    $tCount = $pdo->query("SELECT COUNT(*) FROM circle_types")->fetchColumn();
    if ($tCount == 0) {
        $types = [
            ['family', 'دائرة العائلة', 'مساحة روحية وأسرية تجمع أفراد الأسرة على الخير والمودة والسكينة'],
            ['classroom', 'فصل تعليمي', 'مساحة تعليمية تجمع المعلم وطلابه في بيئة محفزة وخاصة'],
            ['study_circle', 'حلقة علم', 'حلقات القرآن وتدارس العلم بإشراف الشيوخ والأئمة'],
            ['goodness', 'مجموعة خير', 'تنظيم المبادرات والأنشطة التطوعية وأعمال البر المشتركة'],
            ['companions', 'دائرة الرفقة', 'رفقة صالحة في الورد والمودة دون أعباء إدارية']
        ];
        $st = $pdo->prepare("INSERT INTO circle_types (key, name, description) VALUES (?, ?, ?)");
        foreach ($types as $t) $st->execute($t);
    }

    // بذر الصلاحيات
    $pCount = $pdo->query("SELECT COUNT(*) FROM circle_permissions")->fetchColumn();
    if ($pCount == 0) {
        $permissions = [
            ['circle.view', 'عرض تفاصيل الدائرة'],
            ['circle.settings.update', 'تعديل إعدادات الدائرة'],
            ['members.view', 'عرض قائمة أعضاء الدائرة'],
            ['members.invite', 'دعوة أعضاء جدد إلى الدائرة'],
            ['members.remove', 'استبعاد عضو من الدائرة'],
            ['members.roles.assign', 'تعيين وتعديل أدوار الأعضاء'],
            ['activities.view', 'عرض الأنشطة التشاركية في الدائرة'],
            ['activities.create', 'إطلاق نشاط جديد في الدائرة'],
            ['activities.manage', 'إدارة وإنهاء الأنشطة'],
            ['activities.participate', 'المشاركة في الأنشطة التشاركية'],
            ['tasks.view', 'عرض المهام الخاصة بالدائرة'],
            ['tasks.create', 'إنشاء وتكليف المهام'],
            ['tasks.manage', 'إدارة وتعديل المهام'],
            ['whispers.send', 'إرسال همسة روحية معتمدة'],
            ['whispers.receive', 'استقبال الهمسات الروحية'],
            ['devices.view', 'عرض جلسات الأجهزة المرتبطة'],
            ['devices.revoke', 'إلغاء جلسة جهاز مرتبط'],
            ['family.guardianship.manage', 'إدارة وصاية أفراد الأسرة الصغار'],
            ['family.garden.view', 'عرض بستان العائلة التشاركي'],
        ];
        $st = $pdo->prepare("INSERT INTO circle_permissions (key, description) VALUES (?, ?)");
        foreach ($permissions as $p) $st->execute($p);
    }

    // بذر الأدوار
    $rCount = $pdo->query("SELECT COUNT(*) FROM circle_roles")->fetchColumn();
    if ($rCount == 0) {
        $roles = [
            [null, 'leader', 'قائد الدائرة', 'مسؤول عن إدارة الدائرة وأعضائها وإعداداتها'],
            [null, 'co_leader', 'مساعد قائد', 'يساعد القائد في إدارة الأنشطة والدعوات بصلاحيات موسعة'],
            [null, 'coordinator', 'منسق', 'مسؤول عن تنظيم نشاط أو وحدة محددة داخل الدائرة'],
            [null, 'member', 'عضو', 'يشارك في أنشطة الدائرة ووردها الجماعي ومحتواها'],
            [null, 'young_member', 'عضو صغير (طفل)', 'تجربة واجهة هادئة وبسيطة محمية تحت وصاية ولي الأمر'],
        ];
        $st = $pdo->prepare("INSERT INTO circle_roles (circle_type_id, key, name, description) VALUES (?, ?, ?, ?)");
        foreach ($roles as $r) $st->execute($r);

        // ربط الصلاحيات بالأدوار
        $rolesMap = $pdo->query("SELECT key, id FROM circle_roles")->fetchAll(PDO::FETCH_KEY_PAIR);
        $permsMap = $pdo->query("SELECT key, id FROM circle_permissions")->fetchAll(PDO::FETCH_KEY_PAIR);

        $rolePerms = [
            'leader' => array_keys($permsMap),
            'co_leader' => ['circle.view', 'members.view', 'members.invite', 'activities.view', 'activities.create', 'activities.manage', 'activities.participate', 'tasks.view', 'tasks.create', 'tasks.manage', 'whispers.send', 'whispers.receive', 'family.garden.view'],
            'coordinator' => ['circle.view', 'members.view', 'activities.view', 'activities.create', 'activities.participate', 'tasks.view', 'tasks.create', 'whispers.send', 'whispers.receive', 'family.garden.view'],
            'member' => ['circle.view', 'members.view', 'activities.view', 'activities.participate', 'tasks.view', 'whispers.receive', 'family.garden.view'],
            'young_member' => ['circle.view', 'activities.view', 'activities.participate', 'whispers.receive', 'family.garden.view'],
        ];

        $insRp = $pdo->prepare("INSERT INTO circle_role_permissions (role_id, permission_id) VALUES (?, ?)");
        foreach ($rolePerms as $rk => $plist) {
            if (isset($rolesMap[$rk])) {
                $rid = $rolesMap[$rk];
                foreach ($plist as $pk) {
                    if (isset($permsMap[$pk])) $insRp->execute([$rid, $permsMap[$pk]]);
                }
            }
        }
    }

    // بذر أنواع العلاقات
    $relCount = $pdo->query("SELECT COUNT(*) FROM circle_relationship_types")->fetchColumn();
    if ($relCount == 0) {
        $typesMap = $pdo->query("SELECT key, id FROM circle_types")->fetchAll(PDO::FETCH_KEY_PAIR);
        $relationships = [
            ['family', 'father', 'أب'], ['family', 'mother', 'أم'], ['family', 'son', 'ابن'],
            ['family', 'daughter', 'ابنة'], ['family', 'brother', 'أخ'], ['family', 'sister', 'أخت'],
            ['family', 'grandfather', 'جد'], ['family', 'grandmother', 'جدة'], ['family', 'husband', 'زوج'],
            ['family', 'wife', 'زوجة'], ['family', 'relative', 'قريب'],
            ['classroom', 'teacher', 'معلم'], ['classroom', 'assistant_teacher', 'مساعد معلم'], ['classroom', 'student', 'طالب'],
            ['study_circle', 'imam', 'إمام'], ['study_circle', 'scholar', 'شيخ / عالم'], ['study_circle', 'circle_teacher', 'معلم حلقة'], ['study_circle', 'student_of_knowledge', 'طالب علم'],
            ['goodness', 'initiative_leader', 'قائد مبادرة'], ['goodness', 'coordinator', 'منسق'], ['goodness', 'volunteer', 'متطوع'],
            ['companions', 'companion', 'رفيق'],
        ];
        $stRel = $pdo->prepare("INSERT INTO circle_relationship_types (circle_type_id, key, name) VALUES (?, ?, ?)");
        foreach ($relationships as $rel) {
            $tid = $typesMap[$rel[0]] ?? null;
            $stRel->execute([$tid, $rel[1], $rel[2]]);
        }
    }

    // بذر أنواع الأنشطة
    $actCount = $pdo->query("SELECT COUNT(*) FROM circle_activity_types")->fetchColumn();
    if ($actCount == 0) {
        $acts = [
            ['tasbeeh', 'المسبحة الجماعية'],
            ['khatmah', 'الختمة التشاركية'],
            ['wird', 'الورد المشترك'],
            ['family_garden', 'بستان العائلة'],
            ['initiative', 'مبادرة الخير']
        ];
        $stAct = $pdo->prepare("INSERT INTO circle_activity_types (key, name) VALUES (?, ?)");
        foreach ($acts as $a) $stAct->execute($a);
    }

    // بذر قوالب الهمسات
    $whCount = $pdo->query("SELECT COUNT(*) FROM circle_whisper_templates")->fetchColumn();
    if ($whCount == 0) {
        $whispers = [
            ['call_to_god', 'موعدنا مع الله.. صلاة تجمعنا وسكينة تغمرنا'],
            ['wird_reminder', 'لنجعل لنا ورداً يضيء بيتنا ويصل أرواحنا'],
            ['dua_together', 'تذكرونا بصالح الدعاء في هذه الساعة المباركة'],
            ['peace_greeting', 'نسأل الله لنا ولكم السكينة وطمأنينة القلب'],
            ['quran_remembrance', 'آية تدبرناها اليوم.. جعلنا الله وإياكم من أهل القرآن'],
            ['goodness_intent', 'نية خير نجمع عليها قلوبنا اليوم'],
        ];
        $stWh = $pdo->prepare("INSERT INTO circle_whisper_templates (key, content) VALUES (?, ?)");
        foreach ($whispers as $w) $stWh->execute($w);
    }

    // بذر مستويات إحصائيات الوقف
    $wCount = $pdo->query("SELECT COUNT(*) FROM waqf_stats WHERE user_id = 'user_1'")->fetchColumn();
    if ($wCount == 0) {
        $pdo->exec("INSERT INTO waqf_stats (user_id, ayahs_read, tasbih_count, khatmahs_completed) VALUES ('user_1', 1240, 8950, 4)");
    }
}

// تنفيذ التهيئة التلقائية
ensureAllSchemas($pdo, $dbname);

// دوال المصادقة واستخراج المستخدم
function getAuthUser(PDO $pdo, array $headers): ?array {
    $auth = $headers['Authorization'] ?? $headers['authorization'] ?? '';
    if (empty($auth)) {
        // فحص في $_SERVER في حال لم تمرره getallheaders
        $auth = $_SERVER['HTTP_AUTHORIZATION'] ?? $_SERVER['REDIRECT_HTTP_AUTHORIZATION'] ?? '';
    }

    if (empty($auth)) return null;

    $token = trim(str_replace('Bearer', '', $auth));

    // دعم الماستر توكن للنظام والمشرف
    if ($token === 'MySecretToken123!') {
        return [
            'id' => 1,
            'name' => 'مشرف إتقان',
            'email' => 'admin@itqan.app',
            'is_admin' => true,
            'points' => 9999,
            'coins' => 9999
        ];
    }

    // البحث في personal_access_tokens
    $stmt = $pdo->prepare("
        SELECT u.* FROM app_users u
        JOIN personal_access_tokens t ON u.id = t.user_id
        WHERE t.token = ?
        LIMIT 1
    ");
    $stmt->execute([$token]);
    $user = $stmt->fetch();
    return $user ?: null;
}

// دوال إدارة الصلاحيات والدوائر
function resolveCircleId(PDO $pdo, string $identifier): ?int {
    if (is_numeric($identifier)) return (int)$identifier;
    $stmt = $pdo->prepare("SELECT id FROM circles WHERE uuid = ? LIMIT 1");
    $stmt->execute([$identifier]);
    $id = $stmt->fetchColumn();
    return $id ? (int)$id : null;
}

function getCircleMember(PDO $pdo, int $circleId, int $userId): ?array {
    $stmt = $pdo->prepare("SELECT * FROM circle_members WHERE circle_id = ? AND user_id = ? AND status = 'active' LIMIT 1");
    $stmt->execute([$circleId, $userId]);
    $m = $stmt->fetch();
    return $m ?: null;
}

function checkCirclePermission(PDO $pdo, int $circleId, int $userId, string $permissionKey): bool {
    $member = getCircleMember($pdo, $circleId, $userId);
    if (!$member) return false;
    $memberId = (int)$member['id'];

    // فحص الاستثناءات الفردية
    $ov = $pdo->prepare("
        SELECT o.effect FROM circle_member_permission_overrides o
        JOIN circle_permissions p ON o.permission_id = p.id
        WHERE o.circle_member_id = ? AND p.key = ?
        ORDER BY o.id DESC LIMIT 1
    ");
    $ov->execute([$memberId, $permissionKey]);
    $res = $ov->fetchColumn();
    if ($res === 'deny') return false;
    if ($res === 'grant') return true;

    // فحص أدوار العضو
    $st = $pdo->prepare("
        SELECT COUNT(*) FROM circle_member_roles mr
        JOIN circle_role_permissions rp ON mr.role_id = rp.role_id
        JOIN circle_permissions p ON rp.permission_id = p.id
        WHERE mr.circle_member_id = ? AND p.key = ?
    ");
    $st->execute([$memberId, $permissionKey]);
    return (int)$st->fetchColumn() > 0;
}

function getMemberPermissionsList(PDO $pdo, int $circleId, int $userId): array {
    $member = getCircleMember($pdo, $circleId, $userId);
    if (!$member) return [];
    $memberId = (int)$member['id'];

    $st = $pdo->prepare("
        SELECT DISTINCT p.key FROM circle_member_roles mr
        JOIN circle_role_permissions rp ON mr.role_id = rp.role_id
        JOIN circle_permissions p ON rp.permission_id = p.id
        WHERE mr.circle_member_id = ?
    ");
    $st->execute([$memberId]);
    $perms = $st->fetchAll(PDO::FETCH_COLUMN);

    $ov = $pdo->prepare("
        SELECT p.key, o.effect FROM circle_member_permission_overrides o
        JOIN circle_permissions p ON o.permission_id = p.id
        WHERE o.circle_member_id = ?
    ");
    $ov->execute([$memberId]);
    $overrides = $ov->fetchAll();

    $set = array_flip($perms);
    foreach ($overrides as $o) {
        if ($o['effect'] === 'deny') unset($set[$o['key']]);
        elseif ($o['effect'] === 'grant') $set[$o['key']] = true;
    }
    return array_keys($set);
}

function getEnabledModulesForType(string $typeKey): array {
    return match ($typeKey) {
        'family' => ['garden', 'whispers', 'tasbeeh', 'khatmah', 'guardianship'],
        'classroom' => ['curriculum', 'recitation', 'hifz_review', 'tasks'],
        'study_circle' => ['majlis', 'recitation', 'wird', 'khatmah'],
        'goodness' => ['initiatives', 'tasks', 'volunteer_roster'],
        'companions' => ['wird', 'tasbeeh', 'khatmah', 'whispers'],
        default => ['tasbeeh', 'wird', 'tasks']
    };
}

function getCircleDetails(PDO $pdo, string $circleUuid, int $userId): array {
    $circleId = resolveCircleId($pdo, $circleUuid);
    if (!$circleId) throw new Exception('الدائرة غير موجودة');

    $st = $pdo->prepare("
        SELECT c.*, t.key as type_key, t.name as type_name,
               (SELECT COUNT(*) FROM circle_members cm WHERE cm.circle_id = c.id AND cm.status = 'active') as members_count
        FROM circles c
        JOIN circle_types t ON c.type_id = t.id
        WHERE c.id = ? AND c.deleted_at IS NULL
    ");
    $st->execute([$circleId]);
    $circle = $st->fetch();
    if (!$circle) throw new Exception('الدائرة غير موجودة أو محذوفة');

    $member = getCircleMember($pdo, $circleId, $userId);
    if (!$member) throw new Exception('ليس لديك إذن للوصول إلى هذه الدائرة');

    $memberId = (int)$member['id'];

    $rStmt = $pdo->prepare("SELECT r.key, r.name FROM circle_member_roles mr JOIN circle_roles r ON mr.role_id = r.id WHERE mr.circle_member_id = ?");
    $rStmt->execute([$memberId]);
    $roles = $rStmt->fetchAll();

    $relStmt = $pdo->prepare("SELECT rt.key, rt.name FROM circle_member_relationships mr JOIN circle_relationship_types rt ON mr.relationship_type_id = rt.id WHERE mr.circle_member_id = ? LIMIT 1");
    $relStmt->execute([$memberId]);
    $relationship = $relStmt->fetch() ?: null;

    $permissions = getMemberPermissionsList($pdo, $circleId, $userId);
    $enabledModules = getEnabledModulesForType($circle['type_key']);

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

// قراءة بيانات الطلب (Headers, JSON Body, Request Method, URI)
$headers = function_exists('getallheaders') ? getallheaders() : [];
$rawInput = file_get_contents('php://input');
$input = json_decode($rawInput, true) ?: [];
$method = $_SERVER['REQUEST_METHOD'];

// استخراج المسار المطلوب
$uri = $_SERVER['REQUEST_URI'] ?? '';
$path = parse_url($uri, PHP_URL_PATH) ?? '';

// تجريد البادئات للوصول إلى المسار الصافي
$path = preg_replace('#^/index\.php#i', '', $path);
$path = preg_replace('#^/api\.php#i', '', $path);
$path = preg_replace('#^/api/v1/#i', '', $path);
$path = preg_replace('#^/api/#i', '', $path);
$path = trim($path, '/');

// إذا كان هناك باراميتر path في Query string
if (empty($path) && isset($_GET['path'])) {
    $path = trim($_GET['path'], '/');
}

$action = $input['action'] ?? ($_GET['action'] ?? '');

// دالة الرد السريع
function sendJson($data, int $code = 200) {
    http_response_code($code);
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit();
}

function sendError(string $message, int $code = 400) {
    http_response_code($code);
    echo json_encode(['status' => 'error', 'message' => $message, 'error' => ['message' => $message]], JSON_UNESCAPED_UNICODE);
    exit();
}

// REDACTED_GOOGLE_API_KEY
// معالجة المسارات (RESTful API & Action-based Gateway)
// REDACTED_GOOGLE_API_KEY

try {
    // 1. مسار أنواع الدوائر: GET /circle-types أو action=get_circle_types
    if (($method === 'GET' && $path === 'circle-types') || $action === 'get_circle_types') {
        $st = $pdo->query("SELECT id, key, name, description, is_active FROM circle_types WHERE is_active = 1");
        sendJson(['status' => 'success', 'data' => $st->fetchAll()]);
    }

    // 2. مسارات المصادقة (Auth API)
    elseif (($method === 'POST' && $path === 'auth/register') || ($action === 'register' && isset($input['email']))) {
        $name = trim($input['name'] ?? '');
        $email = trim($input['email'] ?? '');
        $pass = $input['password'] ?? '';
        $phone = $input['phone'] ?? null;
        $refCode = strtoupper(trim($input['referral_code'] ?? ''));

        if (empty($name) || empty($email) || strlen($pass) < 6) {
            sendError('الاسم والبريد مطلوبان، وكلمة المرور 6 أحرف على الأقل', 422);
        }

        $chk = $pdo->prepare("SELECT id FROM app_users WHERE email = ?");
        $chk->execute([$email]);
        if ($chk->fetch()) {
            sendError('البريد الإلكتروني مسجل بالفعل', 422);
        }

        $referrerId = null;
        if (!empty($refCode)) {
            $rf = $pdo->prepare("SELECT id FROM app_users WHERE referral_code = ?");
            $rf->execute([$refCode]);
            $referrerId = $rf->fetchColumn() ?: null;
        }

        $hashed = password_hash($pass, PASSWORD_BCRYPT);
        $pdo->beginTransaction();
        try {
            $ins = $pdo->prepare("INSERT INTO app_users (name, email, password, phone, referred_by_code) VALUES (?, ?, ?, ?, ?)");
            $ins->execute([$name, $email, $hashed, $phone, $refCode ?: null]);
            $userId = (int)$pdo->lastInsertId();

            $myCode = generateUniqueReferralCode($pdo, $userId);
            $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?")->execute([$myCode, $userId]);

            $token = bin2hex(random_bytes(32));
            $pdo->prepare("INSERT INTO personal_access_tokens (user_id, token) VALUES (?, ?)")->execute([$userId, $token]);

            if ($referrerId && $referrerId != $userId) {
                $pdo->prepare("INSERT INTO user_referrals (referrer_user_id, referred_user_id, referral_code, reward_points) VALUES (?, ?, ?, 100)")
                    ->execute([$referrerId, $userId, $refCode]);
                $pdo->prepare("UPDATE app_users SET points = points + 100 WHERE id = ?")->execute([$referrerId]);
            }

            $pdo->commit();
            sendJson([
                'status' => 'success',
                'data' => [
                    'token' => $token,
                    'user' => [
                        'id' => $userId,
                        'name' => $name,
                        'email' => $email,
                        'referral_code' => $myCode
                    ]
                ]
            ], 201);
        } catch (Exception $e) {
            $pdo->rollBack();
            sendError('فشل التسجيل: ' . $e->getMessage(), 500);
        }
    }

    elseif (($method === 'POST' && $path === 'auth/login') || ($action === 'login' && isset($input['email']))) {
        $email = trim($input['email'] ?? '');
        $pass = $input['password'] ?? '';

        if (empty($email) || empty($pass)) sendError('يرجى إدخال البريد وكلمة المرور', 422);

        $st = $pdo->prepare("SELECT * FROM app_users WHERE email = ?");
        $st->execute([$email]);
        $user = $st->fetch();

        if (!$user || !password_verify($pass, $user['password'])) {
            sendError('البريد أو كلمة المرور غير صحيحة', 401);
        }

        $userId = (int)$user['id'];
        $token = bin2hex(random_bytes(32));
        $pdo->prepare("INSERT INTO personal_access_tokens (user_id, token) VALUES (?, ?)")->execute([$userId, $token]);

        $myCode = $user['referral_code'] ?? '';
        if (empty($myCode)) {
            $myCode = generateUniqueReferralCode($pdo, $userId);
            $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?")->execute([$myCode, $userId]);
        }

        sendJson([
            'status' => 'success',
            'data' => [
                'token' => $token,
                'user' => [
                    'id' => $userId,
                    'name' => $user['name'],
                    'email' => $user['email'],
                    'referral_code' => $myCode,
                    'points' => (int)($user['points'] ?? 0)
                ]
            ]
        ]);
    }

    // تسجيل الدخول بواسطة Google
    elseif (($method === 'POST' && ($path === 'auth/google' || $path === 'auth/google_login')) || ($action === 'google_login' || $action === 'google_auth' || $action === 'auth/google')) {
        $email = trim($input['email'] ?? '');
        $name = trim($input['name'] ?? 'مسافر إتقان');
        $googleId = trim($input['google_id'] ?? '');
        $photoUrl = trim($input['photo_url'] ?? '');
        $refCode = strtoupper(trim($input['referral_code'] ?? ''));

        if (empty($email)) {
            sendError('بيانات Google غير مكتملة (البريد الإلكتروني مطلوب)', 422);
        }

        // البحث عن المستخدم بالبريد أو بمعرف جوجل
        $st = $pdo->prepare("SELECT * FROM app_users WHERE email = ? OR (google_id IS NOT NULL AND google_id != '' AND google_id = ?)");
        $st->execute([$email, $googleId]);
        $user = $st->fetch();

        $isNewUser = false;
        if (!$user) {
            $isNewUser = true;
            $dummyPass = password_hash(bin2hex(random_bytes(16)), PASSWORD_BCRYPT);

            $referrerId = null;
            if (!empty($refCode)) {
                $rf = $pdo->prepare("SELECT id FROM app_users WHERE referral_code = ?");
                $rf->execute([$refCode]);
                $referrerId = $rf->fetchColumn() ?: null;
            }

            $pdo->beginTransaction();
            try {
                $ins = $pdo->prepare("INSERT INTO app_users (name, email, password, google_id, referred_by_code) VALUES (?, ?, ?, ?, ?)");
                $ins->execute([$name, $email, $dummyPass, !empty($googleId) ? $googleId : null, $refCode ?: null]);
                $userId = (int)$pdo->lastInsertId();

                $myCode = generateUniqueReferralCode($pdo, $userId);
                $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?")->execute([$myCode, $userId]);

                if ($referrerId && $referrerId != $userId) {
                    $pdo->prepare("INSERT INTO user_referrals (referrer_user_id, referred_user_id, referral_code, reward_points) VALUES (?, ?, ?, 100)")
                        ->execute([$referrerId, $userId, $refCode]);
                    $pdo->prepare("UPDATE app_users SET points = points + 100 WHERE id = ?")->execute([$referrerId]);
                }

                $pdo->commit();

                $st = $pdo->prepare("SELECT * FROM app_users WHERE id = ?");
                $st->execute([$userId]);
                $user = $st->fetch();
            } catch (Exception $e) {
                $pdo->rollBack();
                sendError('فشل تسجيل الدخول بواسطة Google: ' . $e->getMessage(), 500);
            }
        } else {
            $userId = (int)$user['id'];
            if (!empty($googleId) && empty($user['google_id'])) {
                $pdo->prepare("UPDATE app_users SET google_id = ? WHERE id = ?")->execute([$googleId, $userId]);
            }
            if (!empty($name) && ($user['name'] === 'مسافر إتقان' || empty($user['name']))) {
                $pdo->prepare("UPDATE app_users SET name = ? WHERE id = ?")->execute([$name, $userId]);
                $user['name'] = $name;
            }
            if (empty($user['referral_code'])) {
                $myCode = generateUniqueReferralCode($pdo, $userId);
                $pdo->prepare("UPDATE app_users SET referral_code = ? WHERE id = ?")->execute([$myCode, $userId]);
                $user['referral_code'] = $myCode;
            }
        }

        $token = bin2hex(random_bytes(32));
        $pdo->prepare("INSERT INTO personal_access_tokens (user_id, token) VALUES (?, ?)")->execute([$userId, $token]);

        sendJson([
            'status' => 'success',
            'message' => 'تم تسجيل الدخول بواسطة Google بنجاح',
            'is_new_user' => $isNewUser,
            'needs_referral_prompt' => ($isNewUser && empty($user['referred_by_code'])),
            'token' => $token,
            'user' => [
                'id' => $userId,
                'name' => $user['name'] ?? $name,
                'email' => $user['email'] ?? $email,
                'referral_code' => $user['referral_code'] ?? '',
                'points' => (int)($user['points'] ?? 0)
            ],
            'data' => [
                'token' => $token,
                'is_new_user' => $isNewUser,
                'user' => [
                    'id' => $userId,
                    'name' => $user['name'] ?? $name,
                    'email' => $user['email'] ?? $email,
                    'referral_code' => $user['referral_code'] ?? '',
                    'points' => (int)($user['points'] ?? 0)
                ]
            ]
        ]);
    }

    elseif ($method === 'GET' && $path === 'auth/me') {
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('انتهت الجلسة أو يلزم تسجيل الدخول', 401);
        sendJson([
            'status' => 'success',
            'data' => [
                'user' => [
                    'id' => (int)$user['id'],
                    'name' => $user['name'],
                    'email' => $user['email'],
                    'referral_code' => $user['referral_code'] ?? '',
                    'points' => (int)($user['points'] ?? 0),
                    'coins' => (int)($user['coins'] ?? 0)
                ]
            ]
        ]);
    }

    elseif ($method === 'POST' && $path === 'auth/logout') {
        $user = getAuthUser($pdo, $headers);
        if ($user) {
            $auth = $headers['Authorization'] ?? $headers['authorization'] ?? '';
            $token = trim(str_replace('Bearer', '', $auth));
            $pdo->prepare("DELETE FROM personal_access_tokens WHERE token = ?")->execute([$token]);
        }
        sendJson(['status' => 'success', 'message' => 'تم تسجيل الخروج بنجاح']);
    }

    // 3. مسار دوائري: GET /circles/my أو action=get_my_circles
    elseif (($method === 'GET' && $path === 'circles/my') || $action === 'get_my_circles') {
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول لعرض الدوائر', 401);
        $userId = (int)$user['id'];

        $st = $pdo->prepare("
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
        $st->execute([$userId]);
        $rows = $st->fetchAll();

        $circles = [];
        foreach ($rows as $r) {
            $mId = (int)$r['member_id'];
            $rSt = $pdo->prepare("SELECT r.key, r.name FROM circle_member_roles mr JOIN circle_roles r ON mr.role_id = r.id WHERE mr.circle_member_id = ?");
            $rSt->execute([$mId]);
            $roles = $rSt->fetchAll();

            $relSt = $pdo->prepare("SELECT rt.key, rt.name FROM circle_member_relationships mr JOIN circle_relationship_types rt ON mr.relationship_type_id = rt.id WHERE mr.circle_member_id = ? LIMIT 1");
            $relSt->execute([$mId]);
            $rel = $relSt->fetch() ?: null;

            $circles[] = [
                'uuid' => $r['uuid'],
                'name' => $r['name'],
                'description' => $r['description'],
                'type' => ['key' => $r['type_key'], 'name' => $r['type_name']],
                'status' => $r['status'],
                'privacy_mode' => $r['privacy_mode'],
                'members_count' => (int)$r['members_count'],
                'active_activities_count' => (int)$r['active_activities_count'],
                'my_membership' => [
                    'uuid' => $r['member_uuid'],
                    'roles' => $roles,
                    'relationship' => $rel
                ]
            ];
        }
        sendJson(['status' => 'success', 'data' => $circles]);
    }

    // 4. إنشاء دائرة: POST /circles أو action=create_circle
    elseif (($method === 'POST' && $path === 'circles') || $action === 'create_circle') {
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول لإنشاء دائرة', 401);
        $userId = (int)$user['id'];

        $name = trim($input['name'] ?? '');
        $typeKey = trim($input['type'] ?? 'family');
        $desc = trim($input['description'] ?? '');
        $privacy = trim($input['privacy_mode'] ?? 'private');
        $relKey = trim($input['relationship'] ?? '');

        if (empty($name)) sendError('اسم الدائرة مطلوب', 422);

        $tStmt = $pdo->prepare("SELECT id FROM circle_types WHERE key = ? AND is_active = 1");
        $tStmt->execute([$typeKey]);
        $typeId = $tStmt->fetchColumn();
        if (!$typeId) sendError('نوع الدائرة غير صالح أو غير مفعل', 422);

        $circleUuid = itqanGenerateUuid();
        $memberUuid = itqanGenerateUuid();

        $pdo->beginTransaction();
        try {
            $insC = $pdo->prepare("INSERT INTO circles (uuid, type_id, owner_id, name, description, status, privacy_mode) VALUES (?, ?, ?, ?, ?, 'active', ?)");
            $insC->execute([$circleUuid, (int)$typeId, $userId, $name, $desc, $privacy]);
            $circleId = (int)$pdo->lastInsertId();

            $insM = $pdo->prepare("INSERT INTO circle_members (uuid, circle_id, user_id, status) VALUES (?, ?, ?, 'active')");
            $insM->execute([$memberUuid, $circleId, $userId]);
            $memberId = (int)$pdo->lastInsertId();

            $rStmt = $pdo->prepare("SELECT id FROM circle_roles WHERE key = 'leader' LIMIT 1");
            $rStmt->execute();
            $leaderRoleId = (int)$rStmt->fetchColumn();

            $pdo->prepare("INSERT INTO circle_member_roles (circle_member_id, role_id, assigned_by) VALUES (?, ?, ?)")
                ->execute([$memberId, $leaderRoleId, $userId]);

            if (!empty($relKey)) {
                $relSt = $pdo->prepare("SELECT id FROM circle_relationship_types WHERE key = ? LIMIT 1");
                $relSt->execute([$relKey]);
                $relId = $relSt->fetchColumn();
                if ($relId) {
                    $pdo->prepare("INSERT INTO circle_member_relationships (circle_member_id, relationship_type_id) VALUES (?, ?)")
                        ->execute([$memberId, (int)$relId]);
                }
            }

            $pdo->prepare("INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json) VALUES (?, ?, 'circle.created', ?)")
                ->execute([$circleId, $memberId, json_encode(['creator' => $userId, 'name' => $name])]);

            $pdo->commit();

            $details = getCircleDetails($pdo, $circleUuid, $userId);
            sendJson(['status' => 'success', 'data' => $details], 201);
        } catch (Exception $e) {
            $pdo->rollBack();
            sendError('فشل إنشاء الدائرة: ' . $e->getMessage(), 500);
        }
    }

    // 5. لوحة معلومات الدائرة وتفاصيلها: GET /circles/{uuid}/dashboard
    elseif ($method === 'GET' && preg_match('#^circles/([a-zA-Z0-9\-]+)/dashboard$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $details = getCircleDetails($pdo, $circleUuid, $userId);
        $circleId = resolveCircleId($pdo, $circleUuid);

        // جلب الأنشطة النشطة
        $actSt = $pdo->prepare("
            SELECT a.uuid, a.title, a.status, t.key as type_key, t.name as type_name,
                   c.current_count, c.target_count
            FROM circle_activities a
            JOIN circle_activity_types t ON a.activity_type_id = t.id
            LEFT JOIN circle_activity_counters c ON c.activity_id = a.id
            WHERE a.circle_id = ? AND a.status = 'active'
            ORDER BY a.created_at DESC LIMIT 5
        ");
        $actSt->execute([$circleId]);
        $activities = $actSt->fetchAll();

        // جلب آخر همسة للدائرة
        $whSt = $pdo->prepare("
            SELECT w.uuid, wt.content, w.created_at
            FROM circle_whispers w
            JOIN circle_whisper_templates wt ON w.template_id = wt.id
            WHERE w.circle_id = ? AND w.status = 'active'
            ORDER BY w.created_at DESC LIMIT 1
        ");
        $whSt->execute([$circleId]);
        $whisper = $whSt->fetch() ?: null;

        $data = array_merge($details, [
            'dashboard' => [
                'recent_activities' => $activities,
                'latest_whisper' => $whisper
            ]
        ]);
        sendJson(['status' => 'success', 'data' => $data]);
    }

    // 6. تفاصيل دائرة: GET /circles/{uuid}
    elseif ($method === 'GET' && preg_match('#^circles/([a-zA-Z0-9\-]+)$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $details = getCircleDetails($pdo, $circleUuid, $userId);
        sendJson(['status' => 'success', 'data' => $details]);
    }

    // 7. حذف دائرة: DELETE /circles/{uuid}
    elseif ($method === 'DELETE' && preg_match('#^circles/([a-zA-Z0-9\-]+)$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        $chkOwner = $pdo->prepare("SELECT owner_id FROM circles WHERE id = ?");
        $chkOwner->execute([$circleId]);
        if ((int)$chkOwner->fetchColumn() !== $userId && empty($user['is_admin'])) {
            sendError('فقط قائد ومنشئ الدائرة يمكنه حذفها', 403);
        }

        $pdo->prepare("UPDATE circles SET deleted_at = CURRENT_TIMESTAMP WHERE id = ?")->execute([$circleId]);
        sendJson(['status' => 'success', 'message' => 'تم حذف الدائرة بنجاح']);
    }

    // 8. أعضاء الدائرة: GET /circles/{uuid}/members
    elseif ($method === 'GET' && preg_match('#^circles/([a-zA-Z0-9\-]+)/members$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        if (!checkCirclePermission($pdo, $circleId, $userId, 'members.view')) {
            sendError('ليس لديك صلاحية عرض أعضاء الدائرة', 403);
        }

        $st = $pdo->prepare("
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
        $st->execute([$circleId]);
        $rows = $st->fetchAll();

        $members = [];
        foreach ($rows as $r) {
            $mId = (int)$r['member_id'];
            $rSt = $pdo->prepare("SELECT r.key, r.name FROM circle_member_roles mr JOIN circle_roles r ON mr.role_id = r.id WHERE mr.circle_member_id = ?");
            $rSt->execute([$mId]);
            $roles = $rSt->fetchAll();

            $relSt = $pdo->prepare("SELECT rt.key, rt.name FROM circle_member_relationships mr JOIN circle_relationship_types rt ON mr.relationship_type_id = rt.id WHERE mr.circle_member_id = ? LIMIT 1");
            $relSt->execute([$mId]);
            $rel = $relSt->fetch() ?: null;

            $displayName = $r['user_id'] ? $r['user_name'] : $r['profile_name'];
            $members[] = [
                'uuid' => $r['member_uuid'],
                'display_name' => $displayName,
                'is_managed_profile' => !empty($r['member_profile_id']),
                'age_group' => $r['age_group'] ?? 'adult',
                'roles' => $roles,
                'relationship' => $rel,
                'joined_at' => $r['joined_at']
            ];
        }
        sendJson(['status' => 'success', 'data' => $members]);
    }

    // 9. إضافة ملف عضو مستقل (مثل الأطفال): POST /circles/{uuid}/members/profile
    elseif ($method === 'POST' && preg_match('#^circles/([a-zA-Z0-9\-]+)/members/profile$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        if (!checkCirclePermission($pdo, $circleId, $userId, 'members.invite')) {
            sendError('ليس لديك صلاحية إضافة أعضاء', 403);
        }

        $dispName = trim($input['display_name'] ?? '');
        $ageGroup = trim($input['age_group'] ?? 'child');
        $relKey = trim($input['relationship'] ?? '');

        if (empty($dispName)) sendError('الاسم المعروض مطلوب', 422);

        $profUuid = itqanGenerateUuid();
        $memUuid = itqanGenerateUuid();

        $pdo->beginTransaction();
        try {
            $insP = $pdo->prepare("INSERT INTO circle_member_profiles (uuid, display_name, age_group, profile_type, created_by) VALUES (?, ?, ?, 'managed', ?)");
            $insP->execute([$profUuid, $dispName, $ageGroup, $userId]);
            $profId = (int)$pdo->lastInsertId();

            $insM = $pdo->prepare("INSERT INTO circle_members (uuid, circle_id, member_profile_id, status) VALUES (?, ?, ?, 'active')");
            $insM->execute([$memUuid, $circleId, $profId]);
            $memberId = (int)$pdo->lastInsertId();

            $rSt = $pdo->prepare("SELECT id FROM circle_roles WHERE key = 'young_member' LIMIT 1");
            $rSt->execute();
            $roleId = $rSt->fetchColumn() ?: 5;

            $pdo->prepare("INSERT INTO circle_member_roles (circle_member_id, role_id, assigned_by) VALUES (?, ?, ?)")
                ->execute([$memberId, (int)$roleId, $userId]);

            if (!empty($relKey)) {
                $relSt = $pdo->prepare("SELECT id FROM circle_relationship_types WHERE key = ? LIMIT 1");
                $relSt->execute([$relKey]);
                $relId = $relSt->fetchColumn();
                if ($relId) {
                    $pdo->prepare("INSERT INTO circle_member_relationships (circle_member_id, relationship_type_id) VALUES (?, ?)")
                        ->execute([$memberId, (int)$relId]);
                }
            }

            $guardMember = getCircleMember($pdo, $circleId, $userId);
            if ($guardMember) {
                $pdo->prepare("INSERT INTO family_guardianships (circle_id, guardian_member_id, ward_member_id, scope) VALUES (?, ?, ?, 'parental')")
                    ->execute([$circleId, (int)$guardMember['id'], $memberId]);
            }

            $pdo->prepare("INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json) VALUES (?, ?, 'member.profile_created', ?)")
                ->execute([$circleId, $guardMember['id'] ?? null, json_encode(['name' => $dispName])]);

            $pdo->commit();
            sendJson(['status' => 'success', 'data' => ['member_uuid' => $memUuid, 'display_name' => $dispName]], 201);
        } catch (Exception $e) {
            $pdo->rollBack();
            sendError('فشل إنشاء الملف: ' . $e->getMessage(), 500);
        }
    }

    // 10. مغادرة الدائرة: POST /circles/{uuid}/leave
    elseif ($method === 'POST' && preg_match('#^circles/([a-zA-Z0-9\-]+)/leave$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        $chkOwner = $pdo->prepare("SELECT owner_id FROM circles WHERE id = ?");
        $chkOwner->execute([$circleId]);
        if ((int)$chkOwner->fetchColumn() === $userId) {
            sendError('قائد الدائرة لا يمكنه المغادرة، يمكنك نقل القيادة أو حذف الدائرة', 422);
        }

        $member = getCircleMember($pdo, $circleId, $userId);
        if (!$member) sendError('أنت لست عضواً في هذه الدائرة', 404);

        $pdo->prepare("UPDATE circle_members SET status = 'left' WHERE id = ?")->execute([(int)$member['id']]);
        $pdo->prepare("INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json) VALUES (?, ?, 'member.left', ?)")
            ->execute([$circleId, (int)$member['id'], json_encode(['user_id' => $userId])]);

        sendJson(['status' => 'success', 'message' => 'تمت مغادرة الدائرة بنجاح']);
    }

    // 11. استبعاد عضو: DELETE /circles/{uuid}/members/{memberUuid}
    elseif ($method === 'DELETE' && preg_match('#^circles/([a-zA-Z0-9\-]+)/members/([a-zA-Z0-9\-]+)$#', $path, $m)) {
        $circleUuid = $m[1];
        $targetMemberUuid = $m[2];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        if (!checkCirclePermission($pdo, $circleId, $userId, 'members.remove')) {
            sendError('ليس لديك صلاحية استبعاد الأعضاء', 403);
        }

        $st = $pdo->prepare("SELECT id, user_id FROM circle_members WHERE uuid = ? AND circle_id = ?");
        $st->execute([$targetMemberUuid, $circleId]);
        $target = $st->fetch();
        if (!$target) sendError('العضو غير موجود', 404);

        $chkOwner = $pdo->prepare("SELECT owner_id FROM circles WHERE id = ?");
        $chkOwner->execute([$circleId]);
        if ((int)$target['user_id'] === (int)$chkOwner->fetchColumn()) {
            sendError('لا يمكن استبعاد منشئ الدائرة', 422);
        }

        $pdo->prepare("UPDATE circle_members SET status = 'left' WHERE id = ?")->execute([(int)$target['id']]);
        $actorMember = getCircleMember($pdo, $circleId, $userId);
        $pdo->prepare("INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json) VALUES (?, ?, 'member.removed', ?)")
            ->execute([$circleId, $actorMember['id'] ?? null, json_encode(['target_member' => $targetMemberUuid])]);

        sendJson(['status' => 'success', 'message' => 'تم استبعاد العضو بنجاح']);
    }

    // 12. إنشاء دعوة: POST /circles/{uuid}/invitations
    elseif ($method === 'POST' && preg_match('#^circles/([a-zA-Z0-9\-]+)/invitations$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        if (!checkCirclePermission($pdo, $circleId, $userId, 'members.invite')) {
            sendError('ليس لديك صلاحية دعوة أعضاء', 403);
        }

        $targetRoleKey = $input['role'] ?? 'member';
        $relKey = $input['relationship'] ?? null;
        $expiresMinutes = (int)($input['expires_in_minutes'] ?? 15);

        $rSt = $pdo->prepare("SELECT id FROM circle_roles WHERE key = ? LIMIT 1");
        $rSt->execute([$targetRoleKey]);
        $targetRoleId = $rSt->fetchColumn() ?: null;

        $relId = null;
        if ($relKey) {
            $relSt = $pdo->prepare("SELECT id FROM circle_relationship_types WHERE key = ? LIMIT 1");
            $relSt->execute([$relKey]);
            $relId = $relSt->fetchColumn() ?: null;
        }

        // توليد رمز الدعوة عالي الأمان والإنتروبيا
        $chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
        $p1 = ''; $p2 = '';
        for ($i = 0; $i < 4; $i++) {
            $p1 .= $chars[random_int(0, strlen($chars) - 1)];
            $p2 .= $chars[random_int(0, strlen($chars) - 1)];
        }
        $rawToken = "ITQ-{$p1}-{$p2}";
        $tokenHash = hash('sha256', $rawToken);
        $tokenPrefix = substr($rawToken, 0, 7);
        $invUuid = itqanGenerateUuid();
        $expiresAt = date('Y-m-d H:i:s', time() + ($expiresMinutes * 60));

        $ins = $pdo->prepare("
            INSERT INTO circle_invitations (
                uuid, circle_id, created_by, target_role_id, relationship_type_id,
                token_hash, token_prefix, status, expires_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, 'pending', ?)
        ");
        $ins->execute([$invUuid, $circleId, $userId, $targetRoleId, $relId, $tokenHash, $tokenPrefix, $expiresAt]);

        sendJson([
            'status' => 'success',
            'data' => [
                'uuid' => $invUuid,
                'token' => $rawToken,
                'token_prefix' => $tokenPrefix,
                'expires_at' => $expiresAt,
                'expires_in_minutes' => $expiresMinutes,
                'qr_data' => "itqan://circle/invite?code={$rawToken}"
            ]
        ], 201);
    }

    // 13. معاينة دعوة: POST /invitations/preview
    elseif ($method === 'POST' && ($path === 'invitations/preview' || $action === 'preview_invitation')) {
        $code = strtoupper(trim($input['code'] ?? ''));
        if (empty($code)) sendError('رمز الدعوة مطلوب', 422);

        $tokenHash = hash('sha256', $code);
        $st = $pdo->prepare("
            SELECT 
                i.uuid as invitation_uuid, i.status, i.expires_at,
                c.uuid as circle_uuid, c.name as circle_name, c.description as circle_desc,
                t.key as circle_type, t.name as circle_type_name,
                r.name as role_name, rt.name as relationship_name,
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
        $st->execute([$tokenHash]);
        $inv = $st->fetch();

        if (!$inv) sendError('رمز الدعوة غير صحيح أو غير موجود', 404);
        if ($inv['status'] !== 'pending') sendError('رمز الدعوة تم استخدامه مسبقاً أو تم إلغاؤه', 422);
        if (strtotime($inv['expires_at']) < time()) sendError('انتهت صلاحية رمز الدعوة', 422);

        sendJson([
            'status' => 'success',
            'data' => [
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
            ]
        ]);
    }

    // 14. قبول الدعوة والانضمام: POST /invitations/redeem
    elseif ($method === 'POST' && ($path === 'invitations/redeem' || $action === 'redeem_invitation')) {
        $code = strtoupper(trim($input['code'] ?? ''));
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول للانضمام للدائرة', 401);
        $userId = (int)$user['id'];

        if (empty($code)) sendError('رمز الدعوة مطلوب', 422);

        $tokenHash = hash('sha256', $code);
        $pdo->beginTransaction();
        try {
            $st = $pdo->prepare("SELECT * FROM circle_invitations WHERE token_hash = ? LIMIT 1");
            $st->execute([$tokenHash]);
            $inv = $st->fetch();

            if (!$inv) sendError('رمز الدعوة غير صحيح', 404);
            if ($inv['status'] !== 'pending') sendError('رمز الدعوة مستخدم بالفعل أو ملغى', 422);
            if (strtotime($inv['expires_at']) < time()) {
                $pdo->prepare("UPDATE circle_invitations SET status = 'expired' WHERE id = ?")->execute([(int)$inv['id']]);
                sendError('رمز الدعوة منتهي الصلاحية', 422);
            }

            $circleId = (int)$inv['circle_id'];

            // استهلاك الرمز
            $pdo->prepare("UPDATE circle_invitations SET status = 'redeemed', redeemed_at = CURRENT_TIMESTAMP, redeemed_by_user_id = ? WHERE id = ?")
                ->execute([$userId, (int)$inv['id']]);

            // فحص وجود العضوية مسبقاً
            $chkM = $pdo->prepare("SELECT id, uuid FROM circle_members WHERE circle_id = ? AND user_id = ? AND status = 'active' LIMIT 1");
            $chkM->execute([$circleId, $userId]);
            $exist = $chkM->fetch();

            if ($exist) {
                $memberId = (int)$exist['id'];
            } else {
                $mUuid = itqanGenerateUuid();
                $insM = $pdo->prepare("INSERT INTO circle_members (uuid, circle_id, user_id, status) VALUES (?, ?, ?, 'active')");
                $insM->execute([$mUuid, $circleId, $userId]);
                $memberId = (int)$pdo->lastInsertId();

                $targetRoleId = $inv['target_role_id'];
                if (!$targetRoleId) {
                    $defR = $pdo->prepare("SELECT id FROM circle_roles WHERE key = 'member' LIMIT 1");
                    $defR->execute();
                    $targetRoleId = $defR->fetchColumn() ?: 4;
                }

                $pdo->prepare("INSERT INTO circle_member_roles (circle_member_id, role_id, assigned_by) VALUES (?, ?, ?)")
                    ->execute([$memberId, (int)$targetRoleId, (int)$inv['created_by']]);

                if (!empty($inv['relationship_type_id'])) {
                    $pdo->prepare("INSERT INTO circle_member_relationships (circle_member_id, relationship_type_id) VALUES (?, ?)")
                        ->execute([$memberId, (int)$inv['relationship_type_id']]);
                }
            }

            $pdo->prepare("INSERT INTO circle_audit_logs (circle_id, actor_member_id, action, metadata_json) VALUES (?, ?, 'invitation.redeemed', ?)")
                ->execute([$circleId, $memberId, json_encode(['invitation' => $inv['uuid'], 'user' => $userId])]);

            $pdo->commit();

            $cUuidStmt = $pdo->prepare("SELECT uuid FROM circles WHERE id = ?");
            $cUuidStmt->execute([$circleId]);
            $circleUuid = $cUuidStmt->fetchColumn();

            $details = getCircleDetails($pdo, $circleUuid, $userId);
            sendJson(['status' => 'success', 'data' => $details]);
        } catch (Exception $e) {
            $pdo->rollBack();
            sendError('فشل الانضمام: ' . $e->getMessage(), 500);
        }
    }

    // 15. أنشطة الدائرة: GET /circles/{uuid}/activities
    elseif ($method === 'GET' && preg_match('#^circles/([a-zA-Z0-9\-]+)/activities$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        if (!checkCirclePermission($pdo, $circleId, $userId, 'activities.view')) {
            sendError('ليس لديك صلاحية عرض الأنشطة', 403);
        }

        $st = $pdo->prepare("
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
        $st->execute([$circleId]);
        $rows = $st->fetchAll();

        $activities = [];
        foreach ($rows as $r) {
            $activities[] = [
                'uuid' => $r['uuid'],
                'title' => $r['title'],
                'type' => ['key' => $r['type_key'], 'name' => $r['type_name']],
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
        sendJson(['status' => 'success', 'data' => $activities]);
    }

    // 16. إنشاء نشاط: POST /circles/{uuid}/activities
    elseif ($method === 'POST' && preg_match('#^circles/([a-zA-Z0-9\-]+)/activities$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        if (!checkCirclePermission($pdo, $circleId, $userId, 'activities.create')) {
            sendError('ليس لديك صلاحية إنشاء أنشطة', 403);
        }

        $title = trim($input['title'] ?? '');
        $typeKey = trim($input['type'] ?? 'tasbeeh');
        $targetCount = (int)($input['target_count'] ?? 100);

        if (empty($title)) sendError('عنوان النشاط مطلوب', 422);

        $tSt = $pdo->prepare("SELECT id FROM circle_activity_types WHERE key = ? LIMIT 1");
        $tSt->execute([$typeKey]);
        $typeId = $tSt->fetchColumn();
        if (!$typeId) sendError('نوع النشاط غير صالح', 422);

        $member = getCircleMember($pdo, $circleId, $userId);
        $actUuid = itqanGenerateUuid();

        $pdo->beginTransaction();
        try {
            $insA = $pdo->prepare("
                INSERT INTO circle_activities (uuid, circle_id, activity_type_id, creator_member_id, title, status)
                VALUES (?, ?, ?, ?, ?, 'active')
            ");
            $insA->execute([$actUuid, $circleId, (int)$typeId, (int)$member['id'], $title]);
            $actId = (int)$pdo->lastInsertId();

            $pdo->prepare("INSERT INTO circle_activity_counters (activity_id, counter_key, current_count, target_count) VALUES (?, 'total', 0, ?)")
                ->execute([$actId, $targetCount]);

            $pdo->commit();

            sendJson([
                'status' => 'success',
                'data' => [
                    'uuid' => $actUuid,
                    'title' => $title,
                    'type' => ['key' => $typeKey, 'name' => ''],
                    'status' => 'active',
                    'counter' => ['current' => 0, 'target' => $targetCount]
                ]
            ], 201);
        } catch (Exception $e) {
            $pdo->rollBack();
            sendError('فشل إنشاء النشاط: ' . $e->getMessage(), 500);
        }
    }

    // 17. زيادة عداد النشاط الجماعي (تسبيح، ورد): POST /activities/{uuid}/increment
    elseif ($method === 'POST' && preg_match('#^activities/([a-zA-Z0-9\-]+)/increment$#', $path, $m)) {
        $activityUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $st = $pdo->prepare("SELECT id, circle_id, status FROM circle_activities WHERE uuid = ? LIMIT 1");
        $st->execute([$activityUuid]);
        $activity = $st->fetch();
        if (!$activity) sendError('النشاط غير موجود', 404);

        $circleId = (int)$activity['circle_id'];
        $actId = (int)$activity['id'];

        if (!checkCirclePermission($pdo, $circleId, $userId, 'activities.participate')) {
            sendError('ليس لديك صلاحية المشاركة في أنشطة الدائرة', 403);
        }

        $member = getCircleMember($pdo, $circleId, $userId);
        $memberId = (int)$member['id'];

        $idempKey = $input['idempotency_key'] ?? ($headers['X-Idempotency-Key'] ?? null);
        if (empty($idempKey)) $idempKey = md5($activityUuid . '_' . $userId . '_' . time());

        $step = max(1, min((int)($input['step'] ?? 1), 100));

        // منع تكرار الطلب
        $chkReq = $pdo->prepare("SELECT COUNT(*) FROM circle_activity_requests WHERE idempotency_key = ?");
        $chkReq->execute([$idempKey]);
        if ((int)$chkReq->fetchColumn() > 0) {
            $cSt = $pdo->prepare("SELECT current_count, target_count FROM circle_activity_counters WHERE activity_id = ?");
            $cSt->execute([$actId]);
            $counter = $cSt->fetch();
            sendJson([
                'status' => 'success',
                'data' => [
                    'current' => (int)($counter['current_count'] ?? 0),
                    'target' => (int)($counter['target_count'] ?? 0),
                    'already_processed' => true
                ]
            ]);
        }

        $pdo->beginTransaction();
        try {
            $pdo->prepare("INSERT INTO circle_activity_requests (activity_id, member_id, idempotency_key) VALUES (?, ?, ?)")
                ->execute([$actId, $memberId, $idempKey]);

            $pdo->prepare("UPDATE circle_activity_counters SET current_count = current_count + ?, updated_at = CURRENT_TIMESTAMP WHERE activity_id = ?")
                ->execute([$step, $actId]);

            $cSt = $pdo->prepare("SELECT current_count, target_count FROM circle_activity_counters WHERE activity_id = ?");
            $cSt->execute([$actId]);
            $counter = $cSt->fetch();

            $pdo->commit();
            sendJson([
                'status' => 'success',
                'data' => [
                    'current' => (int)($counter['current_count'] ?? 0),
                    'target' => (int)($counter['target_count'] ?? 0),
                    'already_processed' => false
                ]
            ]);
        } catch (Exception $e) {
            $pdo->rollBack();
            sendError('فشل تحديث العداد: ' . $e->getMessage(), 500);
        }
    }

    // 18. قوالب الهمسات: GET /whisper-templates
    elseif (($method === 'GET' && $path === 'whisper-templates') || $action === 'get_whisper_templates') {
        $st = $pdo->query("SELECT id, key, content FROM circle_whisper_templates WHERE is_active = 1");
        sendJson(['status' => 'success', 'data' => $st->fetchAll()]);
    }

    // 19. همسات الدائرة: GET /circles/{uuid}/whispers
    elseif ($method === 'GET' && preg_match('#^circles/([a-zA-Z0-9\-]+)/whispers$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        $member = getCircleMember($pdo, $circleId, $userId);
        if (!$member) sendError('ليس لديك إذن', 403);
        $memberId = (int)$member['id'];

        $st = $pdo->prepare("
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
        $st->execute([$memberId, $circleId, $memberId]);
        $rows = $st->fetchAll();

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
        sendJson(['status' => 'success', 'data' => $whispers]);
    }

    // 20. إرسال همسة: POST /circles/{uuid}/whispers
    elseif ($method === 'POST' && preg_match('#^circles/([a-zA-Z0-9\-]+)/whispers$#', $path, $m)) {
        $circleUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $circleId = resolveCircleId($pdo, $circleUuid);
        if (!$circleId) sendError('الدائرة غير موجودة', 404);

        if (!checkCirclePermission($pdo, $circleId, $userId, 'whispers.send')) {
            sendError('ليس لديك صلاحية إرسال همسات', 403);
        }

        $templateId = (int)($input['template_id'] ?? 0);
        $recUuid = $input['recipient_uuid'] ?? null;

        $tSt = $pdo->prepare("SELECT id, content FROM circle_whisper_templates WHERE id = ? AND is_active = 1");
        $tSt->execute([$templateId]);
        $template = $tSt->fetch();
        if (!$template) sendError('قالب الهمسة غير صالح', 422);

        $member = getCircleMember($pdo, $circleId, $userId);
        $recMemberId = null;
        if ($recUuid) {
            $rmSt = $pdo->prepare("SELECT id FROM circle_members WHERE uuid = ? AND circle_id = ?");
            $rmSt->execute([$recUuid, $circleId]);
            $recMemberId = $rmSt->fetchColumn() ?: null;
        }

        $wUuid = itqanGenerateUuid();
        $insW = $pdo->prepare("INSERT INTO circle_whispers (uuid, circle_id, sender_member_id, recipient_member_id, template_id, status) VALUES (?, ?, ?, ?, ?, 'active')");
        $insW->execute([$wUuid, $circleId, (int)$member['id'], $recMemberId, $templateId]);

        sendJson(['status' => 'success', 'data' => ['uuid' => $wUuid, 'content' => $template['content']]], 201);
    }

    // 21. الرد على همسة: POST /whispers/{uuid}/respond
    elseif ($method === 'POST' && preg_match('#^whispers/([a-zA-Z0-9\-]+)/respond$#', $path, $m)) {
        $whisperUuid = $m[1];
        $user = getAuthUser($pdo, $headers);
        if (!$user) sendError('يلزم تسجيل الدخول', 401);
        $userId = (int)$user['id'];

        $respKey = $input['response_key'] ?? '';
        if (!in_array($respKey, ['completed', 'will_do', 'need_help'])) {
            sendError('خيار الرد غير معتمد', 422);
        }

        $st = $pdo->prepare("SELECT id, circle_id FROM circle_whispers WHERE uuid = ? AND status = 'active' LIMIT 1");
        $st->execute([$whisperUuid]);
        $whisper = $st->fetch();
        if (!$whisper) sendError('الهمسة غير موجودة', 404);

        $circleId = (int)$whisper['circle_id'];
        $member = getCircleMember($pdo, $circleId, $userId);
        if (!$member) sendError('ليس لديك إذن', 403);

        $insR = $pdo->prepare("INSERT INTO circle_whisper_responses (whisper_id, member_id, response_key) VALUES (?, ?, ?)");
        $insR->execute([(int)$whisper['id'], (int)$member['id'], $respKey]);

        sendJson(['status' => 'success', 'data' => ['whisper_uuid' => $whisperUuid, 'response_key' => $respKey]]);
    }

    // REDACTED_GOOGLE_API_KEY
    // مسارات لوحة التحكم الإدارية (Admin Circles API)
    // REDACTED_GOOGLE_API_KEY
    elseif ($method === 'GET' && ($path === 'admin/circles/overview' || $action === 'admin_circles_overview')) {
        $totalCircles = (int)$pdo->query("SELECT COUNT(*) FROM circles WHERE deleted_at IS NULL")->fetchColumn();
        $activeCircles = (int)$pdo->query("SELECT COUNT(*) FROM circles WHERE status = 'active' AND deleted_at IS NULL")->fetchColumn();
        $suspendedCircles = (int)$pdo->query("SELECT COUNT(*) FROM circles WHERE status = 'suspended' AND deleted_at IS NULL")->fetchColumn();
        $totalMemberships = (int)$pdo->query("SELECT COUNT(*) FROM circle_members WHERE status = 'active'")->fetchColumn();
        $totalActivities = (int)$pdo->query("SELECT COUNT(*) FROM circle_activities")->fetchColumn();

        $typeStats = $pdo->query("
            SELECT t.name as type_name, t.key as type_key, COUNT(c.id) as circle_count
            FROM circle_types t
            LEFT JOIN circles c ON t.id = c.type_id AND c.deleted_at IS NULL
            GROUP BY t.id, t.name, t.key
        ")->fetchAll();

        sendJson([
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

    elseif ($method === 'GET' && ($path === 'admin/circles' || $action === 'admin_get_circles')) {
        $st = $pdo->query("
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
        sendJson(['status' => 'success', 'data' => $st->fetchAll()]);
    }

    elseif ($method === 'POST' && preg_match('#^admin/circles/([a-zA-Z0-9\-]+)/status$#', $path, $m)) {
        $circleUuid = $m[1];
        $newStatus = $input['status'] ?? 'active';
        if (!in_array($newStatus, ['active', 'suspended'])) sendError('حالة غير صالحة', 422);

        $pdo->prepare("UPDATE circles SET status = ? WHERE uuid = ?")->execute([$newStatus, $circleUuid]);
        sendJson(['status' => 'success', 'message' => "تم تحديث حالة الدائرة إلى $newStatus"]);
    }

    elseif ($method === 'GET' && ($path === 'admin/circles/logs' || $action === 'admin_get_audit_logs')) {
        $st = $pdo->query("
            SELECT 
                l.id, l.action, l.metadata_json, l.created_at,
                c.name as circle_name, c.uuid as circle_uuid
            FROM circle_audit_logs l
            JOIN circles c ON l.circle_id = c.id
            ORDER BY l.created_at DESC LIMIT 50
        ");
        sendJson(['status' => 'success', 'data' => $st->fetchAll()]);
    }

    // REDACTED_GOOGLE_API_KEY
    // مسارات إتقان السابقة (Legacy Actions: Khatmah, Hifz, Waqf, AI, Contributors)
    // REDACTED_GOOGLE_API_KEY

    // 1. إنشاء ختمة جماعية
    elseif ($action === 'create_khatmah') {
        $name = $input['name'];
        $creator = $input['creator'];
        $members = $input['members'];
        $groupCode = strtoupper(substr(md5(uniqid()), 0, 6));

        $stmt = $pdo->prepare("INSERT INTO khatmahs (name, access_code, creator_name) VALUES (?, ?, ?)");
        $stmt->execute([$name, $groupCode, $creator]);
        $khatmah_id = $pdo->lastInsertId();

        $totalPages = 604;
        $pagesPerPerson = ceil($totalPages / max(1, count($members)));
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
        sendJson(['status' => 'success', 'group_code' => $groupCode, 'members' => $returnedMembers]);
    }

    // 2. الانضمام لختمة بكود شخصي
    elseif ($action === 'join_by_personal_code') {
        $memberCode = $input['member_code'] ?? '';
        $stmt = $pdo->prepare("SELECT k.id, k.name, m.member_name, m.start_page, m.end_page FROM khatmah_members m JOIN khatmahs k ON m.khatmah_id = k.id WHERE m.member_code = ?");
        $stmt->execute([$memberCode]);
        $memberData = $stmt->fetch();
        if (!$memberData) sendError('الكود الشخصي غير صحيح', 404);
        sendJson(['status' => 'success', 'data' => $memberData]);
    }

    // 3. إنشاء تحدي حفظ
    elseif ($action === 'create_hifz') {
        $name = $input['name'];
        $creator = $input['creator'];
        $members = $input['members'];
        $surahs = $input['surahs'];

        $stmt = $pdo->prepare("INSERT INTO hifz_challenges (name, creator_name) VALUES (?, ?)");
        $stmt->execute([$name, $creator]);
        $challenge_id = $pdo->lastInsertId();

        $stmtMember = $pdo->prepare("INSERT INTO hifz_members (challenge_id, member_name, member_code, assigned_surah) VALUES (?, ?, ?, ?)");
        $returnedMembers = [];
        $surahsPerPerson = ceil(count($surahs) / max(1, count($members)));

        foreach ($members as $index => $memberName) {
            $assigned = implode(', ', array_slice($surahs, $index * $surahsPerPerson, $surahsPerPerson));
            $personalCode = 'H-' . strtoupper(substr(md5(uniqid($memberName, true)), 0, 5));
            $stmtMember->execute([$challenge_id, $memberName, $personalCode, $assigned]);
            $returnedMembers[] = ['name' => $memberName, 'assigned_surah' => $assigned, 'code' => $personalCode];
        }
        sendJson(['status' => 'success', 'members' => $returnedMembers]);
    }

    // 4. الانضمام لتحدي حفظ بكود شخصي
    elseif ($action === 'join_hifz_by_code') {
        $memberCode = $input['member_code'] ?? '';
        $stmt = $pdo->prepare("SELECT c.id, c.name, m.member_name, m.assigned_surah FROM hifz_members m JOIN hifz_challenges c ON m.challenge_id = c.id WHERE m.member_code = ?");
        $stmt->execute([$memberCode]);
        $memberData = $stmt->fetch();
        if (!$memberData) sendError('كود الحفظ غير صحيح', 404);
        sendJson(['status' => 'success', 'data' => $memberData]);
    }

    // 5. ميزة الذكاء الاصطناعي
    elseif ($action === 'ask_ai') {
        $prompt = $input['prompt'] ?? '';
        if (empty($prompt)) sendError('السؤال فارغ', 422);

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
        if (isset($result['error'])) sendError('API Error: ' . $result['error']['message'], 500);
        $aiText = $result['candidates'][0]['content']['parts'][0]['text'] ?? 'عذراً، لم أتمكن من الإجابة حالياً.';
        sendJson(['status' => 'success', 'answer' => $aiText]);
    }

    // 6. إحصائيات الوقف والصدقة الجارية
    elseif ($action === 'get_waqf_stats') {
        $stmt = $pdo->prepare("SELECT * FROM waqf_stats WHERE user_id = 'user_1'");
        $stmt->execute();
        $stats = $stmt->fetch();
        sendJson(['status' => 'success', 'data' => $stats]);
    }

    // 7. تحديث إحصائيات الوقف
    elseif ($action === 'add_waqf_activity') {
        $type = $input['type'] ?? '';
        $field = '';
        if ($type == 'ayah') $field = 'ayahs_read';
        if ($type == 'tasbih') $field = 'tasbih_count';
        if ($type == 'khatmah') $field = 'khatmahs_completed';

        if ($field) {
            $pdo->exec("UPDATE waqf_stats SET $field = $field + 1 WHERE user_id = 'user_1'");
        }
        sendJson(['status' => 'success']);
    }

    // 8. التحقق من كود الإحالة
    elseif ($action === 'verify_referral_code' || ($method === 'POST' && $path === 'referral/verify')) {
        $code = strtoupper(trim($input['code'] ?? ''));
        $currentUserId = $input['user_id'] ?? null;
        if (empty($code)) sendError('يرجى إدخال الكود', 422);

        $st = $pdo->prepare("SELECT id, name FROM app_users WHERE referral_code = ?");
        $st->execute([$code]);
        $owner = $st->fetch();
        if (!$owner) sendError('كود الإحالة غير صحيح أو غير موجود', 404);
        if ($currentUserId && $owner['id'] == $currentUserId) sendError('لا يمكنك استخدام كود الإحالة الخاص بك', 422);

        sendJson(['status' => 'success', 'valid' => true, 'owner_name' => $owner['name']]);
    }

    // 9. إحصائيات الإحالة
    elseif ($action === 'get_referral_stats' || ($method === 'GET' && $path === 'referral/stats')) {
        $userId = $input['user_id'] ?? ($_GET['user_id'] ?? null);
        if (!$userId) {
            $u = getAuthUser($pdo, $headers);
            $userId = $u ? $u['id'] : null;
        }
        if (!$userId) sendError('معرف المستخدم مطلوب', 422);

        $stU = $pdo->prepare("SELECT referral_code, points FROM app_users WHERE id = ?");
        $stU->execute([$userId]);
        $uData = $stU->fetch();

        $stC = $pdo->prepare("SELECT COUNT(*) as ref_count, COALESCE(SUM(reward_points), 0) as total_earned FROM user_referrals WHERE referrer_user_id = ?");
        $stC->execute([$userId]);
        $stats = $stC->fetch();

        sendJson([
            'status' => 'success',
            'referral_code' => $uData['referral_code'] ?? '',
            'referral_count' => (int)($stats['ref_count'] ?? 0),
            'points_earned' => (int)($stats['total_earned'] ?? 0),
            'total_points' => (int)($uData['points'] ?? 0)
        ]);
    }

    // 10. المساهمون
    elseif ($action === 'get_contributors') {
        $stmt = $pdo->query("
            SELECT c.name, c.country, c.amount, c.currency, c.message, c.is_anonymous, c.show_amount, 
                   t.name as tier_name, t.color_hex, t.icon_name 
            FROM contributors c 
            JOIN contributor_tiers t ON c.tier_id = t.id 
            WHERE c.status = 'approved' 
            ORDER BY t.min_amount DESC, c.created_at DESC
        ");
        $contributors = $stmt->fetchAll();
        foreach ($contributors as &$c) {
            if ($c['is_anonymous']) $c['name'] = 'فاعل خير';
        }
        sendJson(['status' => 'success', 'data' => $contributors]);
    }

    elseif ($action === 'register_contributor') {
        $name = $input['name'] ?? 'فاعل خير';
        $country = $input['country'] ?? '';
        $amount = $input['amount'] ?? 0;
        $message = $input['message'] ?? '';
        $show_amount = !empty($input['show_amount']) ? 1 : 0;
        $is_anonymous = !empty($input['is_anonymous']) ? 1 : 0;

        $st = $pdo->prepare("SELECT id FROM contributor_tiers WHERE min_amount <= ? ORDER BY min_amount DESC LIMIT 1");
        $st->execute([$amount]);
        $tier = $st->fetch();
        $tier_id = $tier ? $tier['id'] : 4;

        $stmt = $pdo->prepare("INSERT INTO contributors (name, country, amount, message, show_amount, is_anonymous, tier_id) VALUES (?, ?, ?, ?, ?, ?, ?)");
        $stmt->execute([$name, $country, $amount, $message, $show_amount, $is_anonymous, $tier_id]);
        sendJson(['status' => 'success', 'message' => 'تم استلام طلبك، شكراً لك!']);
    }

    // مسار افتراضي عند عدم التطابق
    else {
        sendJson([
            'status' => 'success',
            'system' => 'Itqan Unified Circles Gateway',
            'version' => '2.0.0',
            'message' => 'خادم واجهات إتقان الموحدة يعمل بكفاءة وجاهز لاستقبال الطلبات',
            'timestamp' => date('Y-m-d H:i:s'),
            'path' => $path,
            'action' => $action
        ]);
    }

} catch (Exception $e) {
    sendError($e->getMessage(), 500);
}
