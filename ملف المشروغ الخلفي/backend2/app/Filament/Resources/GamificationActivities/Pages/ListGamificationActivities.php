<?php
namespace App\Filament\Resources\GamificationActivities\Pages;
use App\Filament\Resources\GamificationActivities\GamificationActivityResource;
use Filament\Resources\Pages\ListRecords;
class ListGamificationActivities extends ListRecords
{
    protected static string $resource = GamificationActivityResource::class;
    protected function getHeaderActions(): array { return []; }
}
