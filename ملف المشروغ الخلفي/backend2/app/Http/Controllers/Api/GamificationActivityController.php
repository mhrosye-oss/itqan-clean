<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Services\Gamification\GamificationEngine;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

class GamificationActivityController extends Controller
{
    public function __construct(
        private readonly GamificationEngine $engine
    ) {}

    public function store(Request $request)
    {
        $user = $request->attributes->get('app_user');
        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'المستخدم غير مصادق عليه.',
            ], 401);
        }

        $validated = $request->validate([
            'activity_type' => 'required|string|in:quran.reading,adhkar,dua,share',
            'idempotency_key' => 'required|string|uuid',
            'metadata' => 'nullable|array',
            'metadata.pages' => 'nullable|integer|min:1|max:100',
            'metadata.pages_read' => 'nullable|integer|min:1|max:100',
            'metadata.count' => 'nullable|integer|min:1|max:1000',
            'source_type' => 'nullable|string|in:app,quran,adhkar,dua,share',
            'source_id' => 'nullable|integer|min:1',
        ]);

        try {
            $result = $this->engine->recordActivity(
                (int) $user->id,
                $validated['activity_type'],
                $validated['idempotency_key'],
                $validated['metadata'] ?? [],
                $validated['source_type'] ?? null,
                $validated['source_id'] ?? null,
            );
        } catch (ValidationException $e) {
            return response()->json([
                'success' => false,
                'code' => 'ACTIVITY_VALIDATION',
                'message' => $e->getMessage(),
                'errors' => $e->errors(),
            ], 422);
        }

        $activity = $result['activity'] ?? null;

        return response()->json([
            'success' => true,
            'duplicate' => (bool) ($result['duplicate'] ?? false),
            'data' => [
                'activity_id' => $activity->id ?? null,
                'verification_status' => $activity->verification_status ?? null,
                'xp_earned' => (int) ($result['xp_earned'] ?? 0),
                'coins_earned' => (int) ($result['coins_earned'] ?? 0),
                'xp_balance' => (int) ($result['xp_balance'] ?? 0),
                'coin_balance' => (int) ($result['coin_balance'] ?? 0),
                'task_progress' => $result['task_progress'] ?? [],
                'task_rewards' => $result['task_rewards'] ?? [],
                'new_achievements' => $result['new_achievements'] ?? [],
                'stage_progress' => $result['stage_progress'] ?? null,
                'streak' => $result['streak'] ?? null,
            ],
        ], ($result['duplicate'] ?? false) ? 200 : 201);
    }
}
