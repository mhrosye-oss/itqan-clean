<?php
namespace App\Services\Circles;

use App\Models\Circles\Circle;
use App\Models\Circles\CircleTask;
use App\Models\Circles\CircleTaskAssignment;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class CircleTaskService
{
    public function create(int $circleId, int $creatorId, array $data): CircleTask
    {
        $circle = Circle::findOrFail($circleId);
        $membership = $circle->members()->where('user_id', $creatorId)->where('status', 'active')->first();
        if (!$membership) throw ValidationException::withMessages(['circle' => 'أنت لست عضواً.']);

        // Only owner or admin can create tasks
        if (!in_array($membership->role, ['owner', 'admin'])) {
            throw ValidationException::withMessages(['role' => 'فقط المالك أو المشرف يمكنه إنشاء المهام.']);
        }

        return DB::transaction(function () use ($circle, $creatorId, $data) {
            $task = CircleTask::create([
                'uuid' => CircleTask::generateUuid(),
                'circle_id' => $circle->id,
                'created_by' => $creatorId,
                'title' => $data['title'],
                'description' => $data['description'] ?? null,
                'task_type' => $data['task_type'] ?? 'custom',
                'target_value' => $data['target_value'] ?? 1,
                'target_unit' => $data['target_unit'] ?? 'times',
                'xp_reward' => $data['xp_reward'] ?? 0,
                'due_at' => $data['due_at'] ?? null,
                'priority' => $data['priority'] ?? 'normal',
            ]);

            // Assign to members
            $recipients = $circle->members()->where('status', 'active')
                ->when(!empty($data['assigned_to']), fn($q) => $q->whereIn('user_id', $data['assigned_to']))
                ->pluck('user_id')->toArray();

            foreach ($recipients as $uid) {
                CircleTaskAssignment::create([
                    'task_id' => $task->id,
                    'user_id' => $uid,
                    'status' => 'pending',
                ]);
            }

            return $task->fresh(['assignments']);
        });
    }

    public function list(int $circleId, int $userId): array
    {
        $circle = Circle::findOrFail($circleId);
        if (!$circle->members()->where('user_id', $userId)->where('status', 'active')->exists()) {
            throw ValidationException::withMessages(['circle' => 'أنت لست عضواً.']);
        }

        return CircleTask::where('circle_id', $circleId)
            ->with(['assignments.user', 'creator'])
            ->orderByDesc('created_at')
            ->get()
            ->map(fn($t) => [
                'uuid' => $t->uuid,
                'title' => $t->title,
                'description' => $t->description,
                'task_type' => $t->task_type,
                'target_value' => $t->target_value,
                'target_unit' => $t->target_unit,
                'xp_reward' => $t->xp_reward,
                'priority' => $t->priority,
                'due_at' => $t->due_at?->toIso8601String(),
                'created_by' => $t->created_by,
                'created_at' => $t->created_at?->toIso8601String(),
                'assignments' => $t->assignments->map(fn($a) => [
                    'id' => $a->id,
                    'user_id' => $a->user_id,
                    'status' => $a->status,
                    'progress_value' => $a->progress_value,
                    'completed_at' => $a->completed_at?->toIso8601String(),
                ])->toArray(),
                'total_assigned' => $t->assignments->count(),
                'completed_count' => $t->assignments->where('status', 'completed')->count(),
            ])->toArray();
    }

    public function complete(int $taskId, int $userId, ?string $notes = null): CircleTaskAssignment
    {
        $assignment = CircleTaskAssignment::where('task_id', $taskId)->where('user_id', $userId)->first();
        if (!$assignment) throw ValidationException::withMessages(['assignment' => 'لا توجد مهمة مسندة إليك.']);

        if ($assignment->status === 'completed') {
            return $assignment;
        }

        $assignment->update([
            'status' => 'completed',
            'progress_value' => $assignment->task->target_value,
            'completed_at' => now(),
            'notes' => $notes,
        ]);

        return $assignment;
    }

    public function overview(int $circleId, int $userId): array
    {
        $circle = Circle::findOrFail($circleId);
        if (!$circle->members()->where('user_id', $userId)->where('status', 'active')->exists()) {
            throw ValidationException::withMessages(['circle' => 'أنت لست عضواً.']);
        }

        $tasks = CircleTask::where('circle_id', $circleId)->with('assignments')->get();

        $total = $tasks->count();
        $completedByMe = 0;
        foreach ($tasks as $t) {
            if ($t->assignments->where('user_id', $userId)->where('status', 'completed')->count() > 0) {
                $completedByMe++;
            }
        }

        return [
            'total_tasks' => $total,
            'completed_by_me' => $completedByMe,
            'pending_for_me' => $total - $completedByMe,
        ];
    }
}
