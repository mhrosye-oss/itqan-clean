<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class KhatmahMember extends Model
{
    protected $table = 'khatmah_members';

    public $timestamps = false;

    protected $fillable = [
        'khatmah_id',
        'member_name',
        'start_page',
        'end_page',
        'is_completed',
        'member_code',
    ];

    protected $casts = [
        'is_completed' => 'boolean',
        'start_page' => 'integer',
        'end_page' => 'integer',
    ];

    public function khatmah(): BelongsTo
    {
        return $this->belongsTo(Khatmah::class, 'khatmah_id');
    }
}
