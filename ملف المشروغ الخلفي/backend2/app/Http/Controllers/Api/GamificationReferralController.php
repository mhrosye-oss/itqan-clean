<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Services\Gamification\GamificationReferralService;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

class GamificationReferralController extends Controller
{
    public function index(
        Request $request,
        GamificationReferralService $service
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

    public function visit(
        Request $request,
        GamificationReferralService $service
    ) {
        $validated = $request->validate([
            'code' => ['required', 'string', 'max:32'],
            'source' => ['nullable', 'string', 'max:50'],
        ]);

        $valid = $service->recordVisit(
            $validated['code'],
            $validated['source'] ?? null
        );

        return response()->json([
            'success' => $valid,
            'message' => $valid
                ? 'تم تسجيل زيارة رابط الإحالة.'
                : 'رابط الإحالة غير صالح.',
        ], $valid ? 200 : 404);
    }

    public function attribute(
        Request $request,
        GamificationReferralService $service
    ) {
        $user = $request->attributes->get('app_user');

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'المستخدم غير مصادق عليه.',
            ], 401);
        }

        // Accept `code` (matches visit endpoint) and `referral_code` (backward compat).
        $validated = $request->validate([
            'code' => ['required_without:referral_code', 'string', 'max:32'],
            'referral_code' => ['required_without:code', 'string', 'max:32'],
        ]);

        $referralCode = $validated['code'] ?? $validated['referral_code'];

        try {
            $result = $service->attributeRegistration(
                (int) $user->id,
                $referralCode
            );

            return response()->json([
                'success' => true,
                'data' => $result,
            ]);
        } catch (ValidationException $exception) {
            throw $exception;
        }
    }
}
