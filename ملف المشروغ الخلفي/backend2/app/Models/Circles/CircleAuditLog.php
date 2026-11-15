<?php

namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class CircleAuditLog extends Model
{
    protected $table = 'circle_audit_logs';

    protected $fillable = [
        'circle_id', 'actor_id', 'event_type', 'description', 'metadata',
    ];

    protected $casts = [
        'metadata' => 'array',
        'created_at' => 'datetime',
    ];

    public $timestamps = false;

    public function circle(): BelongsTo
    {
        return $this->belongsTo(Circle::class, 'circle_id');
    }

    public function actor(): BelongsTo
    {
        return $this->belongsTo(\App\Models\AppUser::class, 'actor_id');
    }
}
