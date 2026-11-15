<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Services\Gamification\LevelResolver;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class GamificationProfileController extends Controller
{
    public function __construct(private readonly LevelResolver $levels) {}

    public function index(Request $request)
    {
        $user = $request->attributes->get('app_user');
        if (!$user) {
            return response()->json(['success' => false, 'message' => 'المستخدم غير مصادق عليه.'], 401);
        }
        $uid = (int) $user->id;

        $xp = (int) (DB::table('gamification_xp_wallets')->where('app_user_id', $uid)->value('balance') ?? 0);
        $coins = (int) (DB::table('gamification_coin_wallets')->where('app_user_id', $uid)->value('balance') ?? 0);
        $level = $this->levels->forXp($xp);

        $achievementsEarned = (int) DB::table('gamification_user_achievements')->where('app_user_id', $uid)->count();
        $achievementsTotal = (int) DB::table('gamification_achievements')->where('is_active', true)->count();

        $tasksCompleted = (int) DB::table('gamification_task_progress')->where('app_user_id', $uid)->where('status', 'completed')->count();
        $tasksTotal = (int) DB::table('gamification_tasks')->where('is_active', true)->count();

        $streak = DB::table('gamification_user_streaks')->where('app_user_id', $uid)->first();
        $today = now()->toDateString();

        $counts = DB::table('gamification_activities')
            ->where('app_user_id', $uid)
            ->where('verification_status', 'approved')
            ->selectRaw('activity_type, COUNT(*) as total')
            ->groupBy('activity_type')
            ->pluck('total', 'activity_type');

        return response()->json([
            'success' => true,
            'data' => [
                'user' => [
                    'id' => (int) $user->id,
                    'name' => (string) $user->name,
                    'phone' => $user->phone ?? null,
                    'member_since' => $user->created_at ?? null,
                ],
                'stats' => [
                    'total_xp' => $xp,
                    'total_coins' => $coins,
                    'level' => $level,
                    'achievements' => ['earned' => $achievementsEarned, 'total' => $achievementsTotal],
                    'tasks' => ['completed_total' => $tasksCompleted, 'total_available' => $tasksTotal],
                    'streak' => [
                        'current' => (int) ($streak->current_streak ?? 0),
                        'longest' => (int) ($streak->longest_streak ?? 0),
                        'last_active_date' => $streak->last_active_date ?? null,
                        'active_today' => ($streak->last_active_date ?? null) === $today,
                    ],
                    'pillars' => [
                        'quran' => (int) ($counts['quran.reading'] ?? 0),
                        'adhkar' => (int) ($counts['adhkar'] ?? 0),
                        'dua' => (int) ($counts['dua'] ?? 0),
                        'sharing' => (int) ($counts['share'] ?? 0),
                    ],
                ],
            ],
        ]);
    }
}
