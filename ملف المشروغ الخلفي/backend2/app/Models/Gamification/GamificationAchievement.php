<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class GamificationAchievement extends Model
{
    protected $table = 'gamification_achievements';

    protected $fillable = [
        'achievement_key',
        'title',
        'description',
        'pillar',
        'rarity',
        'icon',
        'requirements',
        'is_active',
        'sort_order',
    ];

    protected $casts = [
        'requirements' => 'array',
        'is_active' => 'boolean',
    ];

    public function earnedBy(): HasMany
    {
        return $this->hasMany(
            GamificationUserAchievement::class,
            'achievement_id'
        );
    }
}
