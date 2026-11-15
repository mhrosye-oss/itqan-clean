<?php

namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class Circle extends Model
{
    use SoftDeletes;

    protected $table = 'circles';

    protected $fillable = [
        'uuid', 'type_id', 'owner_id', 'name', 'description',
        'status', 'privacy_mode', 'settings',
    ];

    protected $casts = [
        'settings' => 'array',
    ];

    public function type(): BelongsTo
    {
        return $this->belongsTo(CircleType::class, 'type_id');
    }

    public function owner(): BelongsTo
    {
        return $this->belongsTo(\App\Models\AppUser::class, 'owner_id');
    }

    public function members(): HasMany
    {
        return $this->hasMany(CircleMember::class, 'circle_id');
    }

    public function activeMembers(): HasMany
    {
        return $this->hasMany(CircleMember::class, 'circle_id')->where('status', 'active');
    }

    public function invitations(): HasMany
    {
        return $this->hasMany(CircleInvitation::class, 'circle_id');
    }

    public function whispers(): HasMany
    {
        return $this->hasMany(CircleWhisper::class, 'circle_id');
    }

    public function auditLogs(): HasMany
    {
        return $this->hasMany(CircleAuditLog::class, 'circle_id');
    }

    public static function generateUuid(): string
    {
        $data = random_bytes(16);
        $data[6] = chr((ord($data[6]) & 0x0f) | 0x40);
        $data[8] = chr((ord($data[8]) & 0x3f) | 0x80);
        return vsprintf('%s%s-%s-%s-%s-%s%s%s', str_split(bin2hex($data), 4));
    }
}
