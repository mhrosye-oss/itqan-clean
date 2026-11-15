<?php

namespace App\Filament\Resources\CircleMembers\Pages;

use App\Filament\Resources\CircleMembers\CircleMemberResource;
use Filament\Resources\Pages\ListRecords;

class ListCircleMembers extends ListRecords
{
    protected static string $resource = CircleMemberResource::class;
    protected function getHeaderActions(): array { return []; }
}
