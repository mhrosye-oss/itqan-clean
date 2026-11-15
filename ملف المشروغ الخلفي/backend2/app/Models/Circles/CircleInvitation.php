<?php

namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class CircleInvitation extends Model
{
    protected $table = 'circle_invitations';

    protected $fillable = [
        'uuid', 'circle_id', 'created_by', 'code_hash',
        'suggested_role', 'max_uses', 'uses_count',
        'expires_at', 'revoked_at',
    ];

    protected $casts = [
        'max_uses' => 'integer',
        'uses_count' => 'integer',
        'expires_at' => 'datetime',
        'revoked_at' => 'datetime',
    ];

    public function circle(): BelongsTo
    {
        return $this->belongsTo(Circle::class, 'circle_id');
    }

    public function creator(): BelongsTo
    {
        return $this->belongsTo(\App\Models\AppUser::class, 'created_by');
    }

    public function isUsable(): bool
    {
        if ($this->revoked_at !== null) return false;
        if ($this->expires_at !== null && $this->expires_at->isPast()) return false;
        if ($this->uses_count >= $this->max_uses) return false;
        return true;
    }
}
