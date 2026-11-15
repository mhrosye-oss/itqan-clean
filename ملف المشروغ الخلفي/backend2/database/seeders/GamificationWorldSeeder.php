<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class GamificationWorldSeeder extends Seeder
{
    public function run(): void
    {
        $now = now();
        $worlds = [
            ['world_key' => 'beginning',   'name' => 'عالم البدايات',      'description' => 'المراحل 1-10: تعلم الأساسيات', 'sort_order' => 1],
            ['world_key' => 'growth',      'name' => 'عالم النمو والثبات', 'description' => 'المراحل 11-20: بناء العادة',   'sort_order' => 2],
            ['world_key' => 'empowerment', 'name' => 'عالم التمكين',       'description' => 'المراحل 21-30: الإتقان',       'sort_order' => 3],
        ];
        foreach ($worlds as $w) {
            DB::table('gamification_worlds')->updateOrInsert(
                ['world_key' => $w['world_key']],
                $w + ['is_active' => true, 'created_at' => $now, 'updated_at' => $now]
            );
        }
    }
}
