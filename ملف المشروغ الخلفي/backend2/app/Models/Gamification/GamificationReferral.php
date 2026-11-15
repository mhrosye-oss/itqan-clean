<?php
namespace App\Models\Gamification;
use Illuminate\Database\Eloquent\Model;
class GamificationReferral extends Model
{
    protected $table = 'gamification_referrals';
    protected $fillable = ['referrer_app_user_id','referred_app_user_id','referral_code_id','status','registered_at','qualified_at'];
    protected $casts = ['registered_at'=>'datetime','qualified_at'=>'datetime'];
}
