<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;

class GamificationActivityDay extends Model
{
    protected $table = 'gamification_activity_days';

    protected $fillable = [
        'app_user_id',
        'activity_date',
        'activity_count',
        'pillars',
    ];

    protected $casts = [
        'activity_date' => 'date',
        'activity_count' => 'integer',
        'pillars' => 'array',
    ];
}
