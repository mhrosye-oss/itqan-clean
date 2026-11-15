<?php
namespace App\Filament\Resources\GamificationWalletTransactions;

use App\Filament\Resources\GamificationWalletTransactions\Pages\ListGamificationWalletTransactions;
use App\Models\Gamification\GamificationXpTransaction;
use Filament\Resources\Resource;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

class GamificationWalletTransactionResource extends Resource
{
    protected static ?string $model = GamificationXpTransaction::class;
    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز - سجلات المستخدمين';
    protected static ?string $navigationLabel = 'معاملات XP';
    protected static ?string $slug = 'gamification-wallet-transactions';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-currency-dollar';
    protected static ?int $navigationSort = 4;
    protected static ?string $modelLabel = 'معاملة XP';
    protected static ?string $pluralModelLabel = 'معاملات XP';

    public static function table(Table $table): Table
    {
        return $table->columns([
            TextColumn::make('id')->label('#')->sortable(),
            TextColumn::make('app_user_id')->label('المستخدم')->sortable(),
            TextColumn::make('amount')->label('المقدار'),
            TextColumn::make('balance_after')->label('الرصيد بعد')->sortable(),
            TextColumn::make('reason')->label('السبب')->badge(),
            TextColumn::make('activity_id')->label('النشاط')->toggleable(),
            TextColumn::make('created_at')->label('الوقت')->dateTime('Y-m-d H:i')->sortable(),
        ])->defaultSort('id', 'desc')->poll('10s');
    }
    public static function getPages(): array { return ['index' => ListGamificationWalletTransactions::route('/')]; }
    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
