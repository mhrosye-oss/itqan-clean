<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\WaqfStat;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class WaqfApiController extends Controller
{
    private function currentUserId(Request $request): string
    {
        return (string) $request->attributes->get('app_user')->id;
    }

    private function withUserLock(string $userId, callable $callback)
    {
        $lockName = 'itqan_waqf_' . $userId;

        $lock = DB::selectOne(
            'SELECT GET_LOCK(?, 5) AS acquired',
            [$lockName]
        );

        if ((int) ($lock->acquired ?? 0) !== 1) {
            abort(503, 'تعذر الوصول إلى إحصائيات الوقف حالياً.');
        }

        try {
            return DB::transaction($callback);
        } finally {
            DB::selectOne('SELECT RELEASE_LOCK(?)', [$lockName]);
        }
    }

    private function getOrCreateStats(string $userId): WaqfStat
    {
        return WaqfStat::firstOrCreate(
            ['user_id' => $userId],
            [
                'ayahs_read' => 0,
                'khatmahs_completed' => 0,
                'tasbih_count' => 0,
            ]
        );
    }

    private function formatStats(WaqfStat $stats): array
    {
        return [
            'ayahs_read' => (int) $stats->ayahs_read,
            'khatmahs_completed' => (int) $stats->khatmahs_completed,
            'tasbih_count' => (int) $stats->tasbih_count,
        ];
    }

    public function stats(Request $request)
    {
        $userId = $this->currentUserId($request);

        $stats = $this->withUserLock(
            $userId,
            fn() => $this->getOrCreateStats($userId)
        );

        return response()->json([
            'success' => true,
            'data' => $this->formatStats($stats),
        ]);
    }

    public function addActivity(Request $request)
    {
        $data = $request->validate([
            'type' => ['required', 'in:ayah,tasbih,khatmah'],
            'amount' => ['sometimes', 'integer', 'min:1', 'max:10000'],
        ]);

        $userId = $this->currentUserId($request);

        $fields = [
            'ayah' => 'ayahs_read',
            'tasbih' => 'tasbih_count',
            'khatmah' => 'khatmahs_completed',
        ];

        $field = $fields[$data['type']];
        $amount = $data['amount'] ?? 1;

        $stats = $this->withUserLock($userId, function () use (
            $userId,
            $field,
            $amount
        ) {
            $stats = $this->getOrCreateStats($userId);
            $stats->increment($field, $amount);

            return $stats->fresh();
        });

        return response()->json([
            'success' => true,
            'message' => 'تم تحديث إحصائيات الوقف.',
            'data' => $this->formatStats($stats),
        ]);
    }
}
