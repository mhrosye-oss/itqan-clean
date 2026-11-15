<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use App\Models\AppUser;

class GamificationXpWallet extends Model
{
    protected $table = 'gamification_xp_wallets';

    protected $fillable = ['app_user_id', 'balance'];

    protected $casts = ['balance' => 'integer'];

    public function user()
    {
        return $this->belongsTo(AppUser::class, 'app_user_id');
    }
}
