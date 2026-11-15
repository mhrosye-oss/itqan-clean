<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class GamificationAchievementController extends Controller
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

        $items = DB::table('gamification_achievements as a')
            ->leftJoin('gamification_user_achievements as ua', function ($join) use ($userId) {
                $join->on('ua.achievement_id', '=', 'a.id')
                    ->where('ua.app_user_id', '=', $userId);
            })
            ->where('a.is_active', true)
            ->orderBy('a.sort_order')
            ->get([
                'a.id',
                'a.achievement_key',
                'a.title',
                'a.description',
                'a.pillar',
                'a.rarity',
                'a.icon',
                'ua.earned_at',
            ]);

        return response()->json([
            'success' => true,
            'data' => [
                'total' => $items->count(),
                'earned' => $items->whereNotNull('earned_at')->count(),
                'achievements' => $items->map(fn ($item) => [
                    'id' => $item->id,
                    'key' => $item->achievement_key,
                    'title' => $item->title,
                    'description' => $item->description,
                    'pillar' => $item->pillar,
                    'rarity' => $item->rarity,
                    'icon' => $item->icon,
                    'is_earned' => $item->earned_at !== null,
                    'earned_at' => $item->earned_at,
                ])->values(),
            ],
        ]);
    }
}
