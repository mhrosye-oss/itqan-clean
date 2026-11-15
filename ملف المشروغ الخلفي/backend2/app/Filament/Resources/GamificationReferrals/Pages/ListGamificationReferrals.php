<?php
namespace App\Filament\Resources\GamificationReferrals\Pages;
use App\Filament\Resources\GamificationReferrals\GamificationReferralResource;
use Filament\Resources\Pages\ListRecords;
class ListGamificationReferrals extends ListRecords
{
    protected static string $resource = GamificationReferralResource::class;
    protected function getHeaderActions(): array { return []; }
}
