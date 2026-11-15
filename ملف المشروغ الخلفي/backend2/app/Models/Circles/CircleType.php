<?php

namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class CircleType extends Model
{
    protected $table = 'circle_types';

    protected $fillable = [
        'key', 'name', 'description', 'default_settings', 'is_active',
    ];

    protected $casts = [
        'default_settings' => 'array',
        'is_active' => 'boolean',
    ];

    public function circles(): HasMany
    {
        return $this->hasMany(Circle::class, 'type_id');
    }
}
