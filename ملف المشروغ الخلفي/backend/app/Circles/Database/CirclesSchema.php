<?php

namespace App\Circles\Database;

use PDO;

class CirclesSchema {
    public static function initialize(PDO $pdo): void {
        $driver = $pdo->getAttribute(PDO::ATTR_DRIVER_NAME);
        $autoInc = $driver === 'sqlite' ? 'INTEGER PRIMARY KEY AUTOINCREMENT' : 'INT AUTO_INCREMENT PRIMARY KEY';
        $timestampDefault = 'TIMESTAMP DEFAULT CURRENT_TIMESTAMP';

        // 1. جدول أنواع الدوائر circle_types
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

        // 2. جدول الدوائر circles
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

        // 3. جدول ملفات الأعضاء غير المسجلين (مثل الأطفال) circle_member_profiles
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

        // 4. جدول العضويات circle_members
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

        // 5. جدول الأدوار circle_roles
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

        // 6. جدول إسناد الأدوار للعضويات circle_member_roles
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_member_roles (
            id $autoInc,
            circle_member_id INT NOT NULL,
            role_id INT NOT NULL,
            assigned_by INT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        // 7. جدول الصلاحيات circle_permissions
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_permissions (
            id $autoInc,
            key VARCHAR(80) NOT NULL UNIQUE,
            description TEXT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        // 8. جدول ربط الصلاحيات بالأدوار circle_role_permissions
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_role_permissions (
            id $autoInc,
            role_id INT NOT NULL,
            permission_id INT NOT NULL,
            created_at $timestampDefault
        )");

        // 9. جدول استثناءات الصلاحيات الفردية circle_member_permission_overrides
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

        // 10. جدول أنواع العلاقات circle_relationship_types
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_relationship_types (
            id $autoInc,
            circle_type_id INT NULL,
            key VARCHAR(50) NOT NULL,
            name VARCHAR(100) NOT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        // 11. جدول علاقات الأعضاء circle_member_relationships
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_member_relationships (
            id $autoInc,
            circle_member_id INT NOT NULL,
            relationship_type_id INT NOT NULL,
            related_member_id INT NULL,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        // 12. جدول الدعوات والكوبونات المشفرة circle_invitations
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

        // 13. جدول جلسات الأجهزة circle_device_sessions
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

        // 14. جدول أنواع الأنشطة circle_activity_types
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

        // 15. جدول قوالب الأنشطة circle_activity_templates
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

        // 16. جدول الأنشطة circle_activities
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

        // 17. جدول عدادات الأنشطة الجماعية circle_activity_counters
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_activity_counters (
            id $autoInc,
            activity_id INT NOT NULL,
            counter_key VARCHAR(50) DEFAULT 'total',
            current_count BIGINT DEFAULT 0,
            target_count BIGINT DEFAULT 0,
            updated_at $timestampDefault
        )");

        // 18. جدول طلبات المشاركة لمنع التكرار circle_activity_requests
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_activity_requests (
            id $autoInc,
            activity_id INT NOT NULL,
            member_id INT NOT NULL,
            idempotency_key VARCHAR(80) NOT NULL UNIQUE,
            created_at $timestampDefault
        )");

        // 19. جدول مهام الدائرة circle_tasks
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

        // 20. جدول قوالب الهمسات المعتمدة circle_whisper_templates
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_whisper_templates (
            id $autoInc,
            circle_type_id INT NULL,
            key VARCHAR(50) NOT NULL UNIQUE,
            content VARCHAR(255) NOT NULL,
            is_active INT DEFAULT 1,
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        // 21. جدول الهمسات المرسلة circle_whispers (بدون read_at أو is_read حفاظاً على الخصوصية)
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

        // 22. جدول الردود المحددة مسبقاً circle_whisper_responses
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_whisper_responses (
            id $autoInc,
            whisper_id INT NOT NULL,
            member_id INT NOT NULL,
            response_key VARCHAR(50) NOT NULL,
            created_at $timestampDefault
        )");

        // 23. جدول الوصاية الأسرية family_guardianships
        $pdo->exec("CREATE TABLE IF NOT EXISTS family_guardianships (
            id $autoInc,
            circle_id INT NOT NULL,
            guardian_member_id INT NOT NULL,
            ward_member_id INT NOT NULL,
            scope VARCHAR(50) DEFAULT 'full',
            created_at $timestampDefault,
            updated_at $timestampDefault
        )");

        // 24. جدول السجل الإداري والأمني circle_audit_logs
        $pdo->exec("CREATE TABLE IF NOT EXISTS circle_audit_logs (
            id $autoInc,
            circle_id INT NOT NULL,
            actor_member_id INT NULL,
            action VARCHAR(80) NOT NULL,
            metadata_json TEXT NULL,
            created_at $timestampDefault
        )");

        // بذار البيانات الافتراضية
        self::seedDefaults($pdo);
    }

    public static function seedDefaults(PDO $pdo): void {
        // 1. بذر أنواع الدوائر
        $typeCount = $pdo->query("SELECT COUNT(*) FROM circle_types")->fetchColumn();
        if ($typeCount == 0) {
            $types = [
                ['family', 'دائرة العائلة', 'مساحة روحية وأسرية تجمع أفراد الأسرة على الخير والمودة والسكينة'],
                ['classroom', 'فصل تعليمي', 'مساحة تعليمية تجمع المعلم وطلابه في بيئة محفزة وخاصة'],
                ['study_circle', 'حلقة علم', 'حلقات القرآن وتدارس العلم بإشراف الشيوخ والأئمة'],
                ['goodness', 'مجموعة خير', 'تنظيم المبادرات والأنشطة التطوعية وأعمال البر المشتركة'],
                ['companions', 'دائرة الرفقة', 'رفقة صالحة في الورد والمودة دون أعباء إدارية']
            ];
            $stmt = $pdo->prepare("INSERT INTO circle_types (key, name, description) VALUES (?, ?, ?)");
            foreach ($types as $t) {
                $stmt->execute($t);
            }
        }

        // 2. بذر الصلاحيات الأساسية
        $permCount = $pdo->query("SELECT COUNT(*) FROM circle_permissions")->fetchColumn();
        if ($permCount == 0) {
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
            $stmt = $pdo->prepare("INSERT INTO circle_permissions (key, description) VALUES (?, ?)");
            foreach ($permissions as $p) {
                $stmt->execute($p);
            }
        }

        // 3. بذر الأدوار الأساسية
        $roleCount = $pdo->query("SELECT COUNT(*) FROM circle_roles")->fetchColumn();
        if ($roleCount == 0) {
            $roles = [
                [null, 'leader', 'قائد الدائرة', 'مسؤول عن إدارة الدائرة وأعضائها وإعداداتها'],
                [null, 'co_leader', 'مساعد قائد', 'يساعد القائد في إدارة الأنشطة والدعوات بصلاحيات موسعة'],
                [null, 'coordinator', 'منسق', 'مسؤول عن تنظيم نشاط أو وحدة محددة داخل الدائرة'],
                [null, 'member', 'عضو', 'يشارك في أنشطة الدائرة ووردها الجماعي ومحتواها'],
                [null, 'young_member', 'عضو صغير (طفل)', 'تجربة واجهة هادئة وبسيطة محمية تحت وصاية ولي الأمر'],
            ];
            $stmt = $pdo->prepare("INSERT INTO circle_roles (circle_type_id, key, name, description) VALUES (?, ?, ?, ?)");
            foreach ($roles as $r) {
                $stmt->execute($r);
            }

            // ربط الأدوار بالصلاحيات الافتراضية
            self::seedRolePermissions($pdo);
        }

        // 4. بذر أنواع العلاقات
        $relCount = $pdo->query("SELECT COUNT(*) FROM circle_relationship_types")->fetchColumn();
        if ($relCount == 0) {
            $relationships = [
                // العائلة
                ['family', 'father', 'أب'],
                ['family', 'mother', 'أم'],
                ['family', 'son', 'ابن'],
                ['family', 'daughter', 'ابنة'],
                ['family', 'brother', 'أخ'],
                ['family', 'sister', 'أخت'],
                ['family', 'grandfather', 'جد'],
                ['family', 'grandmother', 'جدة'],
                ['family', 'husband', 'زوج'],
                ['family', 'wife', 'زوجة'],
                ['family', 'relative', 'قريب'],
                // الفصل
                ['classroom', 'teacher', 'معلم'],
                ['classroom', 'assistant_teacher', 'مساعد معلم'],
                ['classroom', 'student', 'طالب'],
                // حلقة العلم
                ['study_circle', 'imam', 'إمام'],
                ['study_circle', 'scholar', 'شيخ / عالم'],
                ['study_circle', 'circle_teacher', 'معلم حلقة'],
                ['study_circle', 'student_of_knowledge', 'طالب علم'],
                // الخير
                ['goodness', 'initiative_leader', 'قائد مبادرة'],
                ['goodness', 'coordinator', 'منسق'],
                ['goodness', 'volunteer', 'متطوع'],
                // الرفقة
                ['companions', 'companion', 'رفيق'],
            ];

            // جلب معرّفات أنواع الدوائر
            $typeMap = [];
            $allTypes = $pdo->query("SELECT id, key FROM circle_types")->fetchAll(PDO::FETCH_KEY_PAIR);
            $stmtRel = $pdo->prepare("INSERT INTO circle_relationship_types (circle_type_id, key, name) VALUES (?, ?, ?)");
            foreach ($relationships as $rel) {
                $typeKey = $rel[0];
                $circleTypeId = null;
                foreach ($allTypes as $id => $k) {
                    if ($k === $typeKey) {
                        $circleTypeId = $id;
                        break;
                    }
                }
                $stmtRel->execute([$circleTypeId, $rel[1], $rel[2]]);
            }
        }

        // 5. بذر أنواع وقوالب الأنشطة
        $actTypeCount = $pdo->query("SELECT COUNT(*) FROM circle_activity_types")->fetchColumn();
        if ($actTypeCount == 0) {
            $actTypes = [
                ['tasbeeh', 'المسبحة الجماعية', 'إطلاق تسبيح تشاركي يظهر بتوهج هادئ ويستفيد من مسبحة إتقان دون تكرارها'],
                ['khatmah', 'الختمة التشاركية', 'توزيع أجزاء القرآن على أعضاء الدائرة لبلوغ ختمة مشتركة'],
                ['wird', 'الورد المشترك', 'قراءة ورد محدد في وقت مبارك بتوافق الأعضاء'],
                ['family_garden', 'بستان العائلة', 'عنصر بصري تفاعلي يمثل نمو مرافقة الأسرة للخير'],
                ['initiative', 'مبادرة الخير', 'نشاط تطوعي ومهمة خيرية مشتركة'],
            ];
            $stmtAct = $pdo->prepare("INSERT INTO circle_activity_types (key, name, configuration_schema) VALUES (?, ?, ?)");
            foreach ($actTypes as $a) {
                $stmtAct->execute($a);
            }
        }

        // 6. بذر قوالب الهمسات المعتمدة مسبقاً
        $whisperCount = $pdo->query("SELECT COUNT(*) FROM circle_whisper_templates")->fetchColumn();
        if ($whisperCount == 0) {
            $whispers = [
                ['call_to_god', 'موعدنا مع الله.. صلاة تجمعنا وسكينة تغمرنا'],
                ['wird_reminder', 'لنجعل لنا ورداً يضيء بيتنا ويصل أرواحنا'],
                ['dua_together', 'تذكرونا بصالح الدعاء في هذه الساعة المباركة'],
                ['peace_greeting', 'نسأل الله لنا ولكم السكينة وطمأنينة القلب'],
                ['quran_remembrance', 'آية تدبرناها اليوم.. جعلنا الله وإياكم من أهل القرآن'],
                ['goodness_intent', 'نية خير نجمع عليها قلوبنا اليوم'],
            ];
            $stmtWhisp = $pdo->prepare("INSERT INTO circle_whisper_templates (key, content) VALUES (?, ?)");
            foreach ($whispers as $w) {
                $stmtWhisp->execute($w);
            }
        }
    }

    private static function seedRolePermissions(PDO $pdo): void {
        $roles = $pdo->query("SELECT id, key FROM circle_roles")->fetchAll(PDO::FETCH_KEY_PAIR);
        $permissions = $pdo->query("SELECT id, key FROM circle_permissions")->fetchAll(PDO::FETCH_KEY_PAIR);

        $permKeyToId = array_flip($permissions);
        $roleKeyToId = array_flip($roles);

        $leaderPerms = array_keys($permKeyToId); // القائد يملك الصلاحيات التنظيمية
        $coLeaderPerms = [
            'circle.view', 'members.view', 'members.invite', 'activities.view',
            'activities.create', 'activities.manage', 'activities.participate',
            'tasks.view', 'tasks.create', 'tasks.manage', 'whispers.send',
            'whispers.receive', 'family.garden.view'
        ];
        $coordinatorPerms = [
            'circle.view', 'members.view', 'activities.view', 'activities.create',
            'activities.participate', 'tasks.view', 'tasks.create', 'whispers.send',
            'whispers.receive', 'family.garden.view'
        ];
        $memberPerms = [
            'circle.view', 'members.view', 'activities.view', 'activities.participate',
            'tasks.view', 'whispers.receive', 'family.garden.view'
        ];
        $youngMemberPerms = [
            'circle.view', 'activities.view', 'activities.participate',
            'whispers.receive', 'family.garden.view'
        ];

        $roleMap = [
            'leader' => $leaderPerms,
            'co_leader' => $coLeaderPerms,
            'coordinator' => $coordinatorPerms,
            'member' => $memberPerms,
            'young_member' => $youngMemberPerms,
        ];

        $stmt = $pdo->prepare("INSERT INTO circle_role_permissions (role_id, permission_id) VALUES (?, ?)");
        foreach ($roleMap as $roleKey => $permList) {
            if (!isset($roleKeyToId[$roleKey])) continue;
            $roleId = $roleKeyToId[$roleKey];
            foreach ($permList as $pKey) {
                if (isset($permKeyToId[$pKey])) {
                    $stmt->execute([$roleId, $permKeyToId[$pKey]]);
                }
            }
        }
    }
}
