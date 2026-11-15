<?php
namespace App\Http\Controllers\Api;
use App\Models\Circles\StudySession;
use App\Models\Circles\StudySessionParticipant;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
class StudySessionController {
    protected function user($r) { $u = $r->attributes->get('app_user'); if (!$u) abort(401); return $u; }
    protected function assertMember($cid, $uid) { if (!DB::table('circle_members')->where('circle_id',$cid)->where('user_id',$uid)->where('status','active')->exists()) abort(403,'لست عضواً'); }
    protected function assertOwnerOrAdmin($cid,$uid){ if(!DB::table('circle_members')->where('circle_id',$cid)->where('user_id',$uid)->where('status','active')->whereIn('role',['owner','admin'])->exists()) abort(403,'فقط القائد'); }
    
    public function create(Request $r, string $circleUuid) {
        $current = $this->user($r);
        $circle = DB::table('circles')->where('uuid',$circleUuid)->first();
        if (!$circle) abort(404);
        $this->assertOwnerOrAdmin((int)$circle->id,(int)$current->id);
        $data = $r->validate([
            'title'=>'required|string|max:200','description'=>'nullable|string|max:1000',
            'duration_minutes'=>'nullable|integer|min:5|max:180','starts_at'=>'nullable|date',
        ]);
        $s = StudySession::create([
            'circle_id'=>$circle->id,'created_by'=>$current->id,'title'=>$data['title'],
            'description'=>$data['description'] ?? null,
            'duration_minutes'=>(int)($data['duration_minutes'] ?? 25),
            'starts_at'=>$data['starts_at'] ?? now(),
            'status'=>'scheduled','focus_minutes_total'=>0,
        ]);
        return response()->json(['success'=>true,'data'=>['uuid'=>$s->uuid]]);
    }
    
    public function index(Request $r, string $circleUuid) {
        $current = $this->user($r);
        $circle = DB::table('circles')->where('uuid',$circleUuid)->first();
        if (!$circle) abort(404);
        $this->assertMember((int)$circle->id,(int)$current->id);
        $items = StudySession::where('circle_id',$circle->id)->orderByDesc('created_at')->limit(30)->get()
            ->map(function($s) use ($current) {
                $p = StudySessionParticipant::where('session_id',$s->id)->where('user_id',$current->id)->first();
                $count = StudySessionParticipant::where('session_id',$s->id)->whereNull('left_at')->count();
                return [
                    'uuid'=>$s->uuid,'title'=>$s->title,'duration_minutes'=>(int)$s->duration_minutes,
                    'status'=>$s->status,'starts_at'=>$s->starts_at?->format('c'),
                    'participants'=>$count,'i_joined'=> $p !== null && $p->left_at === null,
                ];
            });
        return response()->json(['success'=>true,'data'=>$items]);
    }
    
    public function join(Request $r, string $sUuid) {
        $current = $this->user($r);
        $s = StudySession::where('uuid',$sUuid)->first();
        if (!$s) abort(404);
        $this->assertMember((int)$s->circle_id,(int)$current->id);
        if ($s->status === 'completed') abort(409,'الجلسة مكتملة');
        $exists = StudySessionParticipant::where('session_id',$s->id)->where('user_id',$current->id)->first();
        if ($exists) {
            if ($exists->left_at === null) return response()->json(['success'=>true,'already'=>true]);
            $exists->update(['joined_at'=>now(),'left_at'=>null]);
            return response()->json(['success'=>true,'rejoined'=>true]);
        }
        StudySessionParticipant::create(['session_id'=>$s->id,'user_id'=>$current->id,'joined_at'=>now()]);
        return response()->json(['success'=>true]);
    }
    
    public function leave(Request $r, string $sUuid) {
        $current = $this->user($r);
        $s = StudySession::where('uuid',$sUuid)->first();
        if (!$s) abort(404);
        $p = StudySessionParticipant::where('session_id',$s->id)->where('user_id',$current->id)->first();
        if (!$p) abort(404,'لم تنضم');
        if ($p->left_at !== null) return response()->json(['success'=>true,'already'=>true]);
        $mins = $p->joined_at ? max(0, (int) now()->diffInMinutes($p->joined_at, true)) : 0;
        DB::transaction(function() use ($p, $s, $mins) {
            $p->update(['left_at'=>now(),'focus_minutes'=>$p->focus_minutes + $mins]);
            DB::table('study_sessions')->where('id',$s->id)->increment('focus_minutes_total', $mins);
        });
        return response()->json(['success'=>true,'focus_minutes'=>$mins]);
    }
}
