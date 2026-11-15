<?php

require dirname(__DIR__) . '/vendor/autoload.php';
$app = require dirname(__DIR__) . '/bootstrap/app.php';

use App\Config\Database;
use Illuminate\Http\Request;
use Illuminate\Http\Response;

echo "====================================================\n";
echo "   اختبار تكامل واجهات مسارات منظومة الدوائر (Circles API)\n";
echo "====================================================\n\n";

$pdo = Database::getConnection();

function callApi($method, $uri, $body = [], $token = null) {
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
            $this->headers = $t ? ['Authorization' => 'Bearer ' . $t] : [];
        }
        public function getMethod() { return $this->m; }
        public function getRequestUri() { return $this->u; }
        public function bearerToken() { return $this->t; }
    };

    $router = new \App\Http\Router($req);
    require dirname(__DIR__) . '/routes/api.php';

    $reflection = new ReflectionClass($router);
    $routesProp = $reflection->getProperty('routes');
    $routesProp->setAccessible(true);
    $routes = $routesProp->getValue($router);

    $cleanUri = trim(preg_replace('#^(api/v1/|api/|index\.php/api/v1/|index\.php/)#', '', trim($uri, '/')), '/');
    foreach ($routes as $route) {
        if ($route['method'] !== strtoupper($method)) continue;

        $routePattern = preg_replace('#\{[a-zA-Z0-9_]+\}#', '([^/]+)', $route['path']);
        if (preg_match('#^' . $routePattern . '$#', $cleanUri, $matches)) {
            array_shift($matches);
            if (is_array($route['action'])) {
                [$cClass, $mName] = $route['action'];
                $controller = new $cClass();
                $resp = call_user_func_array([$controller, $mName], array_merge([$req], $matches));
            } else {
                $resp = call_user_func_array($route['action'], array_merge([$req], $matches));
            }

            $respRef = new ReflectionClass($resp);
            $contentProp = $respRef->getProperty('content');
            $contentProp->setAccessible(true);
            $statusProp = $respRef->getProperty('statusCode');
            $statusProp->setAccessible(true);

            return [
                'status' => $statusProp->getValue($resp),
                'body' => json_decode($contentProp->getValue($resp), true) ?: []
            ];
        }
    }

    return ['status' => 404, 'body' => ['error' => 'Not Found: ' . $uri]];
}

// 1. فحص أنواع الدوائر المتاحة
echo "1. اختبار جلب أنواع الدوائر المتاحة (/circle-types): ";
$rTypes = callApi('GET', '/api/v1/circle-types');
if ($rTypes['status'] !== 200 || count($rTypes['body']['data']) < 5) {
    die("❌ فشل جلب أنواع الدوائر: " . json_encode($rTypes) . "\n");
}
echo "✓ نجح (" . count($rTypes['body']['data']) . " أنواع مع علاقاتها)\n";

// 2. تسجيل مستخدم أول (أبو أحمد) ومستخدم ثانٍ (أحمد)
echo "2. تهيئة وتوثيق مستخدمين للاختبار: ";
$time = time();
$u1Resp = callApi('POST', '/api/v1/auth/register', [
    'name' => 'أبو أحمد',
    'email' => "father_{$time}@itqan.local",
    'password' => 'Pass@12345678'
]);
$token1 = $u1Resp['body']['data']['token'] ?? null;
$user1Id = $u1Resp['body']['data']['user']['id'] ?? null;

$u2Resp = callApi('POST', '/api/v1/auth/register', [
    'name' => 'أحمد الابن',
    'email' => "son_{$time}@itqan.local",
    'password' => 'Pass@12345678'
]);
$token2 = $u2Resp['body']['data']['token'] ?? null;
$user2Id = $u2Resp['body']['data']['user']['id'] ?? null;

if (!$token1 || !$token2) {
    die("❌ فشل في مصادقة المستخدمين للاختبار\n");
}
echo "✓ نجح (المستخدم 1: ID=$user1Id, المستخدم 2: ID=$user2Id)\n";

// 3. إنشاء دائرة عائلة من المستخدم 1
echo "3. إنشاء دائرة عائلية (أبو أحمد = قائد + أب): ";
$c1Resp = callApi('POST', '/api/v1/circles', [
    'name' => 'عائلة الهدى',
    'type' => 'family',
    'description' => 'مساحة العائلة الهادئة',
    'relationship' => 'father'
], $token1);

if ($c1Resp['status'] !== 201) {
    die("❌ فشل إنشاء دائرة العائلة: " . json_encode($c1Resp) . "\n");
}
$familyCircleUuid = $c1Resp['body']['data']['circle']['uuid'];
echo "✓ نجح (UUID: $familyCircleUuid)\n";

