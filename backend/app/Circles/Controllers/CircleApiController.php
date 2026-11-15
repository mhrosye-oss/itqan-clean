<?php

namespace App\Circles\Controllers;

use App\Circles\Services\CircleService;
use App\Circles\Services\CircleMembershipService;
use App\Circles\Services\CircleInvitationService;
use App\Circles\Services\CircleActivityService;
use App\Circles\Services\CircleWhisperService;
use App\Http\Controllers\AuthController;
use App\Config\Database;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Exception;
use PDO;

class CircleApiController {
    protected CircleService $circleService;
    protected CircleMembershipService $membershipService;
    protected CircleInvitationService $invitationService;
    protected CircleActivityService $activityService;
    protected CircleWhisperService $whisperService;

    public function __construct() {
        $this->circleService = new CircleService();
        $this->membershipService = new CircleMembershipService();
        $this->invitationService = new CircleInvitationService();
        $this->activityService = new CircleActivityService();
        $this->whisperService = new CircleWhisperService();
    }

    protected function requireUser(Request $request): ?array {
        return AuthController::getAuthenticatedUser($request);
    }

    /**
     * GET /api/v1/circles/my
     */
    public function myCircles(Request $request) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $circles = $this->circleService->getUserCircles((int)$user['id']);
            return Response::json([
                'status' => 'success',
                'data' => $circles
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 400, 'message' => $e->getMessage()]], 400);
        }
    }

    /**
     * POST /api/v1/circles
     */
    public function create(Request $request) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $circle = $this->circleService->createCircle((int)$user['id'], $request->all());
            return Response::json([
                'status' => 'success',
                'data' => $circle
            ], 201);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 422, 'message' => $e->getMessage()]], 422);
        }
    }

    /**
     * GET /api/v1/circles/{uuid}
     */
    public function show(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $details = $this->circleService->getCircleDetails($uuid, (int)$user['id']);
            return Response::json([
                'status' => 'success',
                'data' => $details
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 404, 'message' => $e->getMessage()]], 404);
        }
    }

    /**
     * GET /api/v1/circles/{uuid}/dashboard
     */
    public function dashboard(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $dashboard = $this->circleService->getCircleDashboard($uuid, (int)$user['id']);
            return Response::json([
                'status' => 'success',
                'data' => $dashboard
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 404, 'message' => $e->getMessage()]], 404);
        }
    }

    /**
     * GET /api/v1/circle-types
     */
    public function types(Request $request) {
        $pdo = Database::getConnection();
        $types = $pdo->query("SELECT id, key, name, description FROM circle_types WHERE is_active = 1")->fetchAll();

        // إرفاق العلاقات المتاحة لكل نوع
        foreach ($types as &$t) {
            $stmt = $pdo->prepare("SELECT key, name FROM circle_relationship_types WHERE circle_type_id = ? OR circle_type_id IS NULL");
            $stmt->execute([(int)$t['id']]);
            $t['relationships'] = $stmt->fetchAll();
        }

        return Response::json([
            'status' => 'success',
            'data' => $types
        ]);
    }

    /**
     * GET /api/v1/circles/{uuid}/members
     */
    public function members(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $members = $this->membershipService->getMembers($uuid, (int)$user['id']);
            return Response::json([
                'status' => 'success',
                'data' => $members
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 403, 'message' => $e->getMessage()]], 403);
        }
    }

    /**
     * POST /api/v1/circles/{uuid}/members/profile
     */
    public function createManagedProfile(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $res = $this->membershipService->createManagedProfile($uuid, (int)$user['id'], $request->all());
            return Response::json([
                'status' => 'success',
                'data' => $res
            ], 201);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 422, 'message' => $e->getMessage()]], 422);
        }
    }

    /**
     * POST /api/v1/circles/{uuid}/invitations
     */
    public function createInvitation(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $res = $this->invitationService->createInvitation($uuid, (int)$user['id'], $request->all());
            return Response::json([
                'status' => 'success',
                'data' => $res
            ], 201);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 422, 'message' => $e->getMessage()]], 422);
        }
    }

    /**
     * POST /api/v1/invitations/preview
     */
    public function previewInvitation(Request $request) {
        $token = trim($request->input('code', ''));
        if (empty($token)) {
            return Response::json(['error' => ['status' => 422, 'message' => 'رمز الدعوة مطلوب']], 422);
        }

        try {
            $preview = $this->invitationService->previewInvitation($token);
            return Response::json([
                'status' => 'success',
                'data' => $preview
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 404, 'message' => $e->getMessage()]], 404);
        }
    }

    /**
     * POST /api/v1/invitations/redeem
     */
    public function redeemInvitation(Request $request) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        $token = trim($request->input('code', ''));
        if (empty($token)) {
            return Response::json(['error' => ['status' => 422, 'message' => 'رمز الدعوة مطلوب']], 422);
        }

        try {
            $details = $this->invitationService->redeemInvitation($token, (int)$user['id'], $request->all());
            return Response::json([
                'status' => 'success',
                'data' => $details
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 400, 'message' => $e->getMessage()]], 400);
        }
    }

    /**
     * GET /api/v1/circles/{uuid}/activities
     */
    public function activities(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $activities = $this->activityService->getActivities($uuid, (int)$user['id']);
            return Response::json([
                'status' => 'success',
                'data' => $activities
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 403, 'message' => $e->getMessage()]], 403);
        }
    }

    /**
     * POST /api/v1/circles/{uuid}/activities
     */
    public function createActivity(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $act = $this->activityService->createActivity($uuid, (int)$user['id'], $request->all());
            return Response::json([
                'status' => 'success',
                'data' => $act
            ], 201);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 422, 'message' => $e->getMessage()]], 422);
        }
    }

    /**
     * POST /api/v1/activities/{uuid}/increment
     */
    public function incrementActivity(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        $idempotencyKey = trim($request->input('idempotency_key', ''));
        if (empty($idempotencyKey)) {
            $idempotencyKey = bin2hex(random_bytes(16));
        }
        $step = (int)$request->input('step', 1);

        try {
            $res = $this->activityService->incrementCounter($uuid, (int)$user['id'], $idempotencyKey, $step);
            return Response::json([
                'status' => 'success',
                'data' => $res
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 400, 'message' => $e->getMessage()]], 400);
        }
    }

    /**
     * GET /api/v1/whisper-templates
     */
    public function whisperTemplates(Request $request) {
        $templates = $this->whisperService->getTemplates('all');
        return Response::json([
            'status' => 'success',
            'data' => $templates
        ]);
    }

    /**
     * GET /api/v1/circles/{uuid}/whispers
     */
    public function whispers(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $whispers = $this->whisperService->getActiveWhispers($uuid, (int)$user['id']);
            return Response::json([
                'status' => 'success',
                'data' => $whispers
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 403, 'message' => $e->getMessage()]], 403);
        }
    }

    /**
     * POST /api/v1/circles/{uuid}/whispers
     */
    public function sendWhisper(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        $templateId = (int)$request->input('template_id', 0);
        $recipientUuid = $request->input('recipient_uuid');

        try {
            $w = $this->whisperService->sendWhisper($uuid, (int)$user['id'], $templateId, $recipientUuid);
            return Response::json([
                'status' => 'success',
                'data' => $w
            ], 201);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 422, 'message' => $e->getMessage()]], 422);
        }
    }

    /**
     * POST /api/v1/whispers/{uuid}/respond
     */
    public function respondWhisper(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        $responseKey = trim($request->input('response_key', ''));

        try {
            $res = $this->whisperService->respondWhisper($uuid, (int)$user['id'], $responseKey);
            return Response::json([
                'status' => 'success',
                'data' => $res
            ]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 422, 'message' => $e->getMessage()]], 422);
        }
    }

    /**
     * POST /api/v1/circles/{uuid}/leave
     */
    public function leaveCircle(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $this->membershipService->leaveCircle($uuid, (int)$user['id']);
            return Response::json(['status' => 'success', 'data' => ['message' => 'تمت المغادرة بنجاح']]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 400, 'message' => $e->getMessage()]], 400);
        }
    }

    /**
     * DELETE /api/v1/circles/{uuid}/members/{memberUuid}
     */
    public function removeMember(Request $request, string $uuid, string $memberUuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $this->membershipService->removeMember($uuid, $memberUuid, (int)$user['id']);
            return Response::json(['status' => 'success', 'data' => ['message' => 'تمت إزالة العضو بنجاح']]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 400, 'message' => $e->getMessage()]], 400);
        }
    }

    /**
     * POST /api/v1/circles/{uuid}/members/{memberUuid}/role
     */
    public function assignRole(Request $request, string $uuid, string $memberUuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        $roleKey = trim($request->input('role', ''));
        if (empty($roleKey)) {
            return Response::json(['error' => ['status' => 422, 'message' => 'مفتاح الدور مطلوب']], 422);
        }

        try {
            $this->membershipService->assignRole($uuid, $memberUuid, $roleKey, (int)$user['id']);
            return Response::json(['status' => 'success', 'data' => ['message' => 'تم تعيين الدور بنجاح']]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 400, 'message' => $e->getMessage()]], 400);
        }
    }

    /**
     * DELETE /api/v1/circles/{uuid}  — حذف الدائرة (القائد فقط)
     */
    public function deleteCircle(Request $request, string $uuid) {
        $user = $this->requireUser($request);
        if (!$user) {
            return Response::json(['error' => ['status' => 401, 'message' => 'يرجى تسجيل الدخول']], 401);
        }

        try {
            $pdo = \App\Config\Database::getConnection();
            $stmt = $pdo->prepare("SELECT id, owner_id FROM circles WHERE uuid = ? AND deleted_at IS NULL");
            $stmt->execute([$uuid]);
            $circle = $stmt->fetch();

            if (!$circle) {
                return Response::json(['error' => ['status' => 404, 'message' => 'الدائرة غير موجودة']], 404);
            }
            if ((int)$circle['owner_id'] !== (int)$user['id']) {
                return Response::json(['error' => ['status' => 403, 'message' => 'فقط القائد يمكنه حذف الدائرة']], 403);
            }

            // حذف ناعم — بيانات المستخدمين الأساسية لا تتأثر
            $pdo->prepare("UPDATE circles SET deleted_at = CURRENT_TIMESTAMP, status = 'deleted' WHERE id = ?")
                ->execute([(int)$circle['id']]);

            return Response::json(['status' => 'success', 'data' => ['message' => 'تم حذف الدائرة']]);
        } catch (Exception $e) {
            return Response::json(['error' => ['status' => 500, 'message' => $e->getMessage()]], 500);
        }
    }
}
