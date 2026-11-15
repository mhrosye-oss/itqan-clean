<?php
namespace App\Services;

use App\Models\NotificationLog;
use App\Models\NotificationTemplate;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Kreait\Firebase\Contract\Messaging;
use Kreait\Firebase\Factory;
use Kreait\Firebase\Messaging\CloudMessage;
use Kreait\Firebase\Messaging\Notification as FbNotification;

class PushNotificationService
{
    protected ?Messaging $messaging = null;
    protected ?string $initError = null;
    protected bool $attempted = false;

    protected function messaging(): ?Messaging
    {
        if ($this->attempted) return $this->messaging;
        $this->attempted = true;

        try {
            $credentials = config('firebase.credentials');
            if (!$credentials || !is_file($credentials)) {
                $this->initError = 'Firebase credentials file not found';
                return null;
            }
            $this->messaging = (new Factory)->withServiceAccount($credentials)->createMessaging();
        } catch (\Throwable $e) {
            $this->initError = $e->getMessage();
        }
        return $this->messaging;
    }

    public function isReady(): bool { return $this->messaging() !== null; }
    public function getInitError(): ?string { return $this->initError; }
    public function getCredentialsPath(): ?string { return config('firebase.credentials'); }

    public function render(string $template, array $vars = [], string $locale = 'ar'): string
    {
        $decoded = json_decode($template, true);
        if (is_array($decoded)) {
            $template = $decoded[$locale] ?? $decoded['ar'] ?? (reset($decoded) ?: $template);
        }
        return preg_replace_callback('/\{(\w+)\}/', fn ($m) => $vars[$m[1]] ?? $m[0], $template);
    }

    public function sendToTokens(array $tokens, string $title, string $body, array $data = []): array
    {
        $tokens = array_values(array_unique(array_filter($tokens)));
        if (empty($tokens)) return ['success' => 0, 'failure' => 0];

        $msg = $this->messaging();
        if ($msg === null) {
            return ['success' => 0, 'failure' => count($tokens), 'error' => $this->initError];
        }

        $success = 0; $failure = 0;
        $stringData = array_map('strval', $data);

        foreach (array_chunk($tokens, 500) as $chunk) {
            try {
                $message = \Kreait\Firebase\Messaging\MulticastMessage::create()
                    ->withTokens($chunk)
                    ->withNotification(FbNotification::create($title, $body))
                    ->withData($stringData);
                $report = $msg->sendMulticast($message);
                $success += $report->successes()->count();
                $failure += $report->failures()->count();
            } catch (\Throwable $e) {
                Log::error('FCM chunk failed', ['error' => $e->getMessage(), 'size' => count($chunk)]);
                $failure += count($chunk);
            }
        }

        return ['success' => $success, 'failure' => $failure];
    }

    protected function tokensForUser(int $appUserId): array
    {
        return DB::table('app_user_push_installations')
            ->where('app_user_id', $appUserId)
            ->pluck('installation_id')->toArray();
    }

    public function sendToAppUser(int $appUserId, string $title, string $body, array $data = []): array
    {
        return $this->sendToTokens($this->tokensForUser($appUserId), $title, $body, $data);
    }

    public function sendToCircle(int $circleId, string $title, string $body, array $data = []): array
    {
        $userIds = DB::table('circle_members')
            ->where('circle_id', $circleId)
            ->whereNull('left_at')
            ->pluck('user_id')->toArray();
        if (empty($userIds)) return ['success' => 0, 'failure' => 0];
        $tokens = DB::table('app_user_push_installations')
            ->whereIn('app_user_id', $userIds)
            ->pluck('installation_id')->toArray();
        return $this->sendToTokens($tokens, $title, $body, $data);
    }

    public function sendToAll(string $title, string $body, array $data = []): array
    {
        $tokens = DB::table('app_user_push_installations')
            ->pluck('installation_id')->toArray();
        return $this->sendToTokens($tokens, $title, $body, $data);
    }

    public function sendToSegment(string $segment, string $title, string $body, array $data = []): array
    {
        $q = DB::table('app_user_push_installations');
        match ($segment) {
            'android'   => $q->where('platform', 'android'),
            'ios'       => $q->where('platform', 'ios'),
            'active_7d' => $q->where('last_seen_at', '>=', now()->subDays(7)),
            'active_30d'=> $q->where('last_seen_at', '>=', now()->subDays(30)),
            default     => null,
        };
        return $this->sendToTokens($q->pluck('installation_id')->toArray(), $title, $body, $data);
    }

    public function sendTemplate(string $templateKey, array $vars, string $targetType, $targetId = null, ?int $sentBy = null, string $locale = 'ar'): array
    {
        $tpl = NotificationTemplate::where('key', $templateKey)->where('is_active', true)->first();
        if (!$tpl) {
            return ['success' => 0, 'failure' => 0, 'error' => "Template not found or inactive: {$templateKey}"];
        }

        $title = $this->render($tpl->title_translations ?? $tpl->title_template, $vars, $locale);
        $body  = $this->render($tpl->body_translations ?? $tpl->body_template, $vars, $locale);
        $data  = array_merge([
            'template' => $templateKey,
            'action_type' => $tpl->action_type ?? '',
        ], $vars);

        $log = NotificationLog::create([
            'template_key' => $templateKey,
            'title' => $title,
            'body' => $body,
            'target_type' => $targetType,
            'target_id' => $targetId !== null ? (string) $targetId : null,
            'status' => 'sending',
            'sent_by' => $sentBy,
            'payload' => $data,
        ]);

        $result = match ($targetType) {
            'all'     => $this->sendToAll($title, $body, $data),
            'user'    => $this->sendToAppUser((int) $targetId, $title, $body, $data),
            'circle'  => $this->sendToCircle((int) $targetId, $title, $body, $data),
            'segment' => $this->sendToSegment((string) $targetId, $title, $body, $data),
            default   => ['success' => 0, 'failure' => 0, 'error' => "Unknown target: {$targetType}"],
        };

        $log->update([
            'target_count'  => ($result['success'] ?? 0) + ($result['failure'] ?? 0),
            'success_count' => $result['success'] ?? 0,
            'failure_count' => $result['failure'] ?? 0,
            'status'        => ($result['failure'] ?? 0) === 0
                                ? 'sent'
                                : (($result['success'] ?? 0) > 0 ? 'partial' : 'failed'),
            'error_message' => $result['error'] ?? null,
            'sent_at'       => now(),
        ]);

        return $result;
    }
}
