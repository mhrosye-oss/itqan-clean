<?php

namespace App\Config;

use PDO;
use PDOException;

class Database {
    protected static $pdo;

    public static function getConnection() {
        if (!self::$pdo) {
            $host = getenv('DB_HOST') ?: '127.0.0.1';
            $dbname = getenv('DB_DATABASE') ?: 'u581192920_Itqan1';
            $username = getenv('DB_USERNAME') ?: 'u581192920_Itqan1';
            $password = getenv('DB_PASSWORD') ?: 'Alanesi@1';

            try {
                self::$pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
                self::$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
                self::$pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
            } catch (PDOException $e) {
                // في حال عدم توفر اتصال بالخادم المباشر، ننشئ قاعدة بيانات SQLite مؤقتة في التخزين لاختبار دورة البيانات
                $dbDir = dirname(dirname(__DIR__)) . '/database';
                if (!is_dir($dbDir)) {
                    mkdir($dbDir, 0777, true);
                }
                $sqlitePath = $dbDir . '/itqan_local.sqlite';
                self::$pdo = new PDO("sqlite:$sqlitePath");
                self::$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
                self::$pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
            }

            self::initializeSchema(self::$pdo);
        }
        return self::$pdo;
    }

    public static function initializeSchema(PDO $pdo) {
        $driver = $pdo->getAttribute(PDO::ATTR_DRIVER_NAME);
        $autoInc = $driver === 'sqlite' ? 'INTEGER PRIMARY KEY AUTOINCREMENT' : 'INT AUTO_INCREMENT PRIMARY KEY';

        // 1. جدول المستخدمين
        $pdo->exec("CREATE TABLE IF NOT EXISTS app_users (
            id $autoInc,
            name VARCHAR(100) NOT NULL,
            email VARCHAR(150) NOT NULL UNIQUE,
            password VARCHAR(255) NOT NULL,
            phone VARCHAR(30) NULL,
            referral_code VARCHAR(20) UNIQUE,
            referred_by_code VARCHAR(20) NULL,
            points INT DEFAULT 0,
            coins INT DEFAULT 0,
            level INT DEFAULT 1,
            google_id VARCHAR(100) NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )");

        // 2. جدول رموز الجلسات (Bearer Tokens)
        $pdo->exec("CREATE TABLE IF NOT EXISTS personal_access_tokens (
            id $autoInc,
            user_id INT NOT NULL,
            token VARCHAR(120) NOT NULL UNIQUE,
            last_used_at TIMESTAMP NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )");

        // 3. جدول المهام العشرين
        $pdo->exec("CREATE TABLE IF NOT EXISTS itqan_tasks (
            id $autoInc,
            task_key VARCHAR(50) NOT NULL UNIQUE,
            title VARCHAR(150) NOT NULL,
            description TEXT NOT NULL,
            pillar VARCHAR(50) NOT NULL,
            cadence VARCHAR(20) DEFAULT 'daily',
            target_count INT DEFAULT 1,
            xp_reward INT DEFAULT 30,
            coin_reward INT DEFAULT 5,
            zone_number INT DEFAULT 1
        )");

        // 4. جدول تقدم المستخدم في المهام
        $pdo->exec("CREATE TABLE IF NOT EXISTS user_task_progress (
            id $autoInc,
            user_id INT NOT NULL,
            task_id INT NOT NULL,
            period_key VARCHAR(30) NOT NULL,
            progress_count INT DEFAULT 0,
            is_completed INT DEFAULT 0,
            completed_at TIMESTAMP NULL,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            UNIQUE (user_id, task_id, period_key)
        )");

        // 5. سجل الأنشطة والـ Idempotency Key لمنع التكرار
        $pdo->exec("CREATE TABLE IF NOT EXISTS activity_logs (
            id $autoInc,
            user_id INT NOT NULL,
            idempotency_key VARCHAR(80) NOT NULL UNIQUE,
            activity_type VARCHAR(60) NOT NULL,
            source_type VARCHAR(60) NULL,
            source_id INT NULL,
            xp_earned INT DEFAULT 0,
            coins_earned INT DEFAULT 0,
            metadata_json TEXT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )");

        // 6. جدول الأوسمة والإنجازات
        $pdo->exec("CREATE TABLE IF NOT EXISTS achievements (
            id $autoInc,
            badge_key VARCHAR(50) NOT NULL UNIQUE,
            title VARCHAR(100) NOT NULL,
            description TEXT NOT NULL,
            pillar VARCHAR(50) NOT NULL,
            rarity VARCHAR(20) DEFAULT 'common',
            icon_name VARCHAR(50) NOT NULL,
            required_count INT DEFAULT 1
        )");

        // 7. أوسمة المستخدم المكتسبة
        $pdo->exec("CREATE TABLE IF NOT EXISTS user_achievements (
            id $autoInc,
            user_id INT NOT NULL,
            achievement_id INT NOT NULL,
            earned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
            UNIQUE (user_id, achievement_id)
        )");

        // 8. جدول الإحالات ومكافآت الدعوة
        $pdo->exec("CREATE TABLE IF NOT EXISTS user_referrals (
            id $autoInc,
            referrer_user_id INT NOT NULL,
            referred_user_id INT NOT NULL UNIQUE,
            referral_code VARCHAR(20) NOT NULL,
            reward_points INT DEFAULT 100,
            status VARCHAR(20) DEFAULT 'completed',
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )");

        // 9. سلسلة الاستمرارية
        $pdo->exec("CREATE TABLE IF NOT EXISTS user_streaks (
            user_id INT PRIMARY KEY,
            current_streak INT DEFAULT 1,
            longest_streak INT DEFAULT 1,
            last_active_date DATE NOT NULL,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )");

        // بذر المهام والأوسمة الأساسية إن لم تكن موجودة
        self::seedDefaults($pdo);

        // تهيئة وبذر مخطط منظومة الدوائر الموحدة
        \App\Circles\Database\CirclesSchema::initialize($pdo);
    }

