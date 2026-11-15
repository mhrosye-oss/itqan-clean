<?php

namespace App\Services\Gamification;

use Illuminate\Support\Facades\DB;
use InvalidArgumentException;

class GamificationRewardAuditService
{
    public function record(array $data): void
    {
        $type = $data['reward_type'] ?? null;

        if (!in_array($type, ['xp', 'coin'], true)) {
            throw new InvalidArgumentException('نوع المكافأة غير صالح.');
        }

        $required = [
            'app_user_id',
            'ledger_transaction_id',
            'amount',
            'balance_after',
        ];

        foreach ($required as $field) {
            if (!array_key_exists($field, $data)) {
                throw new InvalidArgumentException(
                    "حقل التدقيق مطلوب: {$field}"
                );
            }
        }

        DB::table('gamification_reward_audits')->insertOrIgnore([
            'app_user_id' => (int) $data['app_user_id'],
            'reward_type' => $type,
            'ledger_transaction_id' => (int) $data['ledger_transaction_id'],
            'source_type' => $data['source_type'] ?? null,
            'source_id' => $data['source_id'] ?? null,
            'amount' => $data['amount'],
            'balance_after' => $data['balance_after'],
            'idempotency_key' => $data['idempotency_key'] ?? null,
            'metadata' => isset($data['metadata'])
                ? json_encode($data['metadata'], JSON_UNESCAPED_UNICODE)
                : null,
            'created_at' => now(),
        ]);
    }
}
