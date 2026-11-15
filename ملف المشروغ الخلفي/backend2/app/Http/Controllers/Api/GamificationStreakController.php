<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Services\Gamification\GamificationStreakService;
use Illuminate\Http\Request;

class GamificationStreakController extends Controller
{
    public function index(
        Request $request,
        GamificationStreakService $service
    ) {
        $user = $request->attributes->get('app_user');

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'المستخدم غير مصادق عليه.',
            ], 401);
        }

        return response()->json([
            'success' => true,
            'data' => $service->summary((int) $user->id),
        ]);
    }
}
