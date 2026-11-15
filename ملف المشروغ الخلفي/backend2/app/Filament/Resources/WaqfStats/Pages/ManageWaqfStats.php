<?php

namespace App\Filament\Resources\WaqfStats\Pages;

use App\Filament\Resources\WaqfStats\WaqfStatResource;
use Filament\Resources\Pages\ManageRecords;

class ManageWaqfStats extends ManageRecords
{
    protected static string $resource = WaqfStatResource::class;

    protected function getHeaderActions(): array
    {
        return [];
    }
}
