<?php

namespace App\Filament\Resources\HifzMembers\Pages;

use App\Filament\Resources\HifzMembers\HifzMemberResource;
use Filament\Actions\CreateAction;
use Filament\Resources\Pages\ManageRecords;

class ManageHifzMembers extends ManageRecords
{
    protected static string $resource = HifzMemberResource::class;

    protected function getHeaderActions(): array
    {
        return [
            CreateAction::make(),
        ];
    }
}
