<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Gamification\GamificationActivity;
use App\Models\Gamification\GamificationStage;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class GamificationJourneyController extends Controller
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

        $counts = GamificationActivity::query()
            ->where('app_user_id', $userId)
            ->where('verification_status', 'approved')
            ->selectRaw('activity_type, COUNT(*) as total')
            ->groupBy('activity_type')
            ->pluck('total', 'activity_type');

        $stages = GamificationStage::query()
            ->with('world:id,world_key,name,sort_order')
            ->where('is_active', true)
            ->orderBy('stage_number')
            ->get();

        $progressRows = DB::table('gamification_stage_progress')
            ->where('app_user_id', $userId)
            ->get()
            ->keyBy('stage_id');

        $completedCount = 0;
        $currentStage = null;

        $stageData = $stages->map(function ($stage) use (
            $counts,
            $progressRows,
            &$completedCount,
            &$currentStage
        ) {
            $progress = $progressRows->get($stage->id);

            $status = $progress->status ?? 'locked';

            if ($status === 'completed') {
                $completedCount++;
            }

            $requirements = [];
            $totalRatio = 0;
            $requirementCount = 0;
            $allCompleted = true;

            foreach (($stage->requirements ?? []) as $type => $target) {
                $target = max(1, (int) $target);
                $current = (int) ($counts[$type] ?? 0);
                $ratio = min(100, (int) floor(($current / $target) * 100));

                $requirements[$type] = [
                    'current' => min($current, $target),
                    'target' => $target,
                    'percentage' => $ratio,
                    'completed' => $current >= $target,
                ];

                $totalRatio += $ratio;
                $requirementCount++;

                if ($current < $target) {
                    $allCompleted = false;
                }
            }

            $percentage = $requirementCount > 0
                ? (int) floor($totalRatio / $requirementCount)
                : 0;

            if ($status === 'unlocked' && $currentStage === null) {
                $currentStage = [
                    'number' => $stage->stage_number,
                    'key' => $stage->stage_key,
                    'name' => $stage->name,
                    'world' => $stage->world->name,
                ];
            }

            return [
                'id' => $stage->id,
                'number' => $stage->stage_number,
                'key' => $stage->stage_key,
                'name' => $stage->name,
                'description' => $stage->description,
                'world' => [
                    'key' => $stage->world->world_key,
                    'name' => $stage->world->name,
                ],
                'status' => $status,
                'percentage' => $status === 'completed' ? 100 : $percentage,
                'requirements' => $requirements,
                'unlocked_at' => $progress->unlocked_at ?? null,
                'completed_at' => $progress->completed_at ?? null,
            ];
        });

        $unlocked = $stageData->firstWhere('status', 'unlocked');

        $currentWorld = $unlocked['world'] ?? null;

        return response()->json([
            'success' => true,
            'data' => [
                'journey' => [
                    'total_stages' => $stageData->count(),
                    'completed_stages' => $completedCount,
                    'completion_percentage' => $stageData->count()
                        ? (int) floor(
                            ($completedCount / $stageData->count()) * 100
                        )
                        : 0,
                    'current_stage' => $currentStage,
                    'current_world' => $currentWorld,
                ],
                'pillars' => [
                    'quran' => (int) ($counts['quran.reading'] ?? 0),
                    'adhkar' => (int) ($counts['adhkar'] ?? 0),
                    'dua' => (int) ($counts['dua'] ?? 0),
                    'sharing' => (int) ($counts['share'] ?? 0),
                ],
                'worlds' => $stageData
                    ->groupBy(fn ($stage) => $stage['world']['key'])
                    ->map(function ($worldStages) {
                        $first = $worldStages->first();

                        return [
                            'key' => $first['world']['key'],
                            'name' => $first['world']['name'],
                            'stages' => $worldStages->values(),
                            'completed_stages' => $worldStages
                                ->where('status', 'completed')
                                ->count(),
                            'total_stages' => $worldStages->count(),
                        ];
                    })->values(),
            ],
        ]);
    }
}
