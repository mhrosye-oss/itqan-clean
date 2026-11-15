<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class WaqfStat extends Model
{
    protected $table = 'waqf_stats';

    public $timestamps = false;

    protected $fillable = [
        'user_id',
        'ayahs_read',
        'khatmahs_completed',
        'tasbih_count',
    ];

    protected $casts = [
        'ayahs_read' => 'integer',
        'khatmahs_completed' => 'integer',
        'tasbih_count' => 'integer',
    ];
}
