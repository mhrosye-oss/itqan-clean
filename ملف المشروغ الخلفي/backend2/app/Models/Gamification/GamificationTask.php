<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class GamificationTask extends Model
{
    protected $table = 'gamification_tasks';

    protected $fillable = [
        'task_key',
        'title',
        'description',
        'pillar',
        'cadence',
        'metric_key',
        'target_value',
        'xp_reward',
        'coin_reward',
        'is_repeatable',
        'is_active',
        'sort_order',
        'metadata',
    ];

    protected $casts = [
        'target_value' => 'integer',
        'xp_reward' => 'integer',
        'coin_reward' => 'integer',
        'is_repeatable' => 'boolean',
        'is_active' => 'boolean',
        'metadata' => 'array',
    ];

    public function progress(): HasMany
    {
        return $this->hasMany(
            GamificationTaskProgress::class,
            'task_id'
        );
    }
}
