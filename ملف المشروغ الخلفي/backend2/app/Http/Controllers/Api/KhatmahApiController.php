<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Khatmah;
use App\Models\KhatmahMember;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class KhatmahApiController extends Controller
{
    public function create(Request $request)
    {
        $data = $request->validate([
            'name' => ['required', 'string', 'max:100'],
            'creator' => ['nullable', 'string', 'max:50'],
            'members' => ['required', 'array', 'min:1', 'max:604'],
            'members.*' => ['required', 'string', 'max:50'],
        ]);

        $result = DB::transaction(function () use ($data) {
            do {
                $groupCode = Str::upper(Str::random(6));
            } while (Khatmah::where('access_code', $groupCode)->exists());

            $khatmah = Khatmah::create([
                'name' => $data['name'],
                'creator_name' => $data['creator'] ?? null,
                'access_code' => $groupCode,
                'total_pages' => 604,
            ]);

            $members = [];
            $count = count($data['members']);
            $base = intdiv(604, $count);
            $remainder = 604 % $count;
            $start = 1;

            foreach ($data['members'] as $index => $memberName) {
                $pages = $base + ($index < $remainder ? 1 : 0);
                $end = $start + $pages - 1;

                $memberCode = 'M-' . Str::upper(Str::random(5));

                $member = $khatmah->members()->create([
                    'member_name' => $memberName,
                    'start_page' => $start,
                    'end_page' => $end,
                    'is_completed' => false,
                    'member_code' => $memberCode,
                ]);

                $members[] = [
                    'id' => $member->id,
                    'name' => $memberName,
                    'start_page' => $start,
                    'end_page' => $end,
                    'code' => $memberCode,
                ];

                $start = $end + 1;
            }

            return [
                'id' => $khatmah->id,
                'name' => $khatmah->name,
                'group_code' => $groupCode,
                'total_pages' => 604,
                'members' => $members,
            ];
        });

        return response()->json([
            'success' => true,
            'message' => 'تم إنشاء الختمة الجماعية بنجاح.',
            'data' => $result,
        ], 201);
    }

    public function join(Request $request)
    {
        $data = $request->validate([
            'member_code' => ['required', 'string', 'max:20'],
        ]);

        $member = KhatmahMember::with('khatmah')
            ->where('member_code', $data['member_code'])
            ->first();

        if (!$member || !$member->khatmah) {
            return response()->json([
                'success' => false,
                'message' => 'الكود الشخصي غير صحيح.',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => [
                'khatmah_id' => $member->khatmah->id,
                'name' => $member->khatmah->name,
                'member_name' => $member->member_name,
                'start_page' => $member->start_page,
                'end_page' => $member->end_page,
                'is_completed' => $member->is_completed,
            ],
        ]);
    }
}
