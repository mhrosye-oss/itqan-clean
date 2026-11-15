<?php
namespace App\Observers;

use App\Models\Circles\CircleDirectInvitation;
use App\Services\NotificationDispatcher;
use Illuminate\Support\Facades\Log;

class CircleDirectInvitationObserver
{
    public function created(CircleDirectInvitation $invitation): void
    {
        try {
            app(NotificationDispatcher::class)->directInvitationReceived((int) $invitation->id);
        } catch (\Throwable $e) {
            Log::warning('CircleDirectInvitationObserver::created', ['err' => $e->getMessage()]);
        }
    }
}
