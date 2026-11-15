<?php
namespace App\Models\Circles;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;
class StudySession extends Model {
    protected $table = 'study_sessions';
    protected $fillable = ['uuid','circle_id','created_by','title','description','duration_minutes','starts_at','status','focus_minutes_total'];
    protected $casts = ['starts_at'=>'datetime','duration_minutes'=>'integer','focus_minutes_total'=>'integer'];
    protected static function boot() { parent::boot(); static::creating(fn($m) => $m->uuid = $m->uuid ?: (string) Str::uuid()); }
}
