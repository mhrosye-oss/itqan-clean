<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class GamificationAchievementSeeder extends Seeder
{
    public function run(): void
    {
        $now = now();
        $achievements = [
            ['achievement_key' => 'first_quran',  'title' => 'أول قراءة',    'pillar' => 'quran',   'rarity' => 'common',    'requirements' => ['quran.reading' => 1],  'sort_order' => 1],
            ['achievement_key' => 'first_adhkar', 'title' => 'أول ذكر',      'pillar' => 'adhkar',  'rarity' => 'common',    'requirements' => ['adhkar' => 1],         'sort_order' => 2],
            ['achievement_key' => 'first_dua',    'title' => 'أول دعاء',     'pillar' => 'dua',     'rarity' => 'common',    'requirements' => ['dua' => 1],            'sort_order' => 3],
            ['achievement_key' => 'quran_30',     'title' => 'قارئ منتظم',   'pillar' => 'quran',   'rarity' => 'rare',      'requirements' => ['quran.reading' => 30], 'sort_order' => 10],
            ['achievement_key' => 'adhkar_100',   'title' => 'حافظ الأذكار', 'pillar' => 'adhkar',  'rarity' => 'rare',      'requirements' => ['adhkar' => 100],       'sort_order' => 11],
            ['achievement_key' => 'dua_50',       'title' => 'داعي الخير',    'pillar' => 'dua',     'rarity' => 'rare',      'requirements' => ['dua' => 50],           'sort_order' => 12],
            ['achievement_key' => 'share_5',      'title' => 'مشارك',        'pillar' => 'share',   'rarity' => 'common',    'requirements' => ['share' => 5],          'sort_order' => 13],
            ['achievement_key' => 'total_100',    'title' => 'النشيط',       'pillar' => 'general', 'rarity' => 'epic',      'requirements' => ['_total' => 100],       'sort_order' => 20],
            ['achievement_key' => 'total_500',    'title' => 'المثابر',      'pillar' => 'general', 'rarity' => 'legendary', 'requirements' => ['_total' => 500],       'sort_order' => 21],
        ];
        foreach ($achievements as $a) {
            DB::table('gamification_achievements')->updateOrInsert(
                ['achievement_key' => $a['achievement_key']],
                [
                    'achievement_key' => $a['achievement_key'],
                    'title'           => $a['title'],
                    'description'     => $a['title'],
                    'pillar'          => $a['pillar'],
                    'rarity'          => $a['rarity'],
                    'icon'            => null,
                    'requirements'    => json_encode($a['requirements'], JSON_UNESCAPED_UNICODE),
                    'is_active'       => true,
                    'sort_order'      => $a['sort_order'],
                    'created_at'      => $now,
                    'updated_at'      => $now,
                ]
            );
        }
    }
}
