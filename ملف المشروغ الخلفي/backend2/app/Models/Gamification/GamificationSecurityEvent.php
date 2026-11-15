<?php
namespace App\Models\Gamification;
use Illuminate\Database\Eloquent\Model;
class GamificationSecurityEvent extends Model
{
    protected $table = 'gamification_security_events';
    protected $fillable = ['app_user_id','activity_type','event_key','severity','details'];
    protected $casts = ['details'=>'array','created_at'=>'datetime'];
    public $timestamps = false;
}
