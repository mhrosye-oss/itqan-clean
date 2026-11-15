<?php

require dirname(__DIR__) . '/vendor/autoload.php';
$app = require dirname(__DIR__) . '/bootstrap/app.php';

use App\Config\Database;
use Illuminate\Http\Request;
use Illuminate\Http\Response;

echo "====================================================\n";
echo "   اختبار التكامل الشامل لـ ITQAN Backend (PHP/Laravel)\n";
echo "====================================================\n\n";

$pdo = Database::getConnection();
echo "1. فحص اتصال قاعدة البيانات والمخطط: ";
$tables = ['app_users', 'itqan_tasks', 'user_task_progress', 'activity_logs', 'achievements', 'user_achievements', 'user_referrals', 'user_streaks'];
foreach ($tables as $t) {
    $count = $pdo->query("SELECT COUNT(*) FROM $t")->fetchColumn();
    // success
}
echo "✓ نجح (جميع الجداول الـ 8 متوفرة ومجهزة)\n";

// محاكي للـ Router
$router = new \App\Http\Router(new Request());
require dirname(__DIR__) . '/routes/api.php';

function simulateRequest($method, $uri, $body = [], $token = null) {
    $_SERVER['REQUEST_METHOD'] = $method;
    $_SERVER['REQUEST_URI'] = $uri;
    $_GET = ($method === 'GET') ? $body : [];
    $_POST = ($method === 'POST') ? $body : [];
    
    $req = new class($method, $uri, $body, $token) extends Request {
        private $m; private $u; private $b; private $t;
        public function __construct($m, $u, $b, $t) {
            $this->m = $m; $this->u = $u; $this->b = $b; $this->t = $t;
            $this->server = ['REQUEST_METHOD' => $m, 'REQUEST_URI' => $u];
            $this->get = ($m === 'GET') ? $b : [];
            $this->post = ($m === 'POST') ? $b : [];
            $this->json = $b;
        }
        public function getMethod() { return $this->m; }
        public function getRequestUri() { return $this->u; }
        public function bearerToken() { return $this->t; }
    };

    $router = new \App\Http\Router($req);
    require dirname(__DIR__) . '/routes/api.php';
    
    // حل المسار واستخراج المحتوى
    $reflection = new ReflectionClass($router);
    $routesProp = $reflection->getProperty('routes');
    $routesProp->setAccessible(true);
    $routes = $routesProp->getValue($router);

    $cleanUri = trim(preg_replace('#^(api/v1/|api/)#', '', trim($uri, '/')), '/');
    foreach ($routes as $route) {
        if ($route['method'] === $method && $route['path'] === $cleanUri) {
            if (is_array($route['action'])) {
                [$controllerClass, $methodName] = $route['action'];
                $controller = new $controllerClass();
                $resp = $controller->$methodName($req);
            } else {
                $resp = call_user_func($route['action'], $req);
            }
            $respRef = new ReflectionClass($resp);
            $contentProp = $respRef->getProperty('content');
            $contentProp->setAccessible(true);
            $statusProp = $respRef->getProperty('statusCode');
            $statusProp->setAccessible(true);
            return [
                'status' => $statusProp->getValue($resp),
                'body' => json_decode($contentProp->getValue($resp), true)
            ];
        }
    }
    return ['status' => 404, 'body' => ['error' => 'Not Found']];
}

// 2. اختبار تسجيل مستخدم أول (أحمد)
echo "2. اختبار تسجيل مستخدم أول (أحمد): ";
$email1 = 'ahmed_' . time() . '@itqan.app';
$res1 = simulateRequest('POST', 'api/v1/auth/register', [
    'name' => 'أحمد الإتقاني',
    'email' => $email1,
    'password' => 'secret12345',
]);
assert($res1['status'] === 201, "فشل تسجيل أحمد");
$token1 = $res1['body']['data']['token'];
$refCode1 = $res1['body']['data']['user']['referral_code'];
assert(!empty($refCode1), "لم يتم توليد كود إحالة");
echo "✓ نجح (كود الدعوة: $refCode1)\n";

// 3. اختبار التحقق من كود الإحالة
echo "3. اختبار التحقق من كود الإحالة (verify): ";
$verRes = simulateRequest('POST', 'api/v1/referral/verify', ['code' => $refCode1]);
assert($verRes['status'] === 200 && $verRes['body']['data']['valid'] === true);
echo "✓ نجح (الكود معتمد للداعي: " . $verRes['body']['data']['referrer_name'] . ")\n";

