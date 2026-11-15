<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Gamification\GamificationTask;
use App\Models\Gamification\GamificationTaskProgress;
use Illuminate\Http\Request;

class GamificationTaskController extends Controller
{
    public function index(Request $request)
    {
        $user = $request->attributes->get('app_user');

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'المستخدم غير مصادق عليه.',
            ], 401);
        }

        $userId = (int) $user->id;
        $today = now()->toDateString();
        $week = now()->format('o-\WW');

        $tasks = GamificationTask::query()
            ->where('is_active', true)
            ->orderBy('sort_order')
            ->orderBy('id')
            ->get();

        $progressRows = GamificationTaskProgress::query()
            ->where('app_user_id', $userId)
            ->whereIn('task_id', $tasks->pluck('id'))
            ->get()
            ->keyBy(fn ($row) => $row->task_id . ':' . $row->period_key);

        $data = $tasks->map(function ($task) use (
            $progressRows,
            $today,
            $week
        ) {
            $periodKey = match ($task->cadence) {
                'core' => 'all',
                'daily' => $today,
                'weekly' => $week,
                default => 'all',
            };

            $progress = $progressRows->get(
                $task->id . ':' . $periodKey
            );

            return [
                'id' => $task->id,
                'task_key' => $task->task_key,
                'title' => $task->title,
                'description' => $task->description,
                'pillar' => $task->pillar,
                'cadence' => $task->cadence,
                'target' => (int) $task->target_value,
                'progress' => (int) ($progress->progress_value ?? 0),
                'status' => $progress->status ?? 'not_started',
                'completed' => ($progress->status ?? null) === 'completed',
                'xp_reward' => (int) $task->xp_reward,
                'coin_reward' => (int) $task->coin_reward,
                'period_key' => $periodKey,
            ];
        });

        return response()->json([
            'success' => true,
            'data' => [
                'tasks' => $data,
                'counts' => [
                    'total' => $data->count(),
                    'completed' => $data->where('completed', true)->count(),
                ],
            ],
        ]);
    }
}
