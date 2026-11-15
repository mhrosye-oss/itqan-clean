<?php
namespace App\Models\Circles;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;
class DailyQuestion extends Model {
    protected $table = 'daily_questions';
    protected $fillable = ['uuid','circle_id','created_by','question','options','correct_index','category','explanation','question_date','is_active'];
    protected $casts = ['options'=>'array','is_active'=>'boolean','correct_index'=>'integer','question_date'=>'date'];
    protected static function boot() { parent::boot(); static::creating(fn($m) => $m->uuid = $m->uuid ?: (string) Str::uuid()); }
}
