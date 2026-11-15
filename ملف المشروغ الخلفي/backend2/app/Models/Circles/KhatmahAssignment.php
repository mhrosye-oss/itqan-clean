<?php
namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class KhatmahAssignment extends Model
{
    protected $table = 'khatmah_assignments';
    protected $fillable = [
        'uuid', 'khatmah_id', 'user_id', 'part_number', 'status',
        'completed_at', 'reassigned_from_user_id',
    ];
    protected $casts = [
        'completed_at' => 'datetime',
        'part_number' => 'integer',
    ];

    protected static function boot() {
        parent::boot();
        static::creating(function ($m) {
            if (empty($m->uuid)) $m->uuid = (string) Str::uuid();
        });
    }

    public function khatmah() {
        return $this->belongsTo(KhatmahSession::class, 'khatmah_id');
    }
}
