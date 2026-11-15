<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use UnitEnum;

class GamificationAnalytics extends Page
{
    protected static string|UnitEnum|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'مركز التحليلات';

    protected static ?string $title = 'مركز تحليلات التحفيز';

    protected static ?int $navigationSort = 50;

    protected string $view = 'filament.pages.gamification-analytics';

    protected static ?string $slug = 'gamification-analytics';

    private function hasTable(string $table): bool
    {
        return Schema::hasTable($table);
    }

    public function getViewData(): array
    {
        $activitiesAvailable = $this->hasTable('gamification_activities');
        $xpAvailable = $this->hasTable('gamification_xp_transactions');
        $coinsAvailable = $this->hasTable('gamification_coin_transactions');
        $stagesAvailable = $this->hasTable('gamification_stage_progress')
            && $this->hasTable('gamification_stages');
        $tasksAvailable = $this->hasTable('gamification_task_progress')
            && $this->hasTable('gamification_tasks');

        $activities = collect();
        $dailyActivities = collect();
        $activeUsers = 0;
        $totalActivities = 0;
        $xpGranted = 0;
        $coinsGranted = 0;
        $stageDistribution = collect();
        $topTasks = collect();

        if ($activitiesAvailable) {
            $activities = DB::table('gamification_activities')
                ->select('activity_type', DB::raw('COUNT(*) as total'))
                ->groupBy('activity_type')
                ->orderByDesc('total')
                ->get();

            $totalActivities = (int) DB::table('gamification_activities')
                ->count();

            $activeUsers = (int) DB::table('gamification_activities')
                ->distinct('app_user_id')
                ->count('app_user_id');

            $dailyActivities = DB::table('gamification_activities')
                ->select(
                    DB::raw('DATE(recorded_at) as activity_day'),
                    DB::raw('COUNT(*) as total')
                )
                ->where('recorded_at', '>=', now()->subDays(6)->startOfDay())
                ->groupBy(DB::raw('DATE(recorded_at)'))
                ->orderBy('activity_day')
                ->get();
        }

        if ($xpAvailable) {
            $xpGranted = (int) DB::table('gamification_xp_transactions')
                ->where('amount', '>', 0)
                ->sum('amount');
        }

        if ($coinsAvailable) {
            $coinsGranted = (int) DB::table('gamification_coin_transactions')
                ->where('amount', '>', 0)
                ->sum('amount');
        }

        if ($stagesAvailable) {
            $stageDistribution = DB::table('gamification_stage_progress')
                ->join(
                    'gamification_stages',
                    'gamification_stage_progress.stage_id',
                    '=',
                    'gamification_stages.id'
                )
                ->select(
                    'gamification_stages.world_id',
                    DB::raw('COUNT(DISTINCT gamification_stage_progress.app_user_id) as users')
                )
                ->whereIn(
                    'gamification_stage_progress.status',
                    ['unlocked', 'completed']
                )
                ->groupBy('gamification_stages.world_id')
                ->orderBy('gamification_stages.world_id')
                ->get();
        }

        if ($tasksAvailable) {
            $topTasks = DB::table('gamification_task_progress')
                ->join(
                    'gamification_tasks',
                    'gamification_task_progress.task_id',
                    '=',
                    'gamification_tasks.id'
                )
                ->select(
                    'gamification_tasks.title',
                    DB::raw('COUNT(*) as completions')
                )
                ->where('gamification_task_progress.status', 'completed')
                ->groupBy('gamification_tasks.id', 'gamification_tasks.title')
                ->orderByDesc('completions')
                ->limit(10)
                ->get();
        }

        $worldNames = [
            1 => 'عالم البدايات',
            2 => 'عالم النمو والثبات',
            3 => 'عالم التمكين',
        ];

        $stageDistribution = $stageDistribution->map(function ($row) use ($worldNames) {
            $row->world_name = $worldNames[$row->world_id] ?? 'عالم آخر';
            return $row;
        });

        $pillarNames = [
            'quran.reading' => 'القرآن الكريم',
            'adhkar' => 'الأذكار',
            'dua' => 'الأدعية',
            'share' => 'مشاركة الخير',
        ];

        $activities = $activities->map(function ($row) use ($pillarNames) {
            $row->label = $pillarNames[$row->activity_type] ?? $row->activity_type;
            return $row;
        });

        return [
            'stats' => [
                'active_users' => $activeUsers,
                'total_activities' => $totalActivities,
                'xp_granted' => $xpGranted,
                'coins_granted' => $coinsGranted,
            ],
            'activities' => $activities,
            'dailyActivities' => $dailyActivities,
            'stageDistribution' => $stageDistribution,
            'topTasks' => $topTasks,
            'availability' => [
                'activities' => $activitiesAvailable,
                'xp' => $xpAvailable,
                'coins' => $coinsAvailable,
                'stages' => $stagesAvailable,
                'tasks' => $tasksAvailable,
            ],
        ];
    }
}
