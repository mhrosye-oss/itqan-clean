<?php
/**
 * Itqan Unified Gateway & Entry Point (مدخل منظومة إتقان الموحدة)
 * Production-ready for cPanel / Apache / Hostinger
 */

$uri = $_SERVER['REQUEST_URI'] ?? '';
$path = parse_url($uri, PHP_URL_PATH) ?? '';

// إذا كان الطلب موجهاً لواجهات برمجة التطبيقات (API)
if (strpos($path, '/api') !== false || isset($_GET['action']) || isset($_GET['path']) || $_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    require_once __DIR__ . '/api.php';
    exit();
}

// توجيه اختياري للمشرف أو عرض صفحة البوابة
if ($path === '/' || $path === '/index.php' || empty($path)) {
    // صفحة الهبوط لمنظومة إتقان الموحدة
    ?>
    <!DOCTYPE html>
    <html lang="ar" dir="rtl">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>منظومة إتقان الموحدة</title>
        <link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@400;600;700;800&display=swap" rel="stylesheet">
        <style>
            * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Tajawal', sans-serif; }
            body { background: #0f172a; color: white; min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 1.5rem; }
            .card { background: #1e293b; border: 1px solid #334155; border-radius: 16px; padding: 2.5rem 2rem; max-width: 540px; width: 100%; text-align: center; box-shadow: 0 10px 25px -5px rgba(0,0,0,0.5); }
            .logo-icon { font-size: 3.5rem; margin-bottom: 1rem; }
            h1 { font-size: 1.8rem; font-weight: 800; margin-bottom: 0.5rem; color: #38bdf8; }
            p { color: #94a3b8; font-size: 0.95rem; line-height: 1.6; margin-bottom: 2rem; }
            .links { display: flex; flex-direction: column; gap: 0.75rem; }
            .btn { display: block; padding: 0.85rem 1.5rem; border-radius: 10px; font-weight: 700; text-decoration: none; transition: 0.2s; font-size: 1rem; }
            .btn-primary { background: #38bdf8; color: #0f172a; }
            .btn-primary:hover { background: #0ea5e9; }
            .btn-secondary { background: #334155; color: white; }
            .btn-secondary:hover { background: #475569; }
            .status-badge { display: inline-flex; align-items: center; gap: 0.5rem; background: rgba(16,185,129,0.15); color: #34d399; padding: 6px 14px; border-radius: 20px; font-size: 0.85rem; font-weight: 600; margin-bottom: 1.5rem; border: 1px solid rgba(16,185,129,0.3); }
            .status-dot { width: 8px; height: 8px; background: #34d399; border-radius: 50%; }
            footer { margin-top: 2rem; font-size: 0.8rem; color: #64748b; }
        </style>
    </head>
    <body>
        <div class="card">
            <div class="logo-icon">✨</div>
            <div class="status-badge">
                <span class="status-dot"></span>
                <span>الخادم ومنظومة الدوائر تعمل بكفاءة</span>
            </div>
            <h1>منظومة دوائر إتقان الموحدة</h1>
            <p>
                بوابة الخادم والواجهات البرمجية الرسمية لتطبيق إتقان (Itqan Unified Circles).
                المنظومة متصلة بقاعدة البيانات ومستعدة لخدمة الدوائر والمستخدمين.
            </p>
            <div class="links">
                <a href="admin.php" class="btn btn-primary">لوحة تحكم إدارة الدوائر (Admin Dashboard)</a>
                <a href="api.php" class="btn btn-secondary">فحص حالة بوابة الـ API (Gateway Status)</a>
            </div>
            <footer>
                منظومة إتقان © <?= date('Y') ?> — الإصدار 2.0 الموحد
            </footer>
        </div>
    </body>
    </html>
    <?php
    exit();
}

// تحويل أي مسار آخر إلى api.php
require_once __DIR__ . '/api.php';
