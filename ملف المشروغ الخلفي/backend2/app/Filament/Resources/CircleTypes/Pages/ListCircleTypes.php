<?php

namespace App\Filament\Resources\CircleTypes\Pages;

use App\Filament\Resources\CircleTypes\CircleTypeResource;
use Filament\Resources\Pages\ListRecords;

class ListCircleTypes extends ListRecords
{
    protected static string $resource = CircleTypeResource::class;
    protected function getHeaderActions(): array { return []; }
}
