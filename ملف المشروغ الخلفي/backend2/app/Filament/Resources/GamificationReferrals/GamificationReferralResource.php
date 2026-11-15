<?php
namespace App\Filament\Resources\GamificationReferrals;

use App\Filament\Resources\GamificationReferrals\Pages\ListGamificationReferrals;
use App\Models\Gamification\GamificationReferral;
use Filament\Resources\Resource;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;

class GamificationReferralResource extends Resource
{
    protected static ?string $model = GamificationReferral::class;
    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز - سجلات المستخدمين';
    protected static ?string $navigationLabel = 'الإحالات';
    protected static ?string $slug = 'gamification-referrals-log';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-user-plus';
    protected static ?int $navigationSort = 6;
    protected static ?string $modelLabel = 'إحالة';
    protected static ?string $pluralModelLabel = 'الإحالات';

    public static function table(Table $table): Table
    {
        return $table->columns([
            TextColumn::make('id')->label('#')->sortable(),
            TextColumn::make('referrer_app_user_id')->label('المُحيل')->sortable(),
            TextColumn::make('referred_app_user_id')->label('المُحال')->sortable(),
            TextColumn::make('status')->label('الحالة')->badge()
                ->color(fn (string $state): string => match ($state) {
                    'registered' => 'info', 'qualified' => 'success', default => 'gray',
                }),
            TextColumn::make('registered_at')->label('تاريخ التسجيل')->dateTime('Y-m-d H:i')->sortable(),
            TextColumn::make('qualified_at')->label('تاريخ التأهيل')->dateTime('Y-m-d H:i')->toggleable(),
        ])->filters([
            SelectFilter::make('status')->label('الحالة')->options([
                'registered' => 'مسجّل', 'qualified' => 'مؤهل',
            ]),
        ])->defaultSort('id', 'desc')->poll('10s');
    }
    public static function getPages(): array { return ['index' => ListGamificationReferrals::route('/')]; }
    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