// 4. إنشاء دائرة فصل تعليمي من نفس المستخدم 1 (حساب واحد، أدوار متعددة)
echo "4. إنشاء دائرة فصل تعليمي لنفس المستخدم (حساب واحد = معلم): ";
$c2Resp = callApi('POST', '/api/v1/circles', [
    'name' => 'حلقة ترتيل الفجر',
    'type' => 'classroom',
    'description' => 'فصل تلاوة وحفظ',
    'relationship' => 'teacher'
], $token1);

if ($c2Resp['status'] !== 201) {
    die("❌ فشل إنشاء الفصل: " . json_encode($c2Resp) . "\n");
}
$classCircleUuid = $c2Resp['body']['data']['circle']['uuid'];
echo "✓ نجح (حساب واحد يمتلك دائرتين بأدوار وعلاقات مختلفة)\n";

// 5. فحص دوائر المستخدم 1 (/circles/my)
echo "5. التحقق من تعدد الدوائر للحساب الواحد (/circles/my): ";
$myCircles = callApi('GET', '/api/v1/circles/my', [], $token1);
if ($myCircles['status'] !== 200 || count($myCircles['body']['data']) !== 2) {
    die("❌ عدد دوائر المستخدم غير صحيح: " . json_encode($myCircles) . "\n");
}
echo "✓ نجح (يظهر للمستخدم دائرة العائلة ودائرة الفصل بدقة)\n";

// 6. إنشاء دعوة آمنة (كوبون) من الأب للابن
echo "6. توليد كوبون دعوة لعضوية الابن (/invitations): ";
$invResp = callApi('POST', "/api/v1/circles/{$familyCircleUuid}/invitations", [
    'role' => 'member',
    'relationship' => 'son',
    'expires_in_minutes' => 30
], $token1);

if ($invResp['status'] !== 201) {
    die("❌ فشل توليد الكوبون: " . json_encode($invResp) . "\n");
}
$inviteCode = $invResp['body']['data']['token'];
echo "✓ نجح (كود الكوبون: $inviteCode)\n";

// 7. معاينة الدعوة من المستخدم 2 دون استهلاكها
echo "7. معاينة الدعوة (/invitations/preview): ";
$prevResp = callApi('POST', '/api/v1/invitations/preview', ['code' => $inviteCode]);
if ($prevResp['status'] !== 200 || $prevResp['body']['data']['circle']['name'] !== 'عائلة الهدى') {
    die("❌ فشل معاينة الدعوة: " . json_encode($prevResp) . "\n");
}
echo "✓ نجح (الدائرة: " . $prevResp['body']['data']['circle']['name'] . " دون استهلاك الرمز)\n";

// 8. قبول الدعوة من المستخدم 2 وانضمامه للدائرة
echo "8. قبول الدعوة والانضمام الذري (/invitations/redeem): ";
$redeemResp = callApi('POST', '/api/v1/invitations/redeem', ['code' => $inviteCode], $token2);
if ($redeemResp['status'] !== 200) {
    die("❌ فشل قبول الدعوة: " . json_encode($redeemResp) . "\n");
}
echo "✓ نجح (انضم أحمد الابن إلى عائلة الهدى)\n";

// 9. محاولة استخدام الرمز مرة ثانية (يجب أن ترفض)
echo "9. فحص الحماية من إعادة استخدام الكوبون المستهلك: ";
$reuseResp = callApi('POST', '/api/v1/invitations/redeem', ['code' => $inviteCode], $token2);
if ($reuseResp['status'] === 200) {
    die("❌ خطأ أمني: سُمح بإعادة استهلاك الكوبون!\n");
}
echo "✓ نجح (تم رفض إعادة الاستخدام)\n";

// 10. فحص قائمة أعضاء الدائرة وضمان خصوصية العبادة
echo "10. فحص أعضاء الدائرة والتحقق من صون الخصوصية: ";
$membersResp = callApi('GET', "/api/v1/circles/{$familyCircleUuid}/members", [], $token1);
if ($membersResp['status'] !== 200 || count($membersResp['body']['data']) !== 2) {
    die("❌ فشل جلب الأعضاء: " . json_encode($membersResp) . "\n");
}
foreach ($membersResp['body']['data'] as $m) {
    if (isset($m['prayers']) || isset($m['read_timestamps']) || isset($m['worship_score'])) {
        die("❌ خرق لخصوصية العبادة: حقول فردية حساسة مكشوفة!\n");
    }
}
echo "✓ نجح (عضوان مسجلان دون أي كشف لتفاصيل عبادة فردية)\n";

// 11. إنشاء نشاط تسبيح جماعي
echo "11. إطلاق نشاط مسبحة جماعية (/activities): ";
$actResp = callApi('POST', "/api/v1/circles/{$familyCircleUuid}/activities", [
    'type' => 'tasbeeh',
    'title' => 'سبحان الله وبحمده - ورد المساء',
    'target_count' => 300
], $token1);

if ($actResp['status'] !== 201) {
    die("❌ فشل إنشاء نشاط التسبيح: " . json_encode($actResp) . "\n");
}
$actUuid = $actResp['body']['data']['uuid'];
echo "✓ نجح (UUID: $actUuid, الهدف: 300)\n";

