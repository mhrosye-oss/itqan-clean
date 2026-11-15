<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class GamificationStageProgress extends Model
{
    protected $table = 'gamification_stage_progress';

    protected $fillable = [
        'app_user_id',
        'stage_id',
        'status',
        'unlocked_at',
        'completed_at',
    ];

    protected $casts = [
        'unlocked_at' => 'datetime',
        'completed_at' => 'datetime',
    ];

    public function stage(): BelongsTo
    {
        return $this->belongsTo(
            GamificationStage::class,
            'stage_id'
        );
    }
}
