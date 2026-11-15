<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Services\Gamification\LevelResolver;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class GamificationLeaderboardController extends Controller
{
    public function __construct(private readonly LevelResolver $levels) {}

    public function index(Request $request)
    {
        $user = $request->attributes->get('app_user');
        if (!$user) {
            return response()->json(['success' => false, 'message' => 'المستخدم غير مصادق عليه.'], 401);
        }
        $uid = (int) $user->id;
        $limit = (int) $request->query('limit', 10);
        $limit = max(1, min(50, $limit));

        $top = DB::table('gamification_xp_wallets as w')
            ->join('app_users as u', 'u.id', '=', 'w.app_user_id')
            ->where('w.balance', '>', 0)
            ->orderByDesc('w.balance')
            ->orderBy('u.id')
            ->limit($limit)
            ->get(['u.id as user_id', 'u.name', 'w.balance']);

        $topRows = $top->values()->map(function ($row, $idx) {
            $xp = (int) $row->balance;
            $lvl = $this->levels->forXp($xp);
            return [
                'rank' => $idx + 1,
                'user_id' => (int) $row->user_id,
                'name' => (string) $row->name,
                'level' => $lvl['number'],
                'level_title' => $lvl['title'],
                'score' => $xp,
            ];
        })->all();

        $meXp = (int) (DB::table('gamification_xp_wallets')->where('app_user_id', $uid)->value('balance') ?? 0);
        $myLevel = $this->levels->forXp($meXp);
        $higherCount = (int) DB::table('gamification_xp_wallets')->where('balance', '>', $meXp)->count();
        $myRank = $meXp > 0 ? $higherCount + 1 : null;

        return response()->json([
            'success' => true,
            'data' => [
                'score_type' => 'xp',
                'period' => 'all_time',
                'top' => $topRows,
                'me' => [
                    'rank' => $myRank,
                    'user_id' => $uid,
                    'name' => (string) $user->name,
                    'level' => $myLevel['number'],
                    'level_title' => $myLevel['title'],
                    'score' => $meXp,
                    'in_top' => collect($topRows)->contains(fn ($r) => $r['user_id'] === $uid),
                ],
            ],
        ]);
    }
}
