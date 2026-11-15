<?php
namespace App\Http\Controllers\Api;
use App\Models\Circles\DailyQuestion;
use App\Models\Circles\DailyQuestionAnswer;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
class DailyQuestionController {
    protected function user($r) { $u = $r->attributes->get('app_user'); if (!$u) abort(401); return $u; }
    protected function assertMember($cid, $uid) { if (!DB::table('circle_members')->where('circle_id',$cid)->where('user_id',$uid)->where('status','active')->exists()) abort(403,'لست عضواً'); }
    protected function assertOwnerOrAdmin($cid, $uid) { $ok = DB::table('circle_members')->where('circle_id',$cid)->where('user_id',$uid)->where('status','active')->whereIn('role',['owner','admin'])->exists(); if (!$ok) abort(403,'فقط القائد'); }
    
    public function create(Request $r, string $circleUuid) {
        $current = $this->user($r);
        $circle = DB::table('circles')->where('uuid',$circleUuid)->first();
        if (!$circle) abort(404);
        $this->assertOwnerOrAdmin((int)$circle->id, (int)$current->id);
        $data = $r->validate([
            'question' => 'required|string|max:500',
            'options' => 'required|array|min:2|max:6',
            'options.*' => 'required|string|max:200',
            'correct_index' => 'required|integer|min:0',
            'category' => 'nullable|string|max:50',
            'explanation' => 'nullable|string|max:1000',
            'question_date' => 'nullable|date',
        ]);
        if ((int)$data['correct_index'] >= count($data['options'])) return response()->json(['success'=>false,'message'=>'correct_index يتجاوز عدد الخيارات'],422);
        $qDate = $data['question_date'] ?? now()->toDateString();
        $q = DailyQuestion::create([
            'circle_id' => $circle->id,
            'created_by' => $current->id,
            'question' => $data['question'],
            'options' => $data['options'],
            'correct_index' => (int)$data['correct_index'],
            'category' => $data['category'] ?? 'general',
            'explanation' => $data['explanation'] ?? null,
            'question_date' => $qDate,
            'is_active' => true,
        ]);
        return response()->json(['success'=>true,'data'=>['uuid'=>$q->uuid]]);
    }
    
    public function today(Request $r, string $circleUuid) {
        $current = $this->user($r);
        $circle = DB::table('circles')->where('uuid',$circleUuid)->first();
        if (!$circle) abort(404);
        $this->assertMember((int)$circle->id, (int)$current->id);
        $q = DailyQuestion::where('circle_id',$circle->id)->where('is_active',true)
            ->where('question_date','<=',now()->toDateString())
            ->orderByDesc('question_date')->orderByDesc('id')->first();
        if (!$q) return response()->json(['success'=>true,'data'=>null]);
        $answer = DailyQuestionAnswer::where('question_id',$q->id)->where('user_id',$current->id)->first();
        return response()->json(['success'=>true,'data'=>[
            'uuid'=>$q->uuid,'question'=>$q->question,'options'=>$q->options,'category'=>$q->category,
            'my_answer'=>$answer ? ['chosen_index'=>(int)$answer->chosen_index,'is_correct'=>(bool)$answer->is_correct] : null,
            'answered'=>$answer !== null,
            'explanation'=> $answer ? $q->explanation : null,
        ]]);
    }
    
    public function answer(Request $r, string $qUuid) {
        $current = $this->user($r);
        $q = DailyQuestion::where('uuid',$qUuid)->first();
        if (!$q) abort(404);
        $this->assertMember((int)$q->circle_id,(int)$current->id);
        $data = $r->validate(['chosen_index'=>'required|integer|min:0']);
        $exists = DailyQuestionAnswer::where('question_id',$q->id)->where('user_id',$current->id)->exists();
        if ($exists) return response()->json(['success'=>false,'message'=>'أجبت مسبقاً'],409);
        $correct = ((int)$data['chosen_index'] === (int)$q->correct_index);
        DailyQuestionAnswer::create([
            'question_id'=>$q->id,'user_id'=>$current->id,'chosen_index'=>(int)$data['chosen_index'],'is_correct'=>$correct,
        ]);
        return response()->json(['success'=>true,'is_correct'=>$correct,'correct_index'=>(int)$q->correct_index,'explanation'=>$q->explanation]);
    }
}
