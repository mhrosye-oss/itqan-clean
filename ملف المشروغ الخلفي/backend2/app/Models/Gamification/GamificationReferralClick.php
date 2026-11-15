<?php
namespace App\Models\Gamification;
use Illuminate\Database\Eloquent\Model;
class GamificationReferralClick extends Model
{
    protected $table = 'gamification_referral_clicks';
    protected $fillable = ['referral_code_id','source','visited_at'];
    protected $casts = ['visited_at'=>'datetime'];
    public $timestamps = false;
}
