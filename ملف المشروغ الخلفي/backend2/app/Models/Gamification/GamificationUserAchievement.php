<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class GamificationUserAchievement extends Model
{
    protected $table = 'gamification_user_achievements';

    protected $fillable = [
        'app_user_id',
        'achievement_id',
        'earned_at',
    ];

    protected $casts = [
        'earned_at' => 'datetime',
    ];

    public function achievement(): BelongsTo
    {
        return $this->belongsTo(
            GamificationAchievement::class,
            'achievement_id'
        );
    }
}
