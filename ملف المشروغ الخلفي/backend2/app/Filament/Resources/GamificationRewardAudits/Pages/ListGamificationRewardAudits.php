<?php
namespace App\Filament\Resources\GamificationRewardAudits\Pages;
use App\Filament\Resources\GamificationRewardAudits\GamificationRewardAuditResource;
use Filament\Resources\Pages\ListRecords;
class ListGamificationRewardAudits extends ListRecords
{
    protected static string $resource = GamificationRewardAuditResource::class;
    protected function getHeaderActions(): array { return []; }
}
