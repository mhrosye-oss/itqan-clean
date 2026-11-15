<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class GamificationStage extends Model
{
    protected $table = 'gamification_stages';

    protected $fillable = [
        'world_id',
        'stage_number',
        'stage_key',
        'name',
        'description',
        'requirements',
        'sort_order',
        'is_active',
    ];

    protected $casts = [
        'requirements' => 'array',
        'is_active' => 'boolean',
    ];

    public function world(): BelongsTo
    {
        return $this->belongsTo(
            GamificationWorld::class,
            'world_id'
        );
    }
}
