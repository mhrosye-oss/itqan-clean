<?php
namespace App\Models\Circles;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;
class DuaRequest extends Model {
    protected $table = 'dua_requests';
    protected $fillable = ['uuid','circle_id','created_by','target_user_id','request_text','is_anonymous','status','prayer_count','answered_at'];
    protected $casts = ['is_anonymous'=>'boolean','answered_at'=>'datetime','prayer_count'=>'integer'];
    protected static function boot() { parent::boot(); static::creating(fn($m) => $m->uuid = $m->uuid ?: (string) Str::uuid()); }
}
