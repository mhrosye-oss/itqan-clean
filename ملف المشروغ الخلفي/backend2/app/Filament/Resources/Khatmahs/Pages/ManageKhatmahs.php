<?php

namespace App\Filament\Resources\Khatmahs\Pages;

use App\Filament\Resources\Khatmahs\KhatmahResource;
use Filament\Actions\CreateAction;
use Filament\Resources\Pages\ManageRecords;

class ManageKhatmahs extends ManageRecords
{
    protected static string $resource = KhatmahResource::class;

    protected function getHeaderActions(): array
    {
        return [
            CreateAction::make(),
        ];
    }
}
