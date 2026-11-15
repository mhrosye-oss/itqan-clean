<?php

namespace App\Services\Gamification;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class GamificationSecurityService
{
    public function log(
        int $userId,
        string $eventKey,
        ?string $activityType = null,
        array $details = [],
        string $severity = 'warning'
    ): void {
        if (!Schema::hasTable('gamification_security_events')) {
            return;
        }

        DB::table('gamification_security_events')->insert([
            'app_user_id' => $userId,
            'activity_type' => $activityType,
            'event_key' => $eventKey,
            'severity' => $severity,
            'details' => json_encode($details),
            'created_at' => now(),
        ]);
    }
}
