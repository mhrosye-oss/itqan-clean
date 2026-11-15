<?php
namespace App\Http\Controllers\Api;
use App\Models\Circles\DuaRequest;
use App\Models\Circles\DuaResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
class DuaController {
    protected function user($r) { $u = $r->attributes->get('app_user'); if (!$u) abort(401); return $u; }
    protected function assertMember($cid, $uid) { if (!DB::table('circle_members')->where('circle_id',$cid)->where('user_id',$uid)->where('status','active')->exists()) abort(403,'لست عضواً'); }
    
    public function create(Request $r, string $circleUuid) {
        $current = $this->user($r);
        $circle = DB::table('circles')->where('uuid', $circleUuid)->first();
        if (!$circle) abort(404,'الدائرة غير موجودة');
        $this->assertMember((int)$circle->id, (int)$current->id);
        $data = $r->validate([
            'request_text' => 'required|string|max:1000',
            'is_anonymous' => 'nullable|boolean',
            'target_user_id' => 'nullable|integer|exists:app_users,id',
        ]);
        $d = DuaRequest::create([
            'circle_id' => $circle->id,
            'created_by' => $current->id,
            'target_user_id' => $data['target_user_id'] ?? null,
            'request_text' => $data['request_text'],
            'is_anonymous' => $data['is_anonymous'] ?? false,
            'status' => 'open',
            'prayer_count' => 0,
        ]);
        return response()->json(['success'=>true,'data'=>['uuid'=>$d->uuid]]);
    }
    
    public function index(Request $r, string $circleUuid) {
        $current = $this->user($r);
        $circle = DB::table('circles')->where('uuid', $circleUuid)->first();
        if (!$circle) abort(404);
        $this->assertMember((int)$circle->id, (int)$current->id);
        $items = DuaRequest::where('circle_id', $circle->id)->where('status','open')->orderByDesc('created_at')->limit(50)->get()
            ->map(function($d) use ($current) {
                $creator = DB::table('app_users')->find($d->created_by);
                $iPrays = DuaResponse::where('dua_request_id',$d->id)->where('user_id',$current->id)->exists();
                return [
                    'uuid' => $d->uuid,
                    'request_text' => $d->request_text,
                    'creator_name' => $d->is_anonymous ? 'أخ مجهول' : ($creator->name ?? '?'),
                    'is_anonymous' => (bool)$d->is_anonymous,
                    'prayer_count' => (int)$d->prayer_count,
                    'i_prayed' => $iPrays,
                    'created_at' => $d->created_at?->format('c'),
                ];
            });
        return response()->json(['success'=>true,'data'=>$items]);
    }
    
    public function pray(Request $r, string $duaUuid) {
        $current = $this->user($r);
        $d = DuaRequest::where('uuid', $duaUuid)->first();
        if (!$d) abort(404);
        $this->assertMember((int)$d->circle_id, (int)$current->id);
        if ((int)$d->created_by === (int)$current->id && $d->is_anonymous) abort(422,'لا يمكنك الدعاء لنفسك');
        $exists = DuaResponse::where('dua_request_id',$d->id)->where('user_id',$current->id)->exists();
        if ($exists) return response()->json(['success'=>true,'already'=>true,'prayer_count'=>(int)$d->prayer_count]);
        DB::transaction(function() use ($d, $current) {
            DuaResponse::create(['dua_request_id'=>$d->id,'user_id'=>$current->id]);
            DB::table('dua_requests')->where('id',$d->id)->increment('prayer_count');
        });
        $d->refresh();
        return response()->json(['success'=>true,'prayer_count'=>(int)$d->prayer_count]);
    }
    
    public function markAnswered(Request $r, string $duaUuid) {
        $current = $this->user($r);
        $d = DuaRequest::where('uuid', $duaUuid)->first();
        if (!$d) abort(404);
        if ((int)$d->created_by !== (int)$current->id) abort(403,'فقط صاحب الطلب');
        $d->update(['status'=>'answered','answered_at'=>now()]);
        return response()->json(['success'=>true]);
    }
}
