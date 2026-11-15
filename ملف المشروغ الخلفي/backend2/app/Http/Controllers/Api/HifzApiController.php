<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\HifzChallenge;
use App\Models\HifzMember;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class HifzApiController extends Controller
{
    public function create(Request $request)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:100'],
            'creator' => ['nullable', 'string', 'max:50'],
            'members' => ['required', 'array', 'min:1', 'max:114'],
            'members.*' => ['required', 'string', 'max:50'],
            'surahs' => ['required', 'array', 'min:1', 'max:114'],
            'surahs.*' => ['required', 'string', 'max:40'],
        ]);

        $memberCount = count($data['members']);
        $surahCount = count($data['surahs']);

        if ($memberCount > $surahCount) {
            throw ValidationException::withMessages([
                'members' => ['عدد المشاركين لا يمكن أن يتجاوز عدد السور الموزعة.'],
            ]);
        }

        $result = DB::transaction(function () use ($data, $memberCount, $surahCount) {
            $challenge = HifzChallenge::create([
                'name' => $data['name'],
                'creator_name' => $data['creator'] ?? null,
            ]);

            $base = intdiv($surahCount, $memberCount);
            $remainder = $surahCount % $memberCount;
            $offset = 0;
            $members = [];

            foreach ($data['members'] as $index => $memberName) {
                $assignedCount = $base + ($index < $remainder ? 1 : 0);

                $assigned = implode(', ', array_slice(
                    $data['surahs'],
                    $offset,
                    $assignedCount
                ));

                if (mb_strlen($assigned) > 100) {
                    throw ValidationException::withMessages([
                        'surahs' => ['توزيع السور لأحد المشاركين يتجاوز الحد المسموح به في قاعدة البيانات.'],
                    ]);
                }

                $offset += $assignedCount;
                $memberCode = 'H-' . Str::upper(Str::random(5));

                $member = $challenge->members()->create([
                    'member_name' => $memberName,
                    'member_code' => $memberCode,
                    'assigned_surah' => $assigned,
                    'is_completed' => false,
                ]);

                $members[] = [
                    'id' => $member->id,
                    'name' => $memberName,
                    'assigned_surah' => $assigned,
                    'code' => $memberCode,
                ];
            }

            return [
                'id' => $challenge->id,
                'name' => $challenge->name,
                'members' => $members,
            ];
        });

        return response()->json([
            'success' => true,
            'message' => 'تم إنشاء تحدي الحفظ بنجاح.',
            'data' => $result,
        ], 201);
    }

    public function join(Request $request)
    {
        $data = $request->validate([
            'member_code' => ['required', 'string', 'max:20'],
        ]);

        $member = HifzMember::with('challenge')
            ->where('member_code', $data['member_code'])
            ->first();

        if (!$member || !$member->challenge) {
            return response()->json([
                'success' => false,
                'message' => 'كود الحفظ غير صحيح.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'challenge_id' => $member->challenge->id,
                'name' => $member->challenge->name,
                'member_name' => $member->member_name,
                'assigned_surah' => $member->assigned_surah,
                'is_completed' => $member->is_completed,
            ],
        ]);
    }
}
