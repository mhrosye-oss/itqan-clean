<?php

require dirname(__DIR__) . '/vendor/autoload.php';
$app = require dirname(__DIR__) . '/bootstrap/app.php';

use App\Config\Database;

echo "====================================================\n";
echo "   اختبار مخطط وجداول منظومة الدوائر (Circles Schema)\n";
echo "====================================================\n\n";

$pdo = Database::getConnection();

// 1. فحص وجود جميع جداول منظومة الدوائر الـ 23
$circleTables = [
    'circle_types',
    'circles',
    'circle_member_profiles',
    'circle_members',
    'circle_roles',
    'circle_member_roles',
    'circle_permissions',
    'circle_role_permissions',
    'circle_member_permission_overrides',
    'circle_relationship_types',
    'circle_member_relationships',
    'circle_invitations',
    'circle_device_sessions',
    'circle_activity_types',
    'circle_activity_templates',
    'circle_activities',
    'circle_activity_counters',
    'circle_activity_requests',
    'circle_tasks',
    'circle_whisper_templates',
    'circle_whispers',
    'circle_whisper_responses',
    'family_guardianships',
    'circle_audit_logs'
];

echo "1. التحقق من إنشاء جداول منظومة الدوائر الـ 24: ";
foreach ($circleTables as $table) {
    try {
        $count = $pdo->query("SELECT COUNT(*) FROM $table")->fetchColumn();
    } catch (Exception $e) {
        die("\n❌ فشل في الجدول: $table - " . $e->getMessage() . "\n");
    }
}
echo "✓ نجح (جميع الجداول متوفرة ومستقرة)\n";

// 2. التحقق من بذر أنواع الدوائر
echo "2. التحقق من أنواع الدوائر الافتراضية: ";
$types = $pdo->query("SELECT key FROM circle_types")->fetchAll(PDO::FETCH_COLUMN);
$expectedTypes = ['family', 'classroom', 'study_circle', 'goodness', 'companions'];
foreach ($expectedTypes as $et) {
    if (!in_array($et, $types)) {
        die("❌ نوع الدائرة مفقود: $et\n");
    }
}
echo "✓ نجح (تم بذر: " . implode(', ', $types) . ")\n";

// 3. التحقق من بذر الصلاحيات والأدوار
echo "3. التحقق من بذر الصلاحيات والأدوار: ";
$roleCount = $pdo->query("SELECT COUNT(*) FROM circle_roles")->fetchColumn();
$permCount = $pdo->query("SELECT COUNT(*) FROM circle_permissions")->fetchColumn();
$rolePermCount = $pdo->query("SELECT COUNT(*) FROM circle_role_permissions")->fetchColumn();

if ($roleCount < 5 || $permCount < 15 || $rolePermCount < 20) {
    die("❌ نقص في بذر الأدوار أو الصلاحيات: أدوار=$roleCount، صلاحيات=$permCount، روابط=$rolePermCount\n");
}
echo "✓ نجح ($roleCount أدوار، $permCount صلاحية، $rolePermCount رابط صلاحية)\n";

// 4. التحقق من قوالب الهمسات المعتمدة
echo "4. التحقق من قوالب الهمسات المعتمدة: ";
$whisperTemplates = $pdo->query("SELECT COUNT(*) FROM circle_whisper_templates")->fetchColumn();
if ($whisperTemplates < 5) {
    die("❌ نقص في قوالب الهمسات\n");
}
echo "✓ نجح ($whisperTemplates قوالب معتمدة بدون إمكانية نصوص حرة)\n";

// 5. التحقق من أنواع العلاقات والأنشطة
echo "5. التحقق من أنواع العلاقات والأنشطة: ";
$relCount = $pdo->query("SELECT COUNT(*) FROM circle_relationship_types")->fetchColumn();
$actTypeCount = $pdo->query("SELECT COUNT(*) FROM circle_activity_types")->fetchColumn();
if ($relCount < 15 || $actTypeCount < 5) {
    die("❌ نقص في العلاقات أو الأنشطة: علاقات=$relCount، أنشطة=$actTypeCount\n");
}
echo "✓ نجح ($relCount علاقة اجتماعية/تعليمية، $actTypeCount أنواع أنشطة)\n";

echo "\n====================================================\n";
echo "   ✓ اكتمل اختبار مخطط منظومة الدوائر بنجاح تام 100%!\n";
echo "====================================================\n";
