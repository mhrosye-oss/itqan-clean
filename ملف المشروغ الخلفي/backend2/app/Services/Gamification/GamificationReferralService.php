<?php

namespace App\Services\Gamification;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class GamificationReferralService
{
    public function getOrCreateCode(int $appUserId): object
    {
        $existing = DB::table('gamification_referral_codes')
            ->where('app_user_id', $appUserId)
            ->first();

        if ($existing) {
            return $existing;
        }

        // معالجة احتمال تصادم رمز عشوائي مع رمز موجود.
        for ($attempt = 0; $attempt < 5; $attempt++) {
            $code = strtoupper(Str::random(10));

            try {
                DB::table('gamification_referral_codes')->insert([
                    'app_user_id' => $appUserId,
                    'code' => $code,
                    'is_active' => true,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);

                return DB::table('gamification_referral_codes')
                    ->where('app_user_id', $appUserId)
                    ->first();
            } catch (\Illuminate\Database\QueryException $exception) {
                $existing = DB::table('gamification_referral_codes')
                    ->where('app_user_id', $appUserId)
                    ->first();

                if ($existing) {
                    return $existing;
                }

                // قد يكون التصادم في الرمز نفسه؛ أعد المحاولة.
                if ($attempt === 4) {
                    throw $exception;
                }
            }
        }

        throw new \RuntimeException('تعذر إنشاء رمز الإحالة.');
    }

    public function recordVisit(string $code, ?string $source = null): bool
    {
        $referralCode = DB::table('gamification_referral_codes')
            ->where('code', strtoupper(trim($code)))
            ->where('is_active', true)
            ->first();

        if (!$referralCode) {
            return false;
        }

        DB::table('gamification_referral_clicks')->insert([
            'referral_code_id' => $referralCode->id,
            'source' => $source,
            'visited_at' => now(),
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        return true;
    }

    public function attributeRegistration(
        int $newUserId,
        string $code
    ): array {
        return DB::transaction(function () use ($newUserId, $code) {
            $referralCode = DB::table('gamification_referral_codes')
                ->where('code', strtoupper(trim($code)))
                ->where('is_active', true)
                ->lockForUpdate()
                ->first();

            if (!$referralCode) {
                throw ValidationException::withMessages([
                    'referral_code' => 'رمز الإحالة غير صالح أو غير نشط.',
                ]);
            }

            if ((int) $referralCode->app_user_id === $newUserId) {
                throw ValidationException::withMessages([
                    'referral_code' => 'لا يمكنك استخدام رمز الإحالة الخاص بك.',
                ]);
            }

            $existing = DB::table('gamification_referrals')
                ->where('referred_app_user_id', $newUserId)
                ->first();

            if ($existing) {
                return [
                    'attributed' => true,
                    'already_attributed' => true,
                    'status' => $existing->status,
                ];
            }

            DB::table('gamification_referrals')->insert([
                'referrer_app_user_id' => $referralCode->app_user_id,
                'referred_app_user_id' => $newUserId,
                'referral_code_id' => $referralCode->id,
                'status' => 'registered',
                'registered_at' => now(),
                'created_at' => now(),
                'updated_at' => now(),
            ]);

            return [
                'attributed' => true,
                'already_attributed' => false,
                'status' => 'registered',
            ];
        });
    }

    public function summary(int $appUserId): array
    {
        $code = $this->getOrCreateCode($appUserId);

        $clicks = (int) DB::table('gamification_referral_clicks')
            ->where('referral_code_id', $code->id)
            ->count();

        $registered = (int) DB::table('gamification_referrals')
            ->where('referrer_app_user_id', $appUserId)
            ->count();

        $qualified = (int) DB::table('gamification_referrals')
            ->where('referrer_app_user_id', $appUserId)
            ->where('status', 'qualified')
            ->count();

        return [
            'referral_code' => $code->code,
            'is_active' => (bool) $code->is_active,
            'clicks' => $clicks,
            'registrations' => $registered,
            'qualified_referrals' => $qualified,
            'pending_referrals' => max(0, $registered - $qualified),
        ];
    }
}
