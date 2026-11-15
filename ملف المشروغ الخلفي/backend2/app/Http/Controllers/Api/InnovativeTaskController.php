<?php
namespace App\Http\Controllers\Api;

use App\Models\Circles\CircleTask;
use App\Services\NotificationDispatcher;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class InnovativeTaskController
{
    protected function currentUser(Request $request)
    {
        $u = $request->attributes->get('app_user');
        if (!$u) abort(401, 'Unauthenticated');
        return $u;
    }

    protected function assertMember(int $circleId, int $userId): void
    {
        $ok = DB::table('circle_members')
            ->where('circle_id', $circleId)->where('user_id', $userId)
            ->where('status', 'active')->exists();
        if (!$ok) abort(403, 'أنت لست عضواً في هذه الدائرة');
    }

    public function increment(Request $request, string $taskUuid)
    {
        $current = $this->currentUser($request);
        $task = CircleTask::where('uuid', $taskUuid)->firstOrFail();

        if ($task->target_value === null || (int) $task->target_value <= 0) {
            return response()->json(['success' => false, 'message' => 'هذه المهمة بلا هدف رقمي'], 422);
        }
        if (!in_array($task->task_type, ['tasbih', 'increment']) && $task->action_type !== 'increment') {
            return response()->json(['success' => false, 'message' => 'هذه المهمة لا تدعم العداد'], 422);
        }
        $this->assertMember((int) $task->circle_id, (int) $current->id);

        $data = $request->validate(['amount' => 'nullable|integer|min:1|max:1000']);
        $amount = (int) ($data['amount'] ?? 1);

        DB::transaction(function () use ($task, $current, $amount) {
            DB::table('circle_tasks')->where('id', $task->id)->update([
                'current_value' => DB::raw("LEAST(COALESCE(current_value,0) + {$amount}, target_value)"),
                'updated_at' => now(),
            ]);
            $exists = DB::table('circle_task_assignments')
                ->where('task_id', $task->id)->where('user_id', $current->id)->exists();
            if ($exists) {
                DB::table('circle_task_assignments')
                    ->where('task_id', $task->id)->where('user_id', $current->id)
                    ->increment('progress_value', $amount, ['updated_at' => now()]);
            } else {
                DB::table('circle_task_assignments')->insert([
                    'task_id' => $task->id, 'user_id' => $current->id,
                    'status' => 'in_progress', 'progress_value' => $amount,
                    'created_at' => now(), 'updated_at' => now(),
                ]);
            }
        });

        $task->refresh();
        $newValue = (int) $task->current_value;
        $isCompleted = $newValue >= (int) $task->target_value;

        if ($isCompleted) {
            DB::table('circle_task_assignments')
                ->where('task_id', $task->id)
                ->whereIn('status', ['pending', 'in_progress'])
                ->update(['status' => 'completed', 'completed_at' => now(), 'updated_at' => now()]);
            try {
                app(NotificationDispatcher::class)->collectiveTaskCompleted((int) $task->id);
            } catch (\Throwable $e) {
                \Log::warning('notif fail', ['err' => $e->getMessage()]);
            }
        }

        return response()->json([
            'success' => true,
            'current_value' => $newValue,
            'target_value' => (int) $task->target_value,
            'completed' => $isCompleted,
        ]);
    }

    public function pass(Request $request, string $taskUuid)
    {
        $current = $this->currentUser($request);
        $task = CircleTask::where('uuid', $taskUuid)->firstOrFail();
        if ($task->task_type !== 'chain') {
            return response()->json(['success' => false, 'message' => 'هذه المهمة ليست سلسلة'], 422);
        }
        $this->assertMember((int) $task->circle_id, (int) $current->id);

        $data = $request->validate(['next_user_id' => 'required|integer|exists:app_users,id']);
        $nextUserId = (int) $data['next_user_id'];
        if ($nextUserId === (int) $current->id) {
            return response()->json(['success' => false, 'message' => 'لا يمكنك تمريرها لنفسك'], 422);
        }
        $this->assertMember((int) $task->circle_id, $nextUserId);

        DB::transaction(function () use ($task, $current, $nextUserId) {
            $mine = DB::table('circle_task_assignments')
                ->where('task_id', $task->id)->where('user_id', $current->id)
                ->lockForUpdate()->first();
            if (!$mine) abort(403, 'هذه المهمة لم تُسند إليك');
            if ($mine->status === 'completed') abort(409, 'مرّرتها بالفعل');
            $theirDone = DB::table('circle_task_assignments')
                ->where('task_id', $task->id)->where('user_id', $nextUserId)
                ->where('status', 'completed')->lockForUpdate()->exists();
            if ($theirDone) abort(409, 'العضو الجديد أنجزها');

            DB::table('circle_task_assignments')->where('id', $mine->id)->update([
                'status' => 'completed', 'completed_at' => now(), 'updated_at' => now(),
            ]);
            DB::table('circle_task_assignments')->updateOrInsert(
                ['task_id' => $task->id, 'user_id' => $nextUserId],
                ['status' => 'pending', 'progress_value' => 0, 'created_at' => now(), 'updated_at' => now()]
            );
            $task->update(['next_user_id' => $nextUserId]);
        });

        try {
            app(NotificationDispatcher::class)->chainTaskReceived((int) $task->id, (int) $current->id, $nextUserId);
        } catch (\Throwable $e) {
            \Log::warning('notif fail', ['err' => $e->getMessage()]);
        }
        return response()->json(['success' => true, 'message' => 'تم التمرير', 'next_user_id' => $nextUserId]);
    }

    public function show(Request $request, string $taskUuid)
    {
        $current = $this->currentUser($request);
        $task = CircleTask::where('uuid', $taskUuid)->firstOrFail();
        $this->assertMember((int) $task->circle_id, (int) $current->id);

        $circle = DB::table('circles')->find($task->circle_id);
        $creator = DB::table('app_users')->find($task->created_by);
        $assignment = DB::table('circle_task_assignments')
            ->where('task_id', $task->id)->where('user_id', $current->id)->first();

        $completersCount = 0; $completersNames = [];
        if ($task->is_secret) {
            $completersCount = DB::table('circle_task_assignments')
                ->where('task_id', $task->id)->where('status', 'completed')->count();
        } else {
            $completersNames = DB::table('circle_task_assignments')
                ->join('app_users', 'app_users.id', '=', 'circle_task_assignments.user_id')
                ->where('circle_task_assignments.task_id', $task->id)
                ->where('circle_task_assignments.status', 'completed')
                ->pluck('app_users.name')->toArray();
            $completersCount = count($completersNames);
        }

        $dueAt = $task->due_at instanceof \DateTimeInterface ? $task->due_at->format('c') : $task->due_at;

        return response()->json(['success' => true, 'data' => [
            'uuid' => $task->uuid, 'title' => $task->title, 'description' => $task->description,
            'task_type' => $task->task_type, 'action_type' => $task->action_type,
            'priority' => $task->priority, 'is_secret' => (bool) $task->is_secret,
            'current_value' => (int) $task->current_value, 'target_value' => (int) $task->target_value,
            'target_unit' => $task->target_unit, 'due_at' => $dueAt,
            'next_user_id' => $task->is_secret ? null : $task->next_user_id,
            'evidence_required' => (bool) $task->evidence_required,
            'circle_name' => $circle->name ?? '?', 'circle_uuid' => $circle->uuid ?? '',
            'creator_name' => $creator->name ?? '?',
            'my_status' => $assignment->status ?? 'not_assigned',
            'my_progress' => (int) ($assignment->progress_value ?? 0),
            'my_completed_at' => $assignment->completed_at ?? null,
            'completers_count' => $completersCount,
            'completers_names' => $completersNames,
        ]]);
    }

    public function complete(Request $request, string $taskUuid)
    {
        $current = $this->currentUser($request);
        $task = CircleTask::where('uuid', $taskUuid)->firstOrFail();
        $assignment = DB::table('circle_task_assignments')
            ->where('task_id', $task->id)->where('user_id', $current->id)->first();
        if (!$assignment) abort(403, 'غير مسندة إليك');
        if ($assignment->status === 'completed') abort(409, 'مكتملة');

        if ($task->evidence_required && !$request->filled('evidence_url')) {
            return response()->json(['success' => false, 'message' => 'أرفق دليلاً'], 422);
        }
        DB::transaction(function () use ($task, $assignment, $request) {
            DB::table('circle_task_assignments')->where('id', $assignment->id)->update([
                'status' => 'completed', 'completed_at' => now(), 'updated_at' => now(),
            ]);
            if ($request->filled('evidence_url')) {
                DB::table('circle_tasks')->where('id', $task->id)->update(['evidence_url' => $request->input('evidence_url')]);
            }
        });
        try {
            app(NotificationDispatcher::class)->taskCompleted((int) $task->id, (int) $task->circle_id, (int) $current->id);
        } catch (\Throwable $e) { \Log::warning('notif fail', ['err' => $e->getMessage()]); }
        return response()->json(['success' => true, 'message' => 'تم الإنجاز']);
    }
}
