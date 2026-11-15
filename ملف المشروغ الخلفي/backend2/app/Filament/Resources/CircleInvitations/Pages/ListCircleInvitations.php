<?php

namespace App\Filament\Resources\CircleInvitations\Pages;

use App\Filament\Resources\CircleInvitations\CircleInvitationResource;
use Filament\Resources\Pages\ListRecords;

class ListCircleInvitations extends ListRecords
{
    protected static string $resource = CircleInvitationResource::class;
    protected function getHeaderActions(): array { return []; }
}
