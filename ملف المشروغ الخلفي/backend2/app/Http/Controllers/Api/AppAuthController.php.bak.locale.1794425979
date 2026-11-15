<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class AppAuthController extends Controller
{
    public function register(Request $request)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:150'],
            'email' => ['required', 'email', 'max:190'],
            'phone' => ['nullable', 'string', 'max:30'],
            'password' => ['required', 'string', 'min:8', 'max:200'],
        ]);

        if (DB::table('app_users')->where('email', $data['email'])->exists()) {
            throw ValidationException::withMessages([
                'email' => ['البريد الإلكتروني مسجل مسبقاً.'],
            ]);
        }

        $id = DB::table('app_users')->insertGetId([
            'name' => $data['name'],
            'email' => $data['email'],
            'phone' => $data['phone'] ?? null,
            'password' => Hash::make($data['password']),
            'created_at' => now(),
        ]);

        $user = DB::table('app_users')->where('id', $id)->first();

        return response()->json([
            'success' => true,
            'message' => 'تم إنشاء الحساب بنجاح.',
            'data' => [
                'user' => $this->publicUser($user),
                'token' => $this->issueToken($id),
                'token_type' => 'Bearer',
            ],
        ], 201);
    }

    public function login(Request $request)
    {
        $data = $request->validate([
            'email' => ['required', 'email'],
            'password' => ['required', 'string'],
        ]);

        $user = DB::table('app_users')
            ->where('email', $data['email'])
            ->first();

        if (!$user || !Hash::check($data['password'], $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'بيانات الدخول غير صحيحة.',
            ], 401);
        }

        return response()->json([
            'success' => true,
            'message' => 'تم تسجيل الدخول.',
            'data' => [
                'user' => $this->publicUser($user),
                'token' => $this->issueToken($user->id),
                'token_type' => 'Bearer',
            ],
        ]);
    }

    public function me(Request $request)
    {
        return response()->json([
            'success' => true,
            'data' => [
                'user' => $this->publicUser($request->attributes->get('app_user')),
            ],
        ]);
    }

    public function logout(Request $request)
    {
        DB::table('app_user_tokens')
            ->where('id', $request->attributes->get('app_user_token_id'))
            ->delete();

        return response()->json([
            'success' => true,
            'message' => 'تم تسجيل الخروج.',
        ]);
    }

    private function issueToken(int $userId): string
    {
        $plain = Str::random(64);

        DB::table('app_user_tokens')->insert([
            'app_user_id' => $userId,
            'token_hash' => hash('sha256', $plain),
            'created_at' => now(),
            'last_used_at' => now(),
            'expires_at' => now()->addDays(30),
        ]);

        return $plain;
    }

    private function publicUser(object $user): array
    {
        $xp = (int) (\DB::table('gamification_xp_wallets')->where('app_user_id', $user->id)->value('balance') ?? 0);
        $coins = (int) (\DB::table('gamification_coin_wallets')->where('app_user_id', $user->id)->value('balance') ?? 0);
        $level = app(\App\Services\Gamification\LevelResolver::class)->forXp($xp);

        return [
            'id' => $user->id,
            'name' => $user->name,
            'email' => $user->email,
            'phone' => $user->phone ?? null,
            'total_xp' => $xp,
            'total_coins' => $coins,
            'level' => $level['number'],
            'level_title' => $level['title'],
        ];
    }
    public function firebaseLogin(Request $request)
    {
        $data = $request->validate(['id_token' => 'required|string']);
        
        $email = null;
        $name = 'مستخدم';
        $phone = null;

        try {
            // 1. محاولة التحقق كـ Firebase Token
            $credentials = config('firebase.credentials');
            if (!is_file($credentials)) { $credentials = base_path($credentials); }
            if (!is_file($credentials)) { $credentials = storage_path('app/firebase/firebase_credentials.json'); }
            $auth = (new \Kreait\Firebase\Factory)->withServiceAccount($credentials)->createAuth();
            
            $verifiedIdToken = $auth->verifyIdToken($data['id_token']);
            $payload = $verifiedIdToken->claims();
            
            $uid = $payload->get('sub');
            $email = $payload->get('email') ?? ($uid . '@firebase.local');
            $name = $payload->get('name') ?? 'مستخدم Firebase';
            $phone = $payload->get('phone_number');
            
        } catch (\Throwable $firebaseException) {
            // 2. في حال الفشل، التحقق كـ Google ID Token (Fallback)
            try {
                $response = \Illuminate\Support\Facades\Http::get('https://oauth2.googleapis.com/tokeninfo', [
                    'id_token' => $data['id_token']
                ]);
                
                if ($response->failed()) {
                    throw new \Exception("Google Token verification failed.");
                }
                
                $googleData = $response->json();
                $email = $googleData['email'] ?? null;
                $name = $googleData['name'] ?? 'مستخدم Google';
                
                if (!$email) {
                    throw new \Exception("No email provided by Google.");
                }
            } catch (\Throwable $googleException) {
                return response()->json([
                    'success' => false, 
                    'message' => 'رمز الدخول غير صالح: ' . $firebaseException->getMessage() . ' | ' . $googleException->getMessage()
                ], 401);
            }
        }

        $user = DB::table('app_users')->where('email', $email)->first();
        if (!$user) {
            $id = DB::table('app_users')->insertGetId([
                'name' => $name,
                'email' => $email,
                'phone' => $phone,
                'password' => Hash::make(bin2hex(random_bytes(16))),
                'created_at' => now(),
            ]);
            $user = DB::table('app_users')->where('id', $id)->first();
        }

        return response()->json([
            'success' => true,
            'data' => [
                'user' => $this->publicUser($user),
                'token' => $this->issueToken($user->id),
                'token_type' => 'Bearer',
            ],
        ]);
    }
}