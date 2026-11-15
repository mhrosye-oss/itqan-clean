<?php
namespace App\Filament\Resources\GamificationWalletTransactions\Pages;
use App\Filament\Resources\GamificationWalletTransactions\GamificationWalletTransactionResource;
use Filament\Resources\Pages\ListRecords;
class ListGamificationWalletTransactions extends ListRecords
{
    protected static string $resource = GamificationWalletTransactionResource::class;
    protected function getHeaderActions(): array { return []; }
}
