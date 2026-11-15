<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Circles\Circle;
use App\Models\Circles\CircleType;
use App\Services\Circles\CircleInvitationService;
use App\Services\Circles\CircleWhisperService;
use App\Services\Circles\CircleTaskService;
use App\Models\Circles\CircleTask;
use App\Services\Circles\CircleMembershipService;
use App\Services\Circles\CircleService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\DB;

class CircleApiController extends Controller
{
    public function __construct(
        private readonly CircleService $circles,
        private readonly CircleMembershipService $members,
        private readonly CircleInvitationService $invitations,
        private readonly CircleWhisperService $whispers,
        private readonly CircleTaskService $tasks,
    ) {}

    private function user(Request $request): int
    {
        $u = $request->attributes->get('app_user');
        if (!$u) {
            abort(401, 'Unauthenticated');
        }
        return (int) $u->id;
    }

    private function logRequest(string $method, string $action, array $data = []): void
    {
        Log::channel('single')->info("Circles API: {$method} {$action}", array_merge(
            ['ip' => request()->ip(), 'ua' => substr(request()->userAgent() ?? '', 0, 60)],
            $data
        ));
    }

    // GET /api/v1/circles/types
    public function types()
    {
        $this->logRequest('GET', 'types');
        return response()->json([
            'success' => true,
            'data' => CircleType::where('is_active', true)->get(['id', 'key', 'name', 'description']),
        ]);
    }

    // GET /api/v1/circles/my  AND  GET /api/v1/circles  (alias)
    public function my(Request $request)
    {
        $userId = $this->user($request);
        $this->logRequest('GET', 'my', ['user_id' => $userId]);

        return response()->json([
            'success' => true,
            'data' => $this->circles->getUserCircles($userId),
        ]);
    }

    // POST /api/v1/circles
    public function create(Request $request)
    {
        $userId = $this->user($request);
        $this->logRequest('POST', 'create', ['payload' => $request->all()]);

        $data = $request->validate([
            'type_id' => 'nullable|integer|exists:circle_types,id',
            'name' => 'required|string|max:100',
            'description' => 'nullable|string|max:500',
            'privacy_mode' => 'nullable|in:private,invite_only,public',
        ]);

        // Default to 'family' if type_id not provided
        $typeId = $data['type_id'] ?? null;
        if (!$typeId) {
            $typeId = CircleType::where('key', 'family')->value('id') ?? 1;
        }

        $circle = $this->circles->create(
            $userId,
            (int) $typeId,
            $data['name'],
            $data['description'] ?? null,
            $data['privacy_mode'] ?? 'private',
        );

        return response()->json([
            'success' => true,
            'data' => [
                'uuid' => $circle->uuid,
                'name' => $circle->name,
                'type' => ['key' => $circle->type->key, 'name' => $circle->type->name],
            ],
        ], 201);
    }

    // GET /api/v1/circles/{uuid}
    public function show(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $this->logRequest('GET', 'show', ['uuid' => $uuid, 'user_id' => $userId]);

        return response()->json([
            'success' => true,
            'data' => $this->circles->getDetails($uuid, $userId),
        ]);
    }

    // POST /api/v1/circles/{uuid}/leave
    public function leave(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $circle = Circle::where('uuid', $uuid)->firstOrFail();
        $this->members->leave($circle->id, $userId);

        return response()->json(['success' => true, 'message' => 'تم مغادرة الدائرة.']);
    }

    // POST /api/v1/circles/{uuid}/invitations
    public function invite(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $circle = Circle::where('uuid', $uuid)->firstOrFail();

        $data = $request->validate([
            'suggested_role' => 'nullable|string|max:30',
            'max_uses' => 'nullable|integer|min:1|max:100',
            'valid_hours' => 'nullable|integer|min:1|max:720',
        ]);

        $result = $this->invitations->create(
            $circle->id,
            $userId,
            $data['suggested_role'] ?? 'member',
            $data['max_uses'] ?? 1,
            $data['valid_hours'] ?? 168,
        );

        return response()->json([
            'success' => true,
            'data' => [
                'code' => $result['plain_code'],
                'expires_at' => $result['invitation']->expires_at?->toIso8601String(),
                'max_uses' => $result['invitation']->max_uses,
            ],
        ], 201);
    }

    // POST /api/v1/invitations/preview (public)
    public function previewInvitation(Request $request)
    {
        $data = $request->validate(['code' => 'required|string|max:32']);
        return response()->json([
            'success' => true,
            'data' => $this->invitations->preview($data['code']),
        ]);
    }

