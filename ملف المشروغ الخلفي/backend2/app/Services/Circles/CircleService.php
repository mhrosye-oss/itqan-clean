<?php

namespace App\Services\Circles;

use App\Models\Circles\Circle;
use App\Models\Circles\CircleMember;
use App\Models\Circles\CircleType;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class CircleService
{
    public function create(int $ownerId, int $typeId, string $name, ?string $description = null, string $privacyMode = 'private'): Circle
    {
        $type = CircleType::where('id', $typeId)->where('is_active', true)->first();
        if (!$type) {
            throw ValidationException::withMessages([
                'type_id' => 'نوع الدائرة غير صالح أو غير نشط.',
            ]);
        }

        return DB::transaction(function () use ($ownerId, $typeId, $name, $description, $privacyMode, $type) {
            $circle = Circle::create([
                'uuid' => Circle::generateUuid(),
                'type_id' => $typeId,
                'owner_id' => $ownerId,
                'name' => $name,
                'description' => $description,
                'status' => 'active',
                'privacy_mode' => $privacyMode,
                'settings' => $type->default_settings ?? [],
            ]);

            // Owner is automatically a member with 'owner' role
            CircleMember::create([
                'uuid' => CircleMember::generateUuid(),
                'circle_id' => $circle->id,
                'user_id' => $ownerId,
                'role' => 'owner',
                'status' => 'active',
                'joined_at' => now(),
            ]);

            return $circle->fresh(['type', 'owner']);
        });
    }

    public function getUserCircles(int $userId): array
    {
        $circles = Circle::query()
            ->with(['type', 'owner'])
            ->whereHas('members', function ($q) use ($userId) {
                $q->where('user_id', $userId)->where('status', 'active');
            })
            ->orderByDesc('created_at')
            ->get();

        return $circles->map(function ($c) use ($userId) {
            $member = $c->members()->where('user_id', $userId)->first();
            return [
                'id' => $c->id,
                'uuid' => $c->uuid,
                'name' => $c->name,
                'description' => $c->description,
                'status' => $c->status,
                'privacy_mode' => $c->privacy_mode,
                'type' => [
                    'key' => $c->type->key,
                    'name' => $c->type->name,
                ],
                'members_count' => $c->activeMembers()->count(),
                'my_role' => $member?->role,
                'my_relationship' => $member?->relationship,
                'created_at' => $c->created_at?->toIso8601String(),
            ];
        })->all();
    }

    public function getDetails(string $uuid, int $userId): array
    {
        $circle = Circle::where('uuid', $uuid)
            ->with(['type', 'owner'])
            ->firstOrFail();

        $membership = $circle->members()->where('user_id', $userId)->where('status', 'active')->first();
        if (!$membership) {
            throw ValidationException::withMessages([
                'circle' => 'أنت لست عضواً في هذه الدائرة.',
            ]);
        }

        $members = $circle->activeMembers()->get()->map(fn ($m) => [
            'uuid' => $m->uuid,
            'user_id' => $m->user_id,
            'role' => $m->role,
            'relationship' => $m->relationship,
            'joined_at' => $m->joined_at?->toIso8601String(),
        ]);

        return [
            'id' => $circle->id,
            'uuid' => $circle->uuid,
            'name' => $circle->name,
            'description' => $circle->description,
            'status' => $circle->status,
            'privacy_mode' => $circle->privacy_mode,
            'type' => [
                'key' => $circle->type->key,
                'name' => $circle->type->name,
            ],
            'owner_id' => $circle->owner_id,
            'my_role' => $membership->role,
            'members' => $members,
            'created_at' => $circle->created_at?->toIso8601String(),
        ];
    }

    public function updateStatus(string $uuid, string $status): Circle
    {
        if (!in_array($status, ['active', 'suspended', 'archived'], true)) {
            throw ValidationException::withMessages([
                'status' => 'الحالة يجب أن تكون active أو suspended أو archived.',
            ]);
        }

        $circle = Circle::where('uuid', $uuid)->firstOrFail();
        $circle->update(['status' => $status]);

        return $circle->fresh();
    }

    public function delete(string $uuid): void
    {
        $circle = Circle::where('uuid', $uuid)->firstOrFail();
        $circle->delete(); // soft delete
    }
}
