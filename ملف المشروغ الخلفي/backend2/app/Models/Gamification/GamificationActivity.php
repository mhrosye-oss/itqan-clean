<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use App\Models\AppUser;

class GamificationActivity extends Model
{
    protected $table = 'gamification_activities';

    protected $fillable = [
        'app_user_id',
        'activity_type',
        'source_type',
        'source_id',
        'idempotency_key',
        'verification_status',
        'metadata',
        'recorded_at',
    ];

    protected $casts = [
        'metadata' => 'array',
        'recorded_at' => 'datetime',
    ];

    public function user()
    {
        return $this->belongsTo(AppUser::class, 'app_user_id');
    }
}
