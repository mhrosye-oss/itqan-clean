<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;

class GamificationUserStreak extends Model
{
    protected $table = 'gamification_user_streaks';

    protected $fillable = [
        'app_user_id',
        'current_streak',
        'longest_streak',
        'last_active_date',
        'longest_streak_achieved_at',
    ];

    protected $casts = [
        'current_streak' => 'integer',
        'longest_streak' => 'integer',
        'last_active_date' => 'date',
        'longest_streak_achieved_at' => 'date',
    ];
}
