<?php
namespace App\Filament\Resources\GamificationTaskProgresses\Pages;
use App\Filament\Resources\GamificationTaskProgresses\GamificationTaskProgressResource;
use Filament\Resources\Pages\ListRecords;
class ListGamificationTaskProgresses extends ListRecords
{
    protected static string $resource = GamificationTaskProgressResource::class;
    protected function getHeaderActions(): array { return []; }
}
