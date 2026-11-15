<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class GamificationTaskProgress extends Model
{
    protected $table = 'gamification_task_progress';

    protected $fillable = [
        'app_user_id',
        'task_id',
        'period_key',
        'progress_value',
        'status',
        'started_at',
        'completed_at',
    ];

    protected $casts = [
        'progress_value' => 'integer',
        'started_at' => 'datetime',
        'completed_at' => 'datetime',
    ];

    public function task(): BelongsTo
    {
        return $this->belongsTo(
            GamificationTask::class,
            'task_id'
        );
    }
}
