<?php
namespace App\Models\Gamification;
use Illuminate\Database\Eloquent\Model;
class GamificationReferralCode extends Model
{
    protected $table = 'gamification_referral_codes';
    protected $fillable = ['app_user_id','code','is_active'];
    protected $casts = ['is_active'=>'boolean'];
}
