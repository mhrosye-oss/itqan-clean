<?php
namespace App\Filament\Resources\GamificationUserAchievements\Pages;
use App\Filament\Resources\GamificationUserAchievements\GamificationUserAchievementResource;
use Filament\Resources\Pages\ListRecords;
class ListGamificationUserAchievements extends ListRecords
{
    protected static string $resource = GamificationUserAchievementResource::class;
    protected function getHeaderActions(): array { return []; }
}