    private static function seedDefaults(PDO $pdo) {
        $count = $pdo->query("SELECT COUNT(*) FROM itqan_tasks")->fetchColumn();
        if ($count == 0) {
            $tasks = [
                ['quran_daily_wird', 'ورد القرآن اليومي', 'قراءة الورد اليومي المحدد ومتابعة صفحات المصحف', 'quran', 'daily', 4, 50, 10, 1],
                ['quran_khatmah_progress', 'رحلة ختم القرآن', 'متابعة التقدم التراكمي في السور والأجزاء لبلوغ الختمة', 'quran', 'weekly', 1, 80, 15, 1],
                ['quran_tadabbur', 'التدبر والتأمل', 'الوقوف عند آيات مباركة وقراءة تفسيرها والتأمل في معانيها', 'quran', 'daily', 1, 40, 8, 1],
                ['quran_continuity', 'الاستمرارية القرآنية', 'المواظبة على فتح المصحف والقراءة دون انقطاع', 'quran', 'weekly', 7, 60, 12, 1],
                ['adhkar_morning', 'أذكار الصباح', 'قراءة أذكار الصباح وإكمال تكراراتها كاملة', 'adhkar', 'daily', 1, 40, 8, 2],
                ['adhkar_evening', 'أذكار المساء', 'قراءة أذكار المساء وحصن المسلم في وقت العصر والمغرب', 'adhkar', 'daily', 1, 40, 8, 2],
                ['adhkar_after_prayer', 'أذكار ما بعد الصلاة', 'ترديد الأذكار والتسبيحات الواردة عقب الصلوات المكتوبة', 'adhkar', 'daily', 5, 30, 6, 2],
                ['tasbih_counter', 'مسبحة الأذكار', 'إنجاز دورة تسبيح تفاعلية مع حفظ الجلسة واستمراريتها', 'adhkar', 'daily', 100, 35, 7, 2],
                ['dua_daily', 'أدعية يومية', 'قراءة الأدعية المأثورة الموثوقة لليوم والليلة', 'dua', 'daily', 3, 30, 6, 3],
                ['dua_tasbih', 'مسبحة الأدعية', 'ترديد الاستغفار وسيد الاستغفار بعداد مسبحة الأدعية', 'dua', 'daily', 70, 35, 7, 3],
                ['dua_occasions', 'أدعية المناسبات والأحوال', 'الاستفادة من أدعية الكرب والمطر والسفر والاستخارة', 'dua', 'daily', 1, 25, 5, 3],
                ['dua_personal', 'الأدعية الشخصية المحفوظة', 'حفظ الأدعية المفضلة والمناجاة الشخصية للرجوع إليها', 'dua', 'weekly', 1, 20, 4, 3],
                ['share_quran_ayah', 'مشاركة القرآن', 'توليد ومشاركة بطاقة قرآنية أنيقة لآية كريمة مع الآخرين', 'share', 'daily', 1, 30, 6, 4],
                ['share_hadith', 'مشاركة الأحاديث النبوية', 'نشر حديث نبوي شريف موثق عبر بطاقة مشاركة احترافية', 'share', 'daily', 1, 30, 6, 4],
                ['share_adhkar_dua', 'مشاركة الأذكار والأدعية', 'مشاركة الذكر والدعاء وتذكير الأهل والأصدقاء بالخير', 'share', 'daily', 1, 25, 5, 4],
                ['share_achievement', 'مشاركة الإنجاز والوسام', 'مشاركة وسامك أو مستواك المحقق في إتقان لتشجيع الصحبة الصالحة', 'share', 'weekly', 1, 35, 7, 4],
                ['daily_smart_challenge', 'التحدي اليومي', 'إنجاز التحدي اليومي المتجدد والمناسب لمستواك في الرحلة', 'core', 'daily', 1, 60, 12, 5],
                ['weekly_goal_challenge', 'التحدي الأسبوعي', 'تحقيق أهداف الأسبوع الإيمانية بتوازن واستمرار', 'core', 'weekly', 7, 120, 25, 5],
                ['streak_continuity', 'سلسلة الاستمرارية', 'المحافظة على الحضور الإيماني اليومي دون انقطاع السلسلة', 'core', 'daily', 3, 70, 15, 5],
                ['invitation_goodness', 'دعوة الخير (كود الإحالة)', 'دعوة صديق للانضمام إلى إتقان باستخدام كود الإحالة الشخصي', 'core', 'weekly', 1, 100, 20, 5],
            ];

            $stmt = $pdo->prepare("INSERT INTO itqan_tasks (task_key, title, description, pillar, cadence, target_count, xp_reward, coin_reward, zone_number) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
            foreach ($tasks as $t) {
                $stmt->execute($t);
            }
        }

        $achCount = $pdo->query("SELECT COUNT(*) FROM achievements")->fetchColumn();
        if ($achCount == 0) {
            $achievements = [
                ['beginning_journey', 'بداية الرحلة', 'أول خطوة في رحاب إتقان', 'core', 'common', 'flag', 1],
                ['regularity_master', 'المواظبة', 'المحافظة على 3 أيام متتالية من العمل الصالح', 'core', 'rare', 'local_fire_department', 3],
                ['quran_companion', 'ورد القرآن', 'إتمام قراءة 10 صفحات من المصحف الشريف', 'quran', 'rare', 'auto_stories', 10],
                ['dhikr_friend', 'رفيق الذكر', 'إنجاز 500 تسبيحة وتهليلة بمسبحة إتقان', 'adhkar', 'rare', 'spa', 500],
                ['dua_seeker', 'صاحب الدعاء', 'المداومة على الأدعية المأثورة في السحر واليوم', 'dua', 'rare', 'favorite', 20],
                ['goodness_spreader', 'ناشر الخير', 'مشاركة 5 بطاقات قرآنية ودعوية مع الأهل والأصدقاء', 'share', 'epic', 'share', 5],
                ['streak_titan', 'الاستمرارية', 'بلوغ 7 أيام متواصلة في سلسلة الاستمرارية', 'core', 'epic', 'military_tech', 7],
                ['stage_conqueror', 'إتمام مرحلة', 'إتمام كافة مهام منطقة واحة القرآن بنجاح', 'quran', 'epic', 'verified', 1],
                ['itqan_pioneer', 'رائد الإتقان', 'دعوة 3 أصدقاء بنجاح عبر كود الإحالة الشخصي', 'core', 'legendary', 'card_giftcard', 3],
            ];

            $stmtAch = $pdo->prepare("INSERT INTO achievements (badge_key, title, description, pillar, rarity, icon_name, required_count) VALUES (?, ?, ?, ?, ?, ?, ?)");
            foreach ($achievements as $a) {
                $stmtAch->execute($a);
            }
        }
    }
}
