<?php

namespace App\Filament\Resources\ContributorTiers\Pages;

use App\Filament\Resources\ContributorTiers\ContributorTierResource;
use Filament\Actions\CreateAction;
use Filament\Resources\Pages\ManageRecords;

class ManageContributorTiers extends ManageRecords
{
    protected static string $resource = ContributorTierResource::class;

    protected function getHeaderActions(): array
    {
        return [
            CreateAction::make(),
        ];
    }
}