    // POST /api/v1/invitations/redeem
    public function redeemInvitation(Request $request)
    {
        $userId = $this->user($request);
        $data = $request->validate(['code' => 'required|string|max:32']);
        $result = $this->invitations->redeem($data['code'], $userId);

        return response()->json([
            'success' => true,
            'data' => $result,
        ]);
    }

    // GET /api/v1/circles/{uuid}/dashboard
    public function dashboard(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $this->logRequest("GET", "dashboard", ["uuid" => $uuid, "user_id" => $userId]);

        $circle = Circle::where("uuid", $uuid)->firstOrFail();
        $details = $this->circles->getDetails($uuid, $userId);

        // Augment with dashboard-specific data
        $details["activities"] = DB::table("circle_audit_logs")
            ->where("circle_id", $circle->id)
            ->orderByDesc("created_at")
            ->limit(20)
            ->get()
            ->map(fn($r) => [
                "id" => $r->id,
                "event_type" => $r->event_type,
                "description" => $r->description,
                "created_at" => $r->created_at,
            ])
            ->all();

        $details["whispers"] = DB::table("circle_whispers")
            ->where("circle_id", $circle->id)
            ->orderByDesc("created_at")
            ->limit(10)
            ->get()
            ->all();

        // جلب المهام المسندة (إن وُجدت)
        if (class_exists("\App\Models\Circles\CircleTask")) {
            $details["tasks"] = DB::table("circle_tasks")
                ->join("circle_task_assignments", "circle_tasks.id", "=", "circle_task_assignments.task_id")
                ->where("circle_tasks.circle_id", $circle->id)
                ->where("circle_task_assignments.user_id", $userId)
                ->select("circle_tasks.uuid as id", "circle_tasks.title", "circle_tasks.target_value as target", "circle_tasks.priority", "circle_task_assignments.status", "circle_task_assignments.user_id as assigned_to_user_id", "circle_task_assignments.completed_at")
                ->get();
        } else {
            $details["tasks"] = [];
        }

        return response()->json([
            "success" => true,
            "data" => $details,
        ]);
    }

    // GET /api/v1/circles/{uuid}/members
    public function members(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $this->logRequest("GET", "members", ["uuid" => $uuid, "user_id" => $userId]);

        $circle = Circle::where("uuid", $uuid)->firstOrFail();

        // Verify membership
        $isMember = $circle->members()->where("user_id", $userId)->where("status", "active")->exists();
        if (!$isMember) {
            abort(403, "You are not a member of this circle");
        }

        $members = DB::table("circle_members")
            ->join("app_users", "app_users.id", "=", "circle_members.user_id")
            ->where("circle_members.circle_id", $circle->id)
            ->where("circle_members.status", "active")
            ->select([
                "app_users.id",
                "app_users.name",
                "app_users.email",
                "app_users.phone",
                "app_users.locale",
                "circle_members.role",
                "circle_members.relationship",
                "circle_members.joined_at",
            ])
            ->orderByRaw("FIELD(circle_members.role, 'owner', 'admin', 'member')")
            ->orderBy("circle_members.joined_at")
            ->get();

        return response()->json([
            "success" => true,
            "data" => $members,
        ]);
    }

    // GET /api/v1/circles/{uuid}/activities
    public function activities(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $this->logRequest("GET", "activities", ["uuid" => $uuid, "user_id" => $userId]);

        $circle = Circle::where("uuid", $uuid)->firstOrFail();
        $isMember = $circle->members()->where("user_id", $userId)->where("status", "active")->exists();
        if (!$isMember) abort(403);

        $activities = DB::table("circle_audit_logs")
            ->where("circle_id", $circle->id)
            ->orderByDesc("created_at")
            ->limit(50)
            ->get()
            ->map(fn ($r) => [
                "id" => $r->id,
                "event_type" => $r->event_type,
                "description" => $r->description,
                "actor_id" => $r->actor_id,
                "metadata" => json_decode($r->metadata ?? "{}", true),
                "created_at" => $r->created_at,
            ]);

        return response()->json([
            "success" => true,
            "data" => $activities,
        ]);
    }

    // GET /api/v1/circles/{uuid}/whispers
    public function whispers(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $this->logRequest("GET", "whispers", ["uuid" => $uuid, "user_id" => $userId]);

        $circle = Circle::where("uuid", $uuid)->firstOrFail();
        $isMember = $circle->members()->where("user_id", $userId)->where("status", "active")->exists();
        if (!$isMember) abort(403);

        $whispers = DB::table("circle_whispers")
            ->where("circle_id", $circle->id)
            ->orderByDesc("created_at")
            ->limit(50)
            ->get()
            ->map(fn ($r) => [
                "uuid" => $r->uuid,
                "sender_id" => $r->sender_id,
                "template_key" => $r->template_key,
                "message_text" => $r->message_text,
                "is_anonymous" => (bool) $r->is_anonymous,
                "created_at" => $r->created_at,
            ]);

        return response()->json([
            "success" => true,
            "data" => $whispers,
        ]);
    }

