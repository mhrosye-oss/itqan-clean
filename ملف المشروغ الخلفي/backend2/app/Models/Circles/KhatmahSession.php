<?php
namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class KhatmahSession extends Model
{
    protected $table = 'khatmah_sessions';
    protected $fillable = [
        'uuid', 'circle_id', 'created_by', 'title', 'description',
        'total_parts', 'completed_parts', 'status', 'started_at', 'completed_at', 'deadline_at',
    ];
    protected $casts = [
        'started_at' => 'datetime',
        'completed_at' => 'datetime',
        'deadline_at' => 'datetime',
        'total_parts' => 'integer',
        'completed_parts' => 'integer',
    ];

    protected static function boot() {
        parent::boot();
        static::creating(function ($m) {
            if (empty($m->uuid)) $m->uuid = (string) Str::uuid();
        });
    }

    public function assignments() {
        return $this->hasMany(KhatmahAssignment::class, 'khatmah_id');
    }
}
