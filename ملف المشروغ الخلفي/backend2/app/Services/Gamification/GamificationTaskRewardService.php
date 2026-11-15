<?php

namespace App\Services\Gamification;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;

class GamificationTaskRewardService
{
    /**
     * مكافآت المهام مستقلة عن مكافآت النشاط.
     * كل تقدم مكتمل له مفتاح مكافأة فريد.
     */
    public function grant(int $appUserId, array $completedTasks): array
    {
        $results = [];

        foreach ($completedTasks as $task) {
            $progressId = (int) $task['progress_id'];

            $xp = max(0, (int) $task['xp_reward']);
            $coins = max(0, (int) $task['coin_reward']);

            $xpBalance = $this->credit(
                'gamification_xp_wallets',
                'gamification_xp_transactions',
                $appUserId,
                $xp,
                'task_completion',
                "task:{$progressId}:xp"
            );

            $coinBalance = $this->credit(
                'gamification_coin_wallets',
                'gamification_coin_transactions',
                $appUserId,
                $coins,
                'task_completion',
                "task:{$progressId}:coins"
            );

            $results[] = [
                'task_id' => (int) $task['task_id'],
                'task_key' => $task['task_key'],
                'xp_earned' => $xp,
                'coins_earned' => $coins,
                'xp_balance' => $xpBalance,
                'coin_balance' => $coinBalance,
            ];
        }

        return $results;
    }

    private function credit(
        string $walletTable,
        string $transactionTable,
        int $appUserId,
        int $amount,
        string $reason,
        string $idempotencyKey
    ): int {
        if ($amount <= 0) {
            return (int) (
                DB::table($walletTable)
                    ->where('app_user_id', $appUserId)
                    ->value('balance') ?? 0
            );
        }

        // المفتاح يمنع صرف مكافأة التقدم نفسه أكثر من مرة.
        $existing = DB::table($transactionTable)
            ->where('app_user_id', $appUserId)
            ->where('idempotency_key', $idempotencyKey)
            ->exists();

        if ($existing) {
            return (int) (
                DB::table($walletTable)
                    ->where('app_user_id', $appUserId)
                    ->value('balance') ?? 0
            );
        }

        $now = now();

        DB::table($walletTable)->insertOrIgnore([
            'app_user_id' => $appUserId,
            'balance' => 0,
            'created_at' => $now,
            'updated_at' => $now,
        ]);

        $wallet = DB::table($walletTable)
            ->where('app_user_id', $appUserId)
            ->lockForUpdate()
            ->first();

        if (!$wallet) {
            throw new \RuntimeException('تعذر إنشاء محفظة المكافآت.');
        }

        // إعادة الفحص بعد قفل المحفظة لمعالجة الطلبات المتزامنة.
        $existing = DB::table($transactionTable)
            ->where('app_user_id', $appUserId)
            ->where('idempotency_key', $idempotencyKey)
            ->exists();

        if ($existing) {
            return (int) $wallet->balance;
        }

        $newBalance = (int) $wallet->balance + $amount;

        DB::table($walletTable)
            ->where('id', $wallet->id)
            ->update([
                'balance' => $newBalance,
                'updated_at' => $now,
            ]);

        $transactionId = DB::table($transactionTable)->insertGetId([
            'app_user_id' => $appUserId,
            'activity_id' => null,
            'amount' => $amount,
            'balance_after' => $newBalance,
            'reason' => $reason,
            'idempotency_key' => $idempotencyKey,
            'metadata' => json_encode([
                'origin' => 'task_reward',
            ]),
            'created_at' => $now,
            'updated_at' => $now,
        ]);

        app(\App\Services\Gamification\GamificationRewardAuditService::class)->record([
            'reward_type' => $walletTable === 'gamification_xp_wallets' ? 'xp' : 'coin',
            'app_user_id' => $appUserId,
            'ledger_transaction_id' => (int) $transactionId,
            'amount' => (float) $amount,
            'balance_after' => (float) $newBalance,
            'source_type' => 'task',
            'source_id' => null,
            'idempotency_key' => $idempotencyKey,
            'metadata' => ['origin' => 'task_reward'],
        ]);

        return $newBalance;
    }
}
