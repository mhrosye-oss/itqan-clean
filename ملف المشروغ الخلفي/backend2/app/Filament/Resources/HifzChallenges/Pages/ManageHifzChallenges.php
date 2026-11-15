<?php

namespace App\Filament\Resources\HifzChallenges\Pages;

use App\Filament\Resources\HifzChallenges\HifzChallengeResource;
use Filament\Actions\CreateAction;
use Filament\Resources\Pages\ManageRecords;

class ManageHifzChallenges extends ManageRecords
{
    protected static string $resource = HifzChallengeResource::class;

    protected function getHeaderActions(): array
    {
        return [
            CreateAction::make(),
        ];
    }
}
