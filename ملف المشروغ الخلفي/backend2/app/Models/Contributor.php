<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Contributor extends Model
{
    protected $table = 'contributors';

    public const UPDATED_AT = null;

    protected $fillable = [
        'name',
        'country',
        'amount',
        'currency',
        'tier_id',
        'message',
        'is_anonymous',
        'show_amount',
        'status',
    ];

    protected $casts = [
        'amount' => 'decimal:2',
        'is_anonymous' => 'boolean',
        'show_amount' => 'boolean',
    ];

    public function tier(): BelongsTo
    {
        return $this->belongsTo(ContributorTier::class, 'tier_id');
    }
}
