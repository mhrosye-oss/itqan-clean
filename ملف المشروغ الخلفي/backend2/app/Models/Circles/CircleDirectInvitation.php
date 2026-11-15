<?php
namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class CircleDirectInvitation extends Model
{
    protected $table = 'circle_direct_invitations';
    protected $fillable = [
        'uuid', 'circle_id', 'invited_user_id', 'invited_by',
        'status', 'message', 'expires_at', 'accepted_at', 'declined_at',
    ];
    protected $casts = [
        'expires_at' => 'datetime',
        'accepted_at' => 'datetime',
        'declined_at' => 'datetime',
    ];

    protected static function boot() {
        parent::boot();
        static::creating(function ($model) {
            if (empty($model->uuid)) {
                $model->uuid = (string) Str::uuid();
            }
        });
    }

    public function circle() {
        return $this->belongsTo(Circle::class, 'circle_id');
    }

    public function invitedUser() {
        return $this->belongsTo(\App\Models\AppUser::class, 'invited_user_id');
    }

    public function inviter() {
        return $this->belongsTo(\App\Models\AppUser::class, 'invited_by');
    }
}
