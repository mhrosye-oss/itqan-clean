<?php

namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class CircleWhisper extends Model
{
    protected $table = 'circle_whispers';

    protected $fillable = ['uuid', 'circle_id', 'sender_id', 'template_key',
        'message_text', 'is_anonymous', 'recipient_user_id', 'read_at'];

    protected $casts = [
        'is_anonymous' => 'boolean',
    ];

    public function circle(): BelongsTo
    {
        return $this->belongsTo(Circle::class, 'circle_id');
    }

    public function sender(): BelongsTo
    {
        return $this->belongsTo(\App\Models\AppUser::class, 'sender_id');
    }
}
