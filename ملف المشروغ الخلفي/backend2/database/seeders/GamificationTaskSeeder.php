<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class GamificationTaskSeeder extends Seeder
{
    public function run(): void
    {
        $now = now();
        $tasks = [
            ['task_key' => 'core_first_quran', 'title' => 'أول صفحة قرآن',  'pillar' => 'quran',  'cadence' => 'core',   'metric_key' => 'quran.reading', 'target_value' => 1,  'xp_reward' => 20,  'coin_reward' => 2, 'is_repeatable' => false, 'sort_order' => 1,  'description' => 'اقرأ أول صفحة'],
            ['task_key' => 'core_first_adhkar','title' => 'أول ذكر',         'pillar' => 'adhkar', 'cadence' => 'core',   'metric_key' => 'adhkar',        'target_value' => 1,  'xp_reward' => 15,  'coin_reward' => 2, 'is_repeatable' => false, 'sort_order' => 2,  'description' => 'اذكر الله مرة'],
            ['task_key' => 'core_first_dua',   'title' => 'أول دعاء',        'pillar' => 'dua',    'cadence' => 'core',   'metric_key' => 'dua',           'target_value' => 1,  'xp_reward' => 15,  'coin_reward' => 2, 'is_repeatable' => false, 'sort_order' => 3,  'description' => 'ادعُ الله مرة'],
            ['task_key' => 'daily_quran_5',    'title' => '5 صفحات قرآن',    'pillar' => 'quran',  'cadence' => 'daily',  'metric_key' => 'quran.reading', 'target_value' => 5,  'xp_reward' => 25,  'coin_reward' => 3, 'is_repeatable' => true,  'sort_order' => 10, 'description' => '5 صفحات يومياً'],
            ['task_key' => 'daily_adhkar_10',  'title' => '10 أذكار',         'pillar' => 'adhkar', 'cadence' => 'daily',  'metric_key' => 'adhkar',        'target_value' => 10, 'xp_reward' => 20,  'coin_reward' => 2, 'is_repeatable' => true,  'sort_order' => 11, 'description' => '10 أذكار يومياً'],
            ['task_key' => 'daily_dua_5',      'title' => '5 أدعية',          'pillar' => 'dua',    'cadence' => 'daily',  'metric_key' => 'dua',           'target_value' => 5,  'xp_reward' => 20,  'coin_reward' => 2, 'is_repeatable' => true,  'sort_order' => 12, 'description' => '5 أدعية يومياً'],
            ['task_key' => 'weekly_quran_35',  'title' => '35 صفحة قرآن',    'pillar' => 'quran',  'cadence' => 'weekly', 'metric_key' => 'quran.reading', 'target_value' => 35, 'xp_reward' => 100, 'coin_reward' => 10,'is_repeatable' => true,  'sort_order' => 20, 'description' => '35 صفحة أسبوعياً'],
            ['task_key' => 'weekly_adhkar_50', 'title' => '50 ذكراً',         'pillar' => 'adhkar', 'cadence' => 'weekly', 'metric_key' => 'adhkar',        'target_value' => 50, 'xp_reward' => 80,  'coin_reward' => 8, 'is_repeatable' => true,  'sort_order' => 21, 'description' => '50 ذكراً أسبوعياً'],
            ['task_key' => 'weekly_share_3',   'title' => '3 مشاركات خير',   'pillar' => 'share',  'cadence' => 'weekly', 'metric_key' => 'share',         'target_value' => 3,  'xp_reward' => 40,  'coin_reward' => 5, 'is_repeatable' => true,  'sort_order' => 22, 'description' => '3 مشاركات أسبوعياً'],
        ];
        foreach ($tasks as $t) {
            DB::table('gamification_tasks')->updateOrInsert(
                ['task_key' => $t['task_key']],
                $t + ['is_active' => true, 'metadata' => null, 'created_at' => $now, 'updated_at' => $now]
            );
        }
    }
}
