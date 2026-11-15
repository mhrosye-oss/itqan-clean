<?php
namespace App\Models\Circles;
use Illuminate\Database\Eloquent\Model;
class DuaResponse extends Model {
    protected $table = 'dua_responses';
    protected $fillable = ['dua_request_id','user_id'];
}
