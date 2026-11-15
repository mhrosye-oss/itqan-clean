<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class NotificationTemplate extends Model
{
    protected $table = 'notification_templates';
    protected $fillable = [
        'key', 'name', 'category', 'title_template', 'body_template',
        'icon', 'image_url', 'action_type', 'action_id_template', 'is_active',
    ];
    protected $casts = ['is_active' => 'boolean'];
}
