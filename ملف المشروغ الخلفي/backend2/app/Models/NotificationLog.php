<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class NotificationLog extends Model
{
    protected $table = 'notification_log';
    protected $fillable = [
        'template_key', 'title', 'body', 'target_type', 'target_id',
        'target_count', 'success_count', 'failure_count', 'status',
        'sent_by', 'error_message', 'payload', 'sent_at',
    ];
    protected $casts = [
        'payload' => 'array',
        'sent_at' => 'datetime',
    ];
}
