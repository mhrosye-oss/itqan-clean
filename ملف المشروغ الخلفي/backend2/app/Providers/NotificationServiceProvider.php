<?php
namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Log;

class NotificationServiceProvider extends ServiceProvider
{
    public function boot(): void
    {
        $map = [
            'App\\Models\\Circles\\CircleMember'  => 'App\\Observers\\CircleMemberObserver',
            'App\\Models\\Circles\\CircleWhisper' => 'App\\Observers\\CircleWhisperObserver',
            'App\\Models\\Circles\\CircleDirectInvitation' => 'App\\Observers\\CircleDirectInvitationObserver',
        ];

        foreach ($map as $model => $observer) {
            if (class_exists($model) && class_exists($observer)) {
                try {
                    $model::observe($observer);
                } catch (\Throwable $e) {
                    Log::warning('Observer registration failed', [
                        'model' => $model, 'observer' => $observer, 'err' => $e->getMessage(),
                    ]);
                }
            }
        }
    }
}
