<?php
namespace App\Models\Circles;
use Illuminate\Database\Eloquent\Model;
class StudySessionParticipant extends Model {
    protected $table = 'study_session_participants';
    protected $fillable = ['session_id','user_id','joined_at','left_at','focus_minutes'];
    protected $casts = ['joined_at'=>'datetime','left_at'=>'datetime','focus_minutes'=>'integer'];
}
