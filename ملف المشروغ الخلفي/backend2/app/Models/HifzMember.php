<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class HifzMember extends Model
{
    protected $table = 'hifz_members';

    public $timestamps = false;

    protected $fillable = [
        'challenge_id',
        'member_name',
        'member_code',
        'assigned_surah',
        'is_completed',
    ];

    protected $casts = [
        'is_completed' => 'boolean',
    ];

    public function challenge(): BelongsTo
    {
        return $this->belongsTo(HifzChallenge::class, 'challenge_id');
    }
}
