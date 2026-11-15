<?php

namespace App\Filament\Resources\CircleAuditLogs\Pages;

use App\Filament\Resources\CircleAuditLogs\CircleAuditLogResource;
use Filament\Resources\Pages\ListRecords;

class ListCircleAuditLogs extends ListRecords
{
    protected static string $resource = CircleAuditLogResource::class;
    protected function getHeaderActions(): array { return []; }
}
