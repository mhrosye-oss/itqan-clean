<?php
namespace App\Http\Controllers\Api;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class MeController
{
    public function updateLocale(Request $request)
    {
        $user = $request->attributes->get('app_user');
        if (!$user) {
            return response()->json(['success' => false, 'message' => 'Unauthenticated'], 401);
        }
        $data = $request->validate(['locale' => 'required|string|max:5']);
        DB::table('app_users')->where('id', $user->id)->update(['locale' => $data['locale']]);
        return response()->json(['success' => true, 'locale' => $data['locale']]);
    }

    public function tasks(Request $request)
    {
        $user = $request->attributes->get('app_user');
        if (!$user) {
            return response()->json(['success' => false, 'message' => 'Unauthenticated'], 401);
        }
        $status = $request->query('status', 'pending,in_progress');
        $statuses = array_filter(explode(',', $status));
        $tasks = DB::table('circle_tasks')
            ->join('circle_task_assignments', 'circle_task_assignments.task_id', '=', 'circle_tasks.id')
            ->join('circles', 'circles.id', '=', 'circle_tasks.circle_id')
            ->where('circle_task_assignments.user_id', $user->id)
            ->whereIn('circle_task_assignments.status', $statuses)
            ->whereNull('circles.deleted_at')
            ->select([
                'circle_tasks.uuid',
                'circle_tasks.title',
                'circle_tasks.description',
                'circle_tasks.priority',
                'circle_tasks.due_at',
                'circle_task_assignments.status',
                'circle_task_assignments.progress_value',
                'circle_task_assignments.completed_at',
                'circles.name as circle_name',
                'circles.uuid as circle_uuid',
            ])
            ->orderByRaw('circle_tasks.due_at IS NULL, circle_tasks.due_at ASC')
            ->limit(200)
            ->get();
        return response()->json(['success' => true, 'data' => $tasks]);
    }
}
