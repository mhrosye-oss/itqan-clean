<?php
namespace App\Models\Gamification;
use Illuminate\Database\Eloquent\Model;
class GamificationRewardAudit extends Model
{
    protected $table = 'gamification_reward_audits';
    protected $fillable = ['app_user_id','reward_type','ledger_transaction_id','source_type','source_id','amount','balance_after','idempotency_key','metadata'];
    protected $casts = ['amount'=>'decimal:4','balance_after'=>'decimal:4','metadata'=>'array','created_at'=>'datetime'];
    public $timestamps = false;
}
