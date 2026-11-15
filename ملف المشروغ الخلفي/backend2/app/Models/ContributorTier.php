<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class ContributorTier extends Model
{
    protected $table = 'contributor_tiers';

    public $timestamps = false;

    protected $fillable = [
        'name',
        'min_amount',
        'color_hex',
        'icon_name',
    ];

    protected $casts = [
        'min_amount' => 'decimal:2',
    ];

    public function contributors(): HasMany
    {
        return $this->hasMany(Contributor::class, 'tier_id');
    }
}
