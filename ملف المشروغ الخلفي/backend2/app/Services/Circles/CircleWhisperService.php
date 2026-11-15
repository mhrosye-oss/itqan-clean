<?php
namespace App\Services\Circles;

use App\Models\Circles\Circle;
use App\Models\Circles\CircleWhisper;
use App\Models\Circles\CircleWhisperTemplate;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class CircleWhisperService
{
    public function listTemplates(): array
    {
        return CircleWhisperTemplate::where('is_active', true)
            ->orderBy('sort_order')
            ->get(['id', 'key', 'text_ar', 'category', 'icon'])
            ->toArray();
    }

    public function send(int $circleId, int $senderId, string $templateKey, ?string $customText, ?array $recipientIds): array
    {
        $circle = Circle::findOrFail($circleId);

        $senderMembership = $circle->members()
            ->where('user_id', $senderId)
            ->where('status', 'active')
            ->first();
        if (!$senderMembership) {
            throw ValidationException::withMessages(['circle' => 'أنت لست عضواً في هذه الدائرة.']);
        }

        $template = CircleWhisperTemplate::where('key', $templateKey)->where('is_active', true)->first();
        if (!$template) {
            throw ValidationException::withMessages(['template_key' => 'قالب الهمسة غير صالح.']);
        }

        $text = $customText ? trim($customText) : $template->text_ar;

        $recipients = $circle->members()
            ->where('status', 'active')
            ->where('user_id', '!=', $senderId)
            ->when($recipientIds, fn($q) => $q->whereIn('user_id', $recipientIds))
            ->pluck('user_id')
            ->toArray();

        if (empty($recipients)) {
            throw ValidationException::withMessages(['recipients' => 'لا يوجد مستلمون صالحون.']);
        }

        $created = [];
        foreach ($recipients as $rid) {
            $w = CircleWhisper::create([
                'uuid' => (string) Str::uuid(),
                'circle_id' => $circleId,
                'sender_id' => $senderId,
                'recipient_user_id' => $rid,
                'template_key' => $templateKey,
                'message_text' => $text,
                'is_anonymous' => false,
            ]);
            $created[] = $w->uuid;
        }

        return [
            'sent_count' => count($created),
            'whisper_uuids' => $created,
            'text' => $text,
        ];
    }
}
