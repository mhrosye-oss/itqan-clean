<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Contributor;
use App\Models\ContributorTier;
use Illuminate\Http\Request;

class ContributorApiController extends Controller
{
    public function index()
    {
        $contributors = Contributor::with('tier')
            ->where('status', 'approved')
            ->orderByDesc(
                ContributorTier::select('min_amount')
                    ->whereColumn('contributor_tiers.id', 'contributors.tier_id')
                    ->limit(1)
            )
            ->orderByDesc('created_at')
            ->get()
            ->map(function ($contributor) {
                return [
                    'name' => $contributor->is_anonymous
                        ? 'فاعل خير'
                        : $contributor->name,
                    'country' => $contributor->country,
                    'amount' => $contributor->show_amount
                        ? $contributor->amount
                        : null,
                    'currency' => $contributor->currency,
                    'message' => $contributor->message,
                    'is_anonymous' => (bool) $contributor->is_anonymous,
                    'show_amount' => (bool) $contributor->show_amount,
                    'tier_name' => $contributor->tier?->name,
                    'color_hex' => $contributor->tier?->color_hex,
                    'icon_name' => $contributor->tier?->icon_name,
                ];
            });

        return response()->json([
            'success' => true,
            'data' => $contributors,
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'name' => ['nullable', 'string', 'max:100'],
            'country' => ['nullable', 'string', 'max:50'],
            'amount' => ['required', 'numeric', 'min:0', 'max:9999999999999'],
            'currency' => ['nullable', 'string', 'max:20'],
            'message' => ['nullable', 'string', 'max:5000'],
            'show_amount' => ['sometimes', 'boolean'],
            'is_anonymous' => ['sometimes', 'boolean'],
        ]);

        $amount = $data['amount'];

        $tier = ContributorTier::where('min_amount', '<=', $amount)
            ->orderByDesc('min_amount')
            ->first();

        if (!$tier) {
            return response()->json([
                'success' => false,
                'message' => 'لا توجد شريحة مساهمة مناسبة لهذا المبلغ.',
            ], 422);
        }

        $contributor = Contributor::create([
            'name' => $data['name'] ?? 'فاعل خير',
            'country' => $data['country'] ?? null,
            'amount' => $amount,
            'currency' => $data['currency'] ?? 'ر.ي',
            'message' => $data['message'] ?? null,
            'tier_id' => $tier->id,
            'show_amount' => $data['show_amount'] ?? false,
            'is_anonymous' => $data['is_anonymous'] ?? false,
            'status' => 'pending',
        ]);

        return response()->json([
            'success' => true,
            'message' => 'تم استلام طلب المساهمة، وسيظهر بعد اعتماده.',
            'data' => [
                'id' => $contributor->id,
                'status' => $contributor->status,
            ],
        ], 201);
    }
}