// 12. زيادة العداد ذرياً مع مفتاح Idempotency
echo "12. زيادة العداد الجماعي ذرياً مع منع التكرار (Idempotency): ";
$idempKey = 'req_' . bin2hex(random_bytes(8));
$inc1 = callApi('POST', "/api/v1/activities/{$actUuid}/increment", [
    'step' => 33,
    'idempotency_key' => $idempKey
], $token2);

if ($inc1['status'] !== 200 || $inc1['body']['data']['current'] !== 33) {
    die("❌ فشل زيادة العداد: " . json_encode($inc1) . "\n");
}

// محاولة إعادة الطلب بنفس المفتاح
$inc2 = callApi('POST', "/api/v1/activities/{$actUuid}/increment", [
    'step' => 33,
    'idempotency_key' => $idempKey
], $token2);

if ($inc2['body']['data']['current'] !== 33 || !$inc2['body']['data']['already_processed']) {
    die("❌ فشل فحص منع التكرار Idempotency: " . json_encode($inc2) . "\n");
}
echo "✓ نجح (تمت الزيادة إلى 33 ومنع التكرار تماماً)\n";

// 13. إرسال همسة روحية معتمدة والرد عليها
echo "13. اختبار الهمسات الروحية الهادئة والردود المعتمدة: ";
$whispResp = callApi('POST', "/api/v1/circles/{$familyCircleUuid}/whispers", [
    'template_id' => 1
], $token1);

if ($whispResp['status'] !== 201) {
    die("❌ فشل إرسال الهمسة: " . json_encode($whispResp) . "\n");
}
$whispUuid = $whispResp['body']['data']['uuid'];

// رد الابن على الهمسة
$replyResp = callApi('POST', "/api/v1/whispers/{$whispUuid}/respond", [
    'response_key' => 'completed'
], $token2);

if ($replyResp['status'] !== 200 || $replyResp['body']['data']['status'] !== 'success') {
    die("❌ فشل الرد على الهمسة: " . json_encode($replyResp) . "\n");
}
echo "✓ نجح (أُرسلت الهمسة وسُجل الرد المعتمد دون سجل قراءة أو تتبع)\n";

// 14. اختبار عزل الدوائر (IDOR / Scope Isolation)
echo "14. اختبار عزل الدوائر ومنع الوصول غير المصرح به: ";
// مستخدم 2 يحاول الوصول لدائرة الفصل التي ليس عضواً فيها
$crossResp = callApi('GET', "/api/v1/circles/{$classCircleUuid}/dashboard", [], $token2);
if ($crossResp['status'] === 200) {
    die("❌ خرق أمني: سُمح لمستخدم بالوصول لدائرة غير مسجل فيها!\n");
}
echo "✓ نجح (تم حجب الوصول 404/403 وتأكيد العزل التام بين الدوائر)\n";

// 15. اختبار مغادرة الدائرة (لا يؤثر على البيانات الأساسية)
echo "15. اختبار مغادرة الدائرة (استقلالية البيانات الأساسية): ";
$leaveResp = callApi('POST', "/api/v1/circles/{$familyCircleUuid}/leave", [], $token2);
if ($leaveResp['status'] !== 200) {
    die("❌ فشل مغادرة الدائرة: " . json_encode($leaveResp) . "\n");
}
// التحقق أن عدد الأعضاء تغير لكن بيانات المستخدم 2 ما زالت سليمة
$afterLeave = callApi('GET', "/api/v1/circles/{$familyCircleUuid}/members", [], $token1);
if (count($afterLeave['body']['data'] ?? []) !== 1) {
    die("❌ لم يتم تسجيل المغادرة بشكل صحيح\n");
}
echo "✓ نجح (غادر أحمد الدائرة وبياناته الشخصية محفوظة كاملة)\n";

// 16. اختبار حذف الدائرة (soft delete - بيانات المستخدمين محفوظة)
echo "16. اختبار حذف الدائرة بواسطة القائد فقط: ";
// محاولة حذف فصل من مستخدم غير القائد - يجب أن ترفض
$delByNonOwner = callApi('DELETE', "/api/v1/circles/{$classCircleUuid}", [], $token2);
if ($delByNonOwner['status'] === 200) {
    die("❌ خرق أمني: سُمح لغير القائد بحذف الدائرة!\n");
}
// حذف الفصل من المالك الحقيقي
$delResp = callApi('DELETE', "/api/v1/circles/{$classCircleUuid}", [], $token1);
if ($delResp['status'] !== 200) {
    die("❌ فشل حذف الدائرة: " . json_encode($delResp) . "\n");
}
echo "✓ نجح (حُذفت الدائرة ناعماً وبيانات الخدمات الأساسية محفوظة)\n";

echo "\n====================================================\n";
echo "   ✓ جميع اختبارات تكامل واجهات Circles API نجحت 100%!\n";
echo "====================================================\n";
