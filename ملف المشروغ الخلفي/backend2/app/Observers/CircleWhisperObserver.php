<?php
namespace App\Observers;

use App\Models\Circles\CircleWhisper;
use App\Services\NotificationDispatcher;
use Illuminate\Support\Facades\Log;

class CircleWhisperObserver
{
    public function created(CircleWhisper $whisper): void
    {
        try {
            app(NotificationDispatcher::class)->whisperReceived((int) $whisper->id);
        } catch (\Throwable $e) {
            Log::warning('CircleWhisperObserver::created', ['err' => $e->getMessage()]);
        }
    }
}