    // --- WHISPERS ---

    public function whisperTemplates()
    {
        return response()->json([
            "success" => true,
            "data" => $this->whispers->listTemplates(),
        ]);
    }

    public function sendWhisper(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $circle = Circle::where("uuid", $uuid)->firstOrFail();
        $data = $request->validate([
            "template_key" => "required|string|max:50",
            "custom_text" => "nullable|string|max:300",
            "recipient_ids" => "nullable|array",
            "recipient_ids.*" => "integer",
        ]);

        $result = $this->whispers->send(
            $circle->id,
            $userId,
            $data["template_key"],
            $data["custom_text"] ?? null,
            $data["recipient_ids"] ?? null
        );

        return response()->json(["success" => true, "data" => $result], 201);
    }

    // --- TASKS ---

    public function createTask(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $circle = Circle::where("uuid", $uuid)->firstOrFail();
        $data = $request->validate([
            "title" => "required|string|max:150",
            "description" => "nullable|string|max:500",
            "task_type" => "nullable|in:quran,adhkar,dua,custom",
            "target_value" => "nullable|integer|min:1",
            "target_unit" => "nullable|in:pages,times,minutes",
            "xp_reward" => "nullable|integer|min:0|max:500",
            "due_at" => "nullable|date",
            "priority" => "nullable|in:low,normal,high",
            "assigned_to" => "nullable|array",
            "assigned_to.*" => "integer",
        ]);
        
        $task = $this->tasks->create($circle->id, $userId, $data);
        
        return response()->json(["success" => true, "data" => [
            "uuid" => $task->uuid, 
            "title" => $task->title, 
            "assignments_count" => $task->assignments->count(),
        ]], 201);
    }

    public function listTasks(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $circle = Circle::where("uuid", $uuid)->firstOrFail();
        return response()->json(["success" => true, "data" => $this->tasks->list($circle->id, $userId)]);
    }

    public function tasksOverview(Request $request, string $uuid)
    {
        $userId = $this->user($request);
        $circle = Circle::where("uuid", $uuid)->firstOrFail();
        return response()->json(["success" => true, "data" => $this->tasks->overview($circle->id, $userId)]);
    }

    public function completeTask(Request $request, string $taskUuid)
    {
        $userId = $this->user($request);
        $task = CircleTask::where("uuid", $taskUuid)->firstOrFail();
        
        // التحقق من أن المهمة مسندة لهذا المستخدم تحديداً
        $assignment = \App\Models\Circles\CircleTaskAssignment::where("task_id", $task->id)->where("user_id", $userId)->first();
        if (!$assignment) {
            return response()->json(["success" => false, "message" => "هذه المهمة غير مسندة إليك."], 403);
        }
        
        if ($assignment->status === "completed") {
            return response()->json(["success" => false, "message" => "تم إنجاز هذه المهمة سابقاً."], 409);
        }

        $data = $request->validate(["notes" => "nullable|string|max:300"]);
        $assignment = $this->tasks->complete($task->id, $userId, $data["notes"] ?? null);
        
        return response()->json(["success" => true, "data" => [
            "task_id" => $task->uuid,
            "status" => $assignment->status,
            "completed_at" => $assignment->completed_at?->toIso8601String(),
        ]]);
    }
    public function registerPush(Request $request)
    {
        $userId = $this->user($request);
        $data = $request->validate([
            'installation_id' => 'required|string|max:191',
            'platform' => 'nullable|string|max:20',
            'app_version' => 'nullable|string|max:50',
        ]);
        
        DB::table('app_user_push_installations')->updateOrInsert(
            ['installation_id' => $data['installation_id']],
            [
                'app_user_id' => $userId,
                'platform' => $data['platform'] ?? 'android',
                'app_version' => $data['app_version'] ?? null,
                'last_seen_at' => now(),
                'created_at' => now(),
                'updated_at' => now(),
            ]
        );
        
        return response()->json(['success' => true, 'message' => 'تم تسجيل الجهاز']);
    }

    public function unregisterPush(Request $request, string $installationId)
    {
        $userId = $this->user($request);
        DB::table('app_user_push_installations')
            ->where('app_user_id', $userId)
            ->where('installation_id', $installationId)
            ->delete();
            
        return response()->json(['success' => true, 'message' => 'تم إلغاء تسجيل الجهاز']);
    }
}