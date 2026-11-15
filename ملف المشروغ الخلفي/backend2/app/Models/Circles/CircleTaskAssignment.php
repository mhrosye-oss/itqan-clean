<?php
namespace App\Models\Circles;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class CircleTaskAssignment extends Model {
    protected $table = 'circle_task_assignments';
    protected $fillable = ['task_id','user_id','status','progress_value','completed_at','notes'];
    protected $casts = ['completed_at' => 'datetime'];

    public function task(): BelongsTo { return $this->belongsTo(CircleTask::class, 'task_id'); }
    public function user(): BelongsTo { return $this->belongsTo(\App\Models\AppUser::class, 'user_id'); }
}
