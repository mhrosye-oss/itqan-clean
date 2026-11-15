<?php
/**
 * Itqan Unified Circles - Web Admin Dashboard (لوحة إدارة منظومة دوائر إتقان الموحدة)
 * لوحة تحكم إدارية شاملة ومستقلة تعمل مباشرة عبر الاستضافة و cPanel
 */

session_start();

// كلمة مرور المشرف الافتراضية
define('ADMIN_PASSWORD', 'itqan@admin2026');

// معالجة تسجيل الخروج
if (isset($_GET['logout'])) {
    unset($_SESSION['itqan_admin_authenticated']);
    header('Location: admin.php');
    exit();
}

// معالجة تسجيل الدخول
$loginError = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['login_action'])) {
    $enteredPassword = $_POST['admin_password'] ?? '';
    if ($enteredPassword === ADMIN_PASSWORD) {
        $_SESSION['itqan_admin_authenticated'] = true;
        header('Location: admin.php');
        exit();
    } else {
        $loginError = 'كلمة المرور غير صحيحة، يرجى المحاولة مجدداً.';
    }
}

$isAuthenticated = !empty($_SESSION['itqan_admin_authenticated']);

// الاتصال بقاعدة البيانات
$host = '127.0.0.1';
$dbname = 'u581192920_Itqan1';
$username = 'u581192920_Itqan1';
$password = 'Alanesi@1';
$pdo = null;
$dbError = '';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    try {
        $pdo = new PDO("sqlite:" . __DIR__ . '/itqan_local.sqlite');
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    } catch (PDOException $e2) {
        $dbError = 'تعذر الاتصال بقاعدة البيانات: ' . $e2->getMessage();
    }
}

// معالجة إجراءات المشرف (تغيير حالة دائرة)
$actionMessage = '';
if ($isAuthenticated && $pdo && $_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['toggle_circle_status'])) {
    $circleUuid = $_POST['circle_uuid'] ?? '';
    $newStatus = $_POST['new_status'] ?? 'active';
    if (in_array($newStatus, ['active', 'suspended']) && !empty($circleUuid)) {
        $st = $pdo->prepare("UPDATE circles SET status = ? WHERE uuid = ?");
        $st->execute([$newStatus, $circleUuid]);
        $actionMessage = "تم تحديث حالة الدائرة بنجاح إلى: " . ($newStatus === 'active' ? 'نشطة' : 'معلقة');
    }
}

// جلب الإحصائيات إذا كان مسجلاً للدخول
$stats = [
    'total_circles' => 0,
    'active_circles' => 0,
    'suspended_circles' => 0,
    'total_memberships' => 0,
    'total_activities' => 0,
    'type_distribution' => []
];
$circlesList = [];
$auditLogs = [];

