<?php

namespace App\Filament\Resources\KhatmahMembers\Pages;

use App\Filament\Resources\KhatmahMembers\KhatmahMemberResource;
use Filament\Actions\CreateAction;
use Filament\Resources\Pages\ManageRecords;

class ManageKhatmahMembers extends ManageRecords
{
    protected static string $resource = KhatmahMemberResource::class;

    protected function getHeaderActions(): array
    {
        return [
            CreateAction::make(),
        ];
    }
}
