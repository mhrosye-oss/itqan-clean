<?php

namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class CircleMember extends Model
{
    protected $table = 'circle_members';

    protected $fillable = [
        'uuid', 'circle_id', 'user_id', 'role', 'relationship',
        'status', 'joined_at', 'left_at',
    ];

    protected $casts = [
        'joined_at' => 'datetime',
        'left_at' => 'datetime',
    ];

    public function circle(): BelongsTo
    {
        return $this->belongsTo(Circle::class, 'circle_id');
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(\App\Models\AppUser::class, 'user_id');
    }

    public static function generateUuid(): string
    {
        return (string) \Illuminate\Support\Str::uuid();
    }
}
