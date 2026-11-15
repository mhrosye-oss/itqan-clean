<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use App\Models\AppUser;

class GamificationCoinWallet extends Model
{
    protected $table = 'gamification_coin_wallets';

    protected $fillable = ['app_user_id', 'balance'];

    protected $casts = ['balance' => 'integer'];

    public function user()
    {
        return $this->belongsTo(AppUser::class, 'app_user_id');
    }
}