if ($isAuthenticated && $pdo) {
    try {
        $stats['total_circles'] = (int)$pdo->query("SELECT COUNT(*) FROM circles WHERE deleted_at IS NULL")->fetchColumn();
        $stats['active_circles'] = (int)$pdo->query("SELECT COUNT(*) FROM circles WHERE status = 'active' AND deleted_at IS NULL")->fetchColumn();
        $stats['suspended_circles'] = (int)$pdo->query("SELECT COUNT(*) FROM circles WHERE status = 'suspended' AND deleted_at IS NULL")->fetchColumn();
        $stats['total_memberships'] = (int)$pdo->query("SELECT COUNT(*) FROM circle_members WHERE status = 'active'")->fetchColumn();
        $stats['total_activities'] = (int)$pdo->query("SELECT COUNT(*) FROM circle_activities")->fetchColumn();

        $stats['type_distribution'] = $pdo->query("
            SELECT t.name as type_name, t.key as type_key, COUNT(c.id) as circle_count
            FROM circle_types t
            LEFT JOIN circles c ON t.id = c.type_id AND c.deleted_at IS NULL
            GROUP BY t.id, t.name, t.key
        ")->fetchAll();

        // جلب قائمة الدوائر مع التصفية
        $filterType = $_GET['type'] ?? 'all';
        $filterStatus = $_GET['status'] ?? 'all';
        $searchQuery = trim($_GET['q'] ?? '');

        $sql = "
            SELECT 
                c.uuid, c.name, c.status, c.privacy_mode, c.created_at,
                t.name as type_name, t.key as type_key,
                u.name as owner_name, u.email as owner_email,
                (SELECT COUNT(*) FROM circle_members cm WHERE cm.circle_id = c.id AND cm.status = 'active') as members_count,
                (SELECT COUNT(*) FROM circle_activities ca WHERE ca.circle_id = c.id AND ca.status = 'active') as activities_count
            FROM circles c
            JOIN circle_types t ON c.type_id = t.id
            JOIN app_users u ON c.owner_id = u.id
            WHERE c.deleted_at IS NULL
        ";
        $params = [];
        if ($filterType !== 'all') {
            $sql .= " AND t.key = ?";
            $params[] = $filterType;
        }
        if ($filterStatus !== 'all') {
            $sql .= " AND c.status = ?";
            $params[] = $filterStatus;
        }
        if (!empty($searchQuery)) {
            $sql .= " AND (c.name LIKE ? OR c.uuid LIKE ? OR u.name LIKE ?)";
            $params[] = "%$searchQuery%";
            $params[] = "%$searchQuery%";
            $params[] = "%$searchQuery%";
        }
        $sql .= " ORDER BY c.created_at DESC LIMIT 100";

        $stCircles = $pdo->prepare($sql);
        $stCircles->execute($params);
        $circlesList = $stCircles->fetchAll();

        // جلب سجل الأحداث
        $stLogs = $pdo->query("
            SELECT 
                l.id, l.action, l.metadata_json, l.created_at,
                c.name as circle_name, c.uuid as circle_uuid
            FROM circle_audit_logs l
            JOIN circles c ON l.circle_id = c.id
            ORDER BY l.created_at DESC LIMIT 50
        ");
        $auditLogs = $stLogs->fetchAll();

    } catch (Exception $ignored) {}
}
?>
<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>لوحة إدارة منظومة دوائر إتقان</title>
    <link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@400;500;700;800&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #1e3a8a;
            --primary-light: #3b82f6;
            --accent: #10b981;
            --warning: #f59e0b;
            --danger: #ef4444;
            --bg-main: #f8fafc;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --radius: 12px;
            --shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
        }
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Tajawal', sans-serif; }
        body { background-color: var(--bg-main); color: var(--text-main); min-height: 100vh; display: flex; flex-direction: column; }
        header { background: linear-gradient(135deg, #1e3a8a, #0f172a); color: white; padding: 1.25rem 2rem; box-shadow: var(--shadow); display: flex; justify-content: space-between; align-items: center; }
        .logo-box { display: flex; align-items: center; gap: 0.75rem; }
        .logo-badge { background: #10b981; color: white; padding: 4px 10px; border-radius: 20px; font-size: 0.8rem; font-weight: bold; }
        .container { max-width: 1280px; width: 100%; margin: 2rem auto; padding: 0 1.5rem; flex: 1; }
        .card { background: var(--card-bg); border-radius: var(--radius); box-shadow: var(--shadow); border: 1px solid var(--border-color); padding: 1.5rem; margin-bottom: 1.5rem; }
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; margin-bottom: 1.5rem; }
        .stat-card { background: white; border-radius: var(--radius); border: 1px solid var(--border-color); padding: 1.25rem; display: flex; flex-direction: column; gap: 0.5rem; border-top: 4px solid var(--primary-light); }
        .stat-card.green { border-top-color: var(--accent); }
        .stat-card.yellow { border-top-color: var(--warning); }
        .stat-card.red { border-top-color: var(--danger); }
        .stat-val { font-size: 2rem; font-weight: 800; color: var(--text-main); }
        .stat-label { font-size: 0.9rem; color: var(--text-muted); font-weight: 500; }
        .btn { padding: 0.6rem 1.25rem; border-radius: 8px; font-weight: 600; cursor: pointer; border: none; text-decoration: none; display: inline-flex; align-items: center; gap: 0.4rem; transition: 0.2s; font-size: 0.9rem; }
        .btn-primary { background: var(--primary); color: white; }
        .btn-primary:hover { background: #172554; }
        .btn-danger { background: var(--danger); color: white; }
        .btn-success { background: var(--accent); color: white; }
        .btn-outline { background: transparent; border: 1px solid var(--border-color); color: var(--text-main); }
        .btn-sm { padding: 0.35rem 0.75rem; font-size: 0.8rem; }
        .badge { padding: 4px 8px; border-radius: 6px; font-size: 0.8rem; font-weight: 600; display: inline-block; }
        .badge-active { background: #dcfce7; color: #166534; }
        .badge-suspended { background: #fee2e2; color: #991b1b; }
        .badge-family { background: #e0f2fe; color: #0369a1; }
        .badge-classroom { background: #fef3c7; color: #92400e; }
        .badge-study { background: #f3e8ff; color: #6b21a8; }
        .badge-goodness { background: #d1fae5; color: #065f46; }
        .badge-companions { background: #ffedd5; color: #9a3412; }
        table { width: 100%; border-collapse: collapse; margin-top: 1rem; text-align: right; }
        th, td { padding: 0.85rem 1rem; border-bottom: 1px solid var(--border-color); font-size: 0.9rem; }
        th { background: #f1f5f9; color: var(--text-muted); font-weight: 600; }
        tr:hover td { background: #f8fafc; }
        .table-responsive { overflow-x: auto; }
        .filter-bar { display: flex; flex-wrap: wrap; gap: 1rem; align-items: center; margin-bottom: 1.25rem; }
        .input-control { padding: 0.6rem 0.9rem; border: 1px solid var(--border-color); border-radius: 8px; font-size: 0.9rem; outline: none; }
        .tabs { display: flex; gap: 0.5rem; border-bottom: 2px solid var(--border-color); margin-bottom: 1.5rem; }
        .tab { padding: 0.75rem 1.25rem; font-weight: 600; cursor: pointer; border-bottom: 3px solid transparent; color: var(--text-muted); text-decoration: none; }
        .tab.active { color: var(--primary); border-bottom-color: var(--primary); }
        .alert { padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem; font-size: 0.95rem; }
        .alert-success { background: #dcfce7; color: #166534; border: 1px solid #bbf7d0; }
        .alert-error { background: #fee2e2; color: #991b1b; border: 1px solid #fecaca; }
        .login-wrap { max-width: 420px; margin: 5rem auto; width: 100%; padding: 0 1rem; }
        footer { text-align: center; padding: 1.5rem; color: var(--text-muted); font-size: 0.85rem; border-top: 1px solid var(--border-color); margin-top: auto; }
    </style>
</head>
<body>

<header>
    <div class="logo-box">
        <h2 style="font-size: 1.4rem; font-weight: 800;">دوائر إتقان الموحدة</h2>
        <span class="logo-badge">لوحة التحكم 2.0</span>
    </div>
    <?php if ($isAuthenticated): ?>
        <div style="display: flex; align-items: center; gap: 1rem;">
            <span style="font-size: 0.9rem; opacity: 0.9;">مرحباً، مشرف المنظومة</span>
            <a href="?logout=1" class="btn btn-outline" style="color: white; border-color: rgba(255,255,255,0.3);">تسجيل الخروج</a>
        </div>
    <?php endif; ?>
</header>

<div class="container">

    <?php if (!$isAuthenticated): ?>
        <!-- شاشة تسجيل دخول المشرف -->
        <div class="login-wrap">
            <div class="card" style="text-align: center;">
                <div style="font-size: 3rem; margin-bottom: 1rem;">🛡️</div>
                <h3 style="margin-bottom: 0.5rem; font-weight: 700;">تسجيل دخول الإدارة</h3>
                <p style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 1.5rem;">منظومة دوائر إتقان (Itqan Unified Circles)</p>

                <?php if (!empty($loginError)): ?>
                    <div class="alert alert-error"><?= htmlspecialchars($loginError) ?></div>
                <?php endif; ?>

                <form method="POST">
                    <input type="hidden" name="login_action" value="1">
                    <div style="margin-bottom: 1.25rem; text-align: right;">
                        <label style="display: block; font-size: 0.85rem; font-weight: 600; margin-bottom: 0.4rem;">كلمة مرور المشرف</label>
                        <input type="password" name="admin_password" required class="input-control" style="width: 100%;" placeholder="أدخل كلمة المرور...">
                    </div>
                    <button type="submit" class="btn btn-primary" style="width: 100%; justify-content: center; padding: 0.75rem;">دخول لوحة الإدارة</button>
                </form>
            </div>
        </div>

    <?php else: ?>
        <!-- المحتوى الرئيسي للمشرف -->

        <?php if (!empty($actionMessage)): ?>
            <div class="alert alert-success"><?= htmlspecialchars($actionMessage) ?></div>
        <?php endif; ?>

        <?php if (!empty($dbError)): ?>
            <div class="alert alert-error"><?= htmlspecialchars($dbError) ?></div>
        <?php endif; ?>

        <!-- بطاقات الإحصائيات السريعة -->
        <div class="stats-grid">
            <div class="stat-card">
                <span class="stat-label">إجمالي الدوائر المنشأة</span>
                <span class="stat-val"><?= number_format($stats['total_circles']) ?></span>
            </div>
            <div class="stat-card green">
                <span class="stat-label">الدوائر النشطة</span>
                <span class="stat-val"><?= number_format($stats['active_circles']) ?></span>
            </div>
            <div class="stat-card yellow">
                <span class="stat-label">الدوائر المعلقة</span>
                <span class="stat-val"><?= number_format($stats['suspended_circles']) ?></span>
            </div>
            <div class="stat-card">
                <span class="stat-label">إجمالي العضويات الفعالة</span>
                <span class="stat-val"><?= number_format($stats['total_memberships']) ?></span>
            </div>
            <div class="stat-card green">
                <span class="stat-label">الأنشطة التشاركية المنفذة</span>
                <span class="stat-val"><?= number_format($stats['total_activities']) ?></span>
            </div>
        </div>

        <!-- التبويبات -->
        <?php $currentTab = $_GET['tab'] ?? 'circles'; ?>
        <div class="tabs">
            <a href="?tab=circles" class="tab <?= $currentTab === 'circles' ? 'active' : '' ?>">إدارة الدوائر</a>
            <a href="?tab=distribution" class="tab <?= $currentTab === 'distribution' ? 'active' : '' ?>">توزيع الأنواع والتصنيفات</a>
            <a href="?tab=logs" class="tab <?= $currentTab === 'logs' ? 'active' : '' ?>">السجل الأمني والإداري</a>
        </div>

        <?php if ($currentTab === 'circles'): ?>
            <!-- جدول الدوائر -->
            <div class="card">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                    <h3 style="font-weight: 700;">قائمة الدوائر المسجلة في إتقان</h3>
                    <span style="font-size: 0.85rem; color: var(--text-muted);">عرض أحدث الدوائر</span>
                </div>

                <!-- شريط التصفية والبحث -->
                <form method="GET" class="filter-bar">
                    <input type="hidden" name="tab" value="circles">
                    <input type="text" name="q" class="input-control" placeholder="بحث بالاسم أو الكود..." value="<?= htmlspecialchars($_GET['q'] ?? '') ?>">
                    
                    <select name="type" class="input-control">
                        <option value="all">كافة الأنواع</option>
                        <option value="family" <?= ($_GET['type'] ?? '') === 'family' ? 'selected' : '' ?>>العائلة</option>
                        <option value="classroom" <?= ($_GET['type'] ?? '') === 'classroom' ? 'selected' : '' ?>>الفصل التعليمي</option>
                        <option value="study_circle" <?= ($_GET['type'] ?? '') === 'study_circle' ? 'selected' : '' ?>>حلقة العلم</option>
                        <option value="goodness" <?= ($_GET['type'] ?? '') === 'goodness' ? 'selected' : '' ?>>مجموعة الخير</option>
                        <option value="companions" <?= ($_GET['type'] ?? '') === 'companions' ? 'selected' : '' ?>>دائرة الرفقة</option>
                    </select>

                    <select name="status" class="input-control">
                        <option value="all">كافة الحالات</option>
                        <option value="active" <?= ($_GET['status'] ?? '') === 'active' ? 'selected' : '' ?>>نشطة فقط</option>
                        <option value="suspended" <?= ($_GET['status'] ?? '') === 'suspended' ? 'selected' : '' ?>>معلقة فقط</option>
                    </select>

                    <button type="submit" class="btn btn-primary btn-sm">تصفية</button>
                    <a href="?tab=circles" class="btn btn-outline btn-sm">إعادة ضبط</a>
                </form>

                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>اسم الدائرة</th>
                                <th>النوع</th>
                                <th>القائد / المنشئ</th>
                                <th>الأعضاء</th>
                                <th>الأنشطة</th>
                                <th>الخصوصية</th>
                                <th>تاريخ الإنشاء</th>
                                <th>الحالة</th>
                                <th>الإجراء الإداري</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if (empty($circlesList)): ?>
                                <tr>
                                    <td colspan="9" style="text-align: center; padding: 2rem; color: var(--text-muted);">لا توجد دوائر مطابقة لمعايير البحث</td>
                                </tr>
                            <?php else: ?>
                                <?php foreach ($circlesList as $c): ?>
                                    <tr>
                                        <td>
                                            <div style="font-weight: 700;"><?= htmlspecialchars($c['name']) ?></div>
                                            <div style="font-size: 0.75rem; color: var(--text-muted); font-family: monospace;"><?= $c['uuid'] ?></div>
                                        </td>
                                        <td>
                                            <span class="badge badge-<?= $c['type_key'] ?>">
                                                <?= htmlspecialchars($c['type_name']) ?>
                                            </span>
                                        </td>
                                        <td>
                                            <div><?= htmlspecialchars($c['owner_name']) ?></div>
                                            <div style="font-size: 0.75rem; color: var(--text-muted);"><?= htmlspecialchars($c['owner_email']) ?></div>
                                        </td>
                                        <td style="font-weight: 700;"><?= (int)$c['members_count'] ?></td>
                                        <td><?= (int)$c['activities_count'] ?></td>
                                        <td>
                                            <span style="font-size: 0.8rem;"><?= $c['privacy_mode'] === 'private' ? 'خاصة' : 'دعوة فقط' ?></span>
                                        </td>
                                        <td style="font-size: 0.8rem; color: var(--text-muted);"><?= substr($c['created_at'], 0, 10) ?></td>
                                        <td>
                                            <?php if ($c['status'] === 'active'): ?>
                                                <span class="badge badge-active">نشطة</span>
                                            <?php else: ?>
                                                <span class="badge badge-suspended">معلقة</span>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <form method="POST" style="display: inline;">
                                                <input type="hidden" name="toggle_circle_status" value="1">
                                                <input type="hidden" name="circle_uuid" value="<?= $c['uuid'] ?>">
                                                <?php if ($c['status'] === 'active'): ?>
                                                    <input type="hidden" name="new_status" value="suspended">
                                                    <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('هل أنت متأكد من تعليق هذه الدائرة؟ لن يتمكن الأعضاء من التفاعل حتى إعادة تفعيلها.');">تعليق</button>
                                                <?php else: ?>
                                                    <input type="hidden" name="new_status" value="active">
                                                    <button type="submit" class="btn btn-success btn-sm">إعادة تفعيل</button>
                                                <?php endif; ?>
                                            </form>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>

        <?php elseif ($currentTab === 'distribution'): ?>
            <!-- توزيع أنواع الدوائر والقوالب المعتمدة -->
            <div class="card">
                <h3 style="font-weight: 700; margin-bottom: 1rem;">توزيع الدوائر حسب النوع والقالب المعتمد</h3>
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>نوع الدائرة</th>
                                <th>المفتاح التقني</th>
                                <th>عدد الدوائر المنشأة</th>
                                <th>نسبة التمثيل</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php 
                            $total = max(1, $stats['total_circles']);
                            foreach ($stats['type_distribution'] as $td): 
                                $pct = round(($td['circle_count'] / $total) * 100, 1);
                            ?>
                                <tr>
                                    <td style="font-weight: 700;"><?= htmlspecialchars($td['type_name']) ?></td>
                                    <td style="font-family: monospace; color: var(--text-muted);"><?= htmlspecialchars($td['type_key']) ?></td>
                                    <td style="font-weight: 700;"><?= number_format($td['circle_count']) ?></td>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 0.5rem;">
                                            <div style="flex: 1; height: 8px; background: #e2e8f0; border-radius: 4px; overflow: hidden;">
                                                <div style="width: <?= $pct ?>%; height: 100%; background: var(--primary);"></div>
                                            </div>
                                            <span style="font-size: 0.85rem; font-weight: 600;"><?= $pct ?>%</span>
                                        </div>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>

        <?php elseif ($currentTab === 'logs'): ?>
            <!-- سجل الأحداث الإدارية والأمنية -->
            <div class="card">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                    <h3 style="font-weight: 700;">سجل العمليات الإدارية والأمنية</h3>
                    <span style="font-size: 0.85rem; color: var(--text-muted);">سجل غير قابل للتعديل للحفاظ على أمان المنظومة</span>
                </div>
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>العملية (Action)</th>
                                <th>الدائرة المعنية</th>
                                <th>البيانات الوصفية</th>
                                <th>التاريخ والتوقيت</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if (empty($auditLogs)): ?>
                                <tr>
                                    <td colspan="5" style="text-align: center; padding: 2rem; color: var(--text-muted);">لا توجد سجلات حالياً</td>
                                </tr>
                            <?php else: ?>
                                <?php foreach ($auditLogs as $l): ?>
                                    <tr>
                                        <td><?= $l['id'] ?></td>
                                        <td>
                                            <code style="background: #f1f5f9; padding: 2px 6px; border-radius: 4px; font-weight: 600;"><?= htmlspecialchars($l['action']) ?></code>
                                        </td>
                                        <td>
                                            <div style="font-weight: 600;"><?= htmlspecialchars($l['circle_name']) ?></div>
                                            <div style="font-size: 0.75rem; color: var(--text-muted); font-family: monospace;"><?= $l['circle_uuid'] ?></div>
                                        </td>
                                        <td style="font-size: 0.8rem; font-family: monospace; max-width: 300px; word-break: break-all;">
                                            <?= htmlspecialchars($l['metadata_json'] ?? '-') ?>
                                        </td>
                                        <td style="font-size: 0.8rem; color: var(--text-muted);"><?= $l['created_at'] ?></td>
                                    </tr>
                                <?php endforeach; ?>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        <?php endif; ?>

    <?php endif; ?>

</div>

<footer>
    منظومة دوائر إتقان الموحدة © <?= date('Y') ?> — تطبيق إتقan
</footer>

</body>
</html>

