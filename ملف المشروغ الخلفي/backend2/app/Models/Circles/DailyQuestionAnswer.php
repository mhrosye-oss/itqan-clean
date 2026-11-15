<?php
namespace App\Models\Circles;
use Illuminate\Database\Eloquent\Model;
class DailyQuestionAnswer extends Model {
    protected $table = 'daily_question_answers';
    protected $fillable = ['question_id','user_id','chosen_index','is_correct'];
    protected $casts = ['is_correct'=>'boolean','chosen_index'=>'integer'];
}
