<?php
namespace App\Filament\Resources\NotificationLogs\Pages;

use App\Filament\Resources\NotificationLogResource;
use Filament\Resources\Pages\ListRecords;

class ListNotificationLogs extends ListRecords
{
    protected static string $resource = NotificationLogResource::class;
    protected static ?string $title = 'سجل الإشعارات المرسلة';
}
