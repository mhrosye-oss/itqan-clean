<?php

namespace App\Services\Gamification;

use App\Models\Gamification\GamificationActivity;
use App\Models\Gamification\GamificationXpWallet;
use App\Models\Gamification\GamificationXpTransaction;
use App\Models\Gamification\GamificationCoinWallet;
use App\Models\Gamification\GamificationCoinTransaction;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;
use App\Services\Gamification\GamificationTaskProgressService;
use App\Services\Gamification\GamificationTaskRewardService;
use App\Services\Gamification\GamificationStageService;
use App\Services\Gamification\GamificationAchievementService;
use App\Services\Gamification\GamificationStreakService;

class GamificationEngine
{
    /**
     * هذه القواعد داخل الخادم فقط.
     * لا تستقبل الخدمة مقدار المكافأة من التطبيق.
     *
     * القيم الأولية قابلة للضبط لاحقاً من لوحة الإدارة.
     */
    private const REWARDS = [
        'quran.reading' => ['xp' => 10, 'coins' => 1],
        'adhkar'        => ['xp' => 5,  'coins' => 1],
        'dua'           => ['xp' => 5,  'coins' => 1],
        'share'         => ['xp' => 2,  'coins' => 0],
    ];

    public function recordActivity(
        int $appUserId,
        string $activityType,
        string $idempotencyKey,
        array $metadata = [],
        ?string $sourceType = null,
        ?int $sourceId = null
    ): array {
        if (!isset(self::REWARDS[$activityType])) {
            throw ValidationException::withMessages([
                'activity_type' => 'نوع النشاط غير معتمد.',
            ]);
        }

        if (!Str::isUuid($idempotencyKey)) {
            throw ValidationException::withMessages([
                'idempotency_key' => 'مفتاح العملية يجب أن يكون UUID صالحاً.',
            ]);
        }

        // منع تمرير بيانات حساسة أو بيانات المكافآت ضمن metadata.
        unset(
            $metadata['xp'],
            $metadata['coins'],
            $metadata['reward'],
            $metadata['verification_status'],
            $metadata['balance']
        );

        return DB::transaction(function () use (
            $appUserId,
            $activityType,
            $idempotencyKey,
            $metadata,
            $sourceType,
            $sourceId
        ) {
            $verificationStatus = config('itqan.gamification.auto_approve_self_report', true) ? 'approved' : 'pending';
            $now = now();

            // Insert atomically; UNIQUE(app_user_id, idempotency_key) ensures single winner.
            // This avoids lockForUpdate on a row that does not exist yet (which races under concurrency).
            $inserted = DB::table('gamification_activities')->insertOrIgnore([
                'app_user_id' => $appUserId,
                'activity_type' => $activityType,
                'source_type' => $sourceType,
                'source_id' => $sourceId,
                'idempotency_key' => $idempotencyKey,
                'verification_status' => $verificationStatus,
                'metadata' => json_encode(array_merge($metadata, [
                    'claim_method' => 'user_self_report',
                ]), JSON_UNESCAPED_UNICODE),
                'recorded_at' => $now,
                'created_at' => $now,
                'updated_at' => $now,
            ]);

            if ($inserted === 0) {
                $existing = GamificationActivity::where('app_user_id', $appUserId)
                    ->where('idempotency_key', $idempotencyKey)
                    ->first();
                return [
                    'duplicate' => true,
                    'activity' => $existing,
                    'xp_balance' => GamificationXpWallet::where('app_user_id', $appUserId)->value('balance') ?? 0,
                    'coin_balance' => GamificationCoinWallet::where('app_user_id', $appUserId)->value('balance') ?? 0,
                ];
            }

            $activity = GamificationActivity::where('app_user_id', $appUserId)
                ->where('idempotency_key', $idempotencyKey)
                ->first();

            $taskProgress = app(GamificationTaskProgressService::class)
                ->apply($activity);

            $completedTasks = array_values(array_filter(
                $taskProgress,
                fn (array $task) => $task['completed'] === true
            ));

            $taskRewards = app(GamificationTaskRewardService::class)
                ->grant($appUserId, $completedTasks);

            $stageProgress = app(GamificationStageService::class)
                ->sync($appUserId);

            $newAchievements = app(GamificationAchievementService::class)
                ->sync($appUserId);

            $streakSummary = app(GamificationStreakService::class)
                ->sync($activity);

            $reward = self::REWARDS[$activityType];

            $xpBalance = $this->credit(
                GamificationXpWallet::class,
                GamificationXpTransaction::class,
                $appUserId,
                $activity->id,
                $reward['xp'],
                $activityType,
                $idempotencyKey
            );

            $coinBalance = $this->credit(
                GamificationCoinWallet::class,
                GamificationCoinTransaction::class,
                $appUserId,
                $activity->id,
                $reward['coins'],
                $activityType,
                $idempotencyKey
            );

            return [
                'duplicate' => false,
                'activity' => $activity,
                'task_progress' => $taskProgress,
                'task_rewards' => $taskRewards,
                'stage_progress' => $stageProgress,
                'new_achievements' => $newAchievements,
                'streak' => $streakSummary,
                'xp_earned' => $reward['xp'],
                'coins_earned' => $reward['coins'],
                'xp_balance' => $xpBalance,
                'coin_balance' => $coinBalance,
            ];
        }, 5);
    }

    private function credit(
        string $walletClass,
        string $transactionClass,
        int $appUserId,
        int $activityId,
        int $amount,
        string $reason,
        string $idempotencyKey
    ): int {
        $walletClass::firstOrCreate(
            ['app_user_id' => $appUserId],
            ['balance' => 0]
        );

        $wallet = $walletClass::where(
            'app_user_id',
            $appUserId
        )->lockForUpdate()->firstOrFail();

        if ($amount > 0) {
            $wallet->balance += $amount;
            $wallet->save();

            $transaction = $transactionClass::create([
                'app_user_id' => $appUserId,
                'activity_id' => $activityId,
                'amount' => $amount,
                'balance_after' => $wallet->balance,
                'reason' => $reason,
                'idempotency_key' => $idempotencyKey,
                'metadata' => [
                    'origin' => 'gamification_engine',
                ],
            ]);

            app(\App\Services\Gamification\GamificationRewardAuditService::class)->record([
                'reward_type' => $walletClass === GamificationXpWallet::class ? 'xp' : 'coin',
                'app_user_id' => $appUserId,
                'ledger_transaction_id' => (int) $transaction->id,
                'amount' => (float) $amount,
                'balance_after' => (float) $wallet->balance,
                'source_type' => 'activity',
                'source_id' => $activityId,
                'idempotency_key' => $idempotencyKey,
                'metadata' => ['origin' => 'gamification_engine'],
            ]);
        }

        return (int) $wallet->balance;
    }
}
