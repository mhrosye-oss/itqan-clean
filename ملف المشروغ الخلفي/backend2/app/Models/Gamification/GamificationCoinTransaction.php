<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;

class GamificationCoinTransaction extends Model
{
    protected $table = 'gamification_coin_transactions';

    protected $fillable = [
        'app_user_id',
        'activity_id',
        'amount',
        'balance_after',
        'reason',
        'idempotency_key',
        'metadata',
    ];

    protected $casts = [
        'amount' => 'integer',
        'balance_after' => 'integer',
        'metadata' => 'array',
    ];
}
