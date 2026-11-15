<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class GamificationStageSeeder extends Seeder
{
    public function run(): void
    {
        $now = now();
        $worldIds = DB::table('gamification_worlds')->pluck('id', 'world_key')->toArray();
        if (empty($worldIds)) {
            throw new \RuntimeException('Worlds must be seeded first.');
        }

        $sequence = ['beginning', 'growth', 'empowerment'];
        $stageNum = 0;

        foreach ($sequence as $wKey) {
            for ($i = 1; $i <= 10; $i++) {
                $stageNum++;
                $requirements = [
                    'quran.reading' => 5 * $stageNum,
                    'adhkar'        => 5 * $stageNum,
                    'dua'           => 3 * $stageNum,
                ];
                if ($stageNum % 5 === 0) {
                    $requirements['share'] = (int) ($stageNum / 5);
                }

                DB::table('gamification_stages')->updateOrInsert(
                    ['stage_key' => "stage_$stageNum"],
                    [
                        'world_id'     => $worldIds[$wKey],
                        'stage_number' => $stageNum,
                        'stage_key'    => "stage_$stageNum",
                        'name'         => "المرحلة $stageNum",
                        'description'  => "أهداف المرحلة $stageNum",
                        'requirements' => json_encode($requirements, JSON_UNESCAPED_UNICODE),
                        'sort_order'   => $stageNum,
                        'is_active'    => true,
                        'created_at'   => $now,
                        'updated_at'   => $now,
                    ]
                );
            }
        }
    }
}