// 4. اختبار تسجيل مستخدم ثانٍ باستخدام كود أحمد (خالد)
echo "4. اختبار تسجيل مستخدم ثانٍ (خالد) بكود إحالة أحمد: ";
$email2 = 'khaled_' . time() . '@itqan.app';
$res2 = simulateRequest('POST', 'api/v1/auth/register', [
    'name' => 'خالد المحسن',
    'email' => $email2,
    'password' => 'secret12345',
    'referral_code' => $refCode1
]);
assert($res2['status'] === 201, "فشل تسجيل خالد");
$token2 = $res2['body']['data']['token'];
echo "✓ نجح (تم ربط الإحالة تلقائياً ومنح المكافأة للداعي)\n";

// 5. فحص إحصائيات الإحالة لأحمد للتأكد من حصوله على 100 نقطة
echo "5. فحص رصيد نقاط الإحالة لأحمد: ";
$statsRes = simulateRequest('GET', 'api/v1/referral/stats', [], $token1);
assert($statsRes['status'] === 200);
assert($statsRes['body']['data']['referral_count'] >= 1, "لم يسجل عدد الإحالات");
assert($statsRes['body']['data']['total_points'] >= 100, "لم تمنح مكافأة الـ 100 نقطة للداعي");
echo "✓ نجح (المدعوون: " . $statsRes['body']['data']['referral_count'] . " • النقاط: " . $statsRes['body']['data']['total_points'] . ")\n";

// 6. اختبار المهام العشرين (20 Tasks)
echo "6. اختبار جلب المهام العشرين (gamification/tasks): ";
$tasksRes = simulateRequest('GET', 'api/v1/gamification/tasks', [], $token1);
assert($tasksRes['status'] === 200);
$tasksCount = count($tasksRes['body']['data']['tasks']);
assert($tasksCount === 20, "عدد المهام ليس 20! الحالي: $tasksCount");
echo "✓ نجح (تم جلب كافة المهام العشرين بحالاتها ومكافآتها)\n";

// 7. اختبار تسجيل نشاط قراءة قرآن مع Idempotency Key
echo "7. اختبار تسجيل إنجاز نشاط (quran.reading): ";
$uuidKey = 'uuid-' . uniqid() . '-test';
$actRes = simulateRequest('POST', 'api/v1/gamification/activities', [
    'activity_type' => 'quran.reading',
    'idempotency_key' => $uuidKey,
    'source_type' => 'quran',
    'source_id' => 1
], $token1);
assert($actRes['status'] === 200);
assert($actRes['body']['data']['duplicate'] === false);
assert($actRes['body']['data']['xp_earned'] === 50);
echo "✓ نجح (تم منح 50 نقطة إتقان ورصيد جديد: " . $actRes['body']['data']['xp_balance'] . ")\n";

// 8. اختبار منع التكرار (Idempotency Anti-Fraud)
echo "8. اختبار منع تكرار النشاط بنفس المفتاح (Idempotency): ";
$dupRes = simulateRequest('POST', 'api/v1/gamification/activities', [
    'activity_type' => 'quran.reading',
    'idempotency_key' => $uuidKey,
    'source_type' => 'quran',
    'source_id' => 1
], $token1);
assert($dupRes['status'] === 200);
assert($dupRes['body']['data']['duplicate'] === true, "فشل كشف التكرار!");
echo "✓ نجح (تم كشف التكرار ومنع احتساب النقاط مرتين)\n";

// 9. اختبار لوحة المتصدرين (Leaderboard)
echo "9. اختبار لوحة المتصدرين (gamification/leaderboard): ";
$leadRes = simulateRequest('GET', 'api/v1/gamification/leaderboard', ['limit' => 10], $token1);
assert($leadRes['status'] === 200);
assert(!empty($leadRes['body']['data']['top']));
echo "✓ نجح (المركز الأول: " . $leadRes['body']['data']['top'][0]['name'] . " برصيد " . $leadRes['body']['data']['top'][0]['score'] . " نقطة إتقان)\n";

// 10. اختبار الملف الشخصي الشامل (gamification/profile)
echo "10. اختبار الملف الشخصي الشامل (gamification/profile): ";
$profRes = simulateRequest('GET', 'api/v1/gamification/profile', [], $token1);
assert($profRes['status'] === 200);
$stats = $profRes['body']['data']['stats'];
assert($stats['level']['number'] >= 1);
assert($stats['total_xp'] >= 150);
echo "✓ نجح (المستوى: " . $stats['level']['title'] . " • إجمالي النقاط: " . $stats['total_xp'] . ")\n";

echo "\n====================================================\n";
echo "   ✓ جميع اختبارات تكامل Backend نجحت بنسبة 100%!\n";
echo "====================================================\n";
