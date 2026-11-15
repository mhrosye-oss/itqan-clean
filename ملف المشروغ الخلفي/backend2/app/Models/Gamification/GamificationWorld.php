<?php

namespace App\Models\Gamification;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class GamificationWorld extends Model
{
    protected $table = 'gamification_worlds';

    protected $fillable = [
        'world_key',
        'name',
        'description',
        'sort_order',
        'is_active',
    ];

    protected $casts = [
        'is_active' => 'boolean',
    ];

    public function stages(): HasMany
    {
        return $this->hasMany(
            GamificationStage::class,
            'world_id'
        );
    }
}
