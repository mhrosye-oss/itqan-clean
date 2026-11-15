<?php
namespace App\Models\Circles;
use Illuminate\Database\Eloquent\Model;
class CircleWhisperTemplate extends Model {
    protected $table = 'circle_whisper_templates';
    protected $fillable = ['key','text_ar','category','icon','is_active','sort_order'];
    protected $casts = ['is_active' => 'boolean'];
}
