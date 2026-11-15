<?php
namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Support\Str;

class CircleTask extends Model {
    protected $table = 'circle_tasks';
    protected $fillable = [
        'is_secret','action_type','next_user_id','current_value','evidence_url','evidence_required',
        'uuid','circle_id','created_by','title','description','task_type',
        'target_value','target_unit','xp_reward','due_at','priority',
        'is_recurring','recurring_pattern'
    ];
    protected $casts = [
        'is_secret' => 'boolean','evidence_required' => 'boolean','current_value' => 'integer',
        'due_at' => 'datetime',
        'is_recurring' => 'boolean',
        'target_value' => 'integer',
        'xp_reward' => 'integer',
    ];

    public function circle(): BelongsTo { return $this->belongsTo(Circle::class, 'circle_id'); }
    public function creator(): BelongsTo { return $this->belongsTo(\App\Models\AppUser::class, 'created_by'); }
    public function assignments(): HasMany { return $this->hasMany(CircleTaskAssignment::class, 'task_id'); }

    public static function generateUuid(): string { return (string) Str::uuid(); }
}
