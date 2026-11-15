<?php
namespace App\Filament\Resources\GamificationRewardAudits;

use App\Filament\Resources\GamificationRewardAudits\Pages\ListGamificationRewardAudits;
use App\Models\Gamification\GamificationRewardAudit;
use Filament\Resources\Resource;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;

class GamificationRewardAuditResource extends Resource
{
    protected static ?string $model = GamificationRewardAudit::class;
    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز - سجلات المستخدمين';
    protected static ?string $navigationLabel = 'سجل التدقيق';
    protected static ?string $slug = 'gamification-reward-audit-log';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-shield-check';
    protected static ?int $navigationSort = 5;
    protected static ?string $modelLabel = 'تدقيق';
    protected static ?string $pluralModelLabel = 'سجل التدقيق';

    public static function table(Table $table): Table
    {
        return $table->columns([
            TextColumn::make('id')->label('#')->sortable(),
            TextColumn::make('app_user_id')->label('المستخدم')->sortable(),
            TextColumn::make('reward_type')->label('النوع')->badge()
                ->color(fn (string $state): string => $state === 'xp' ? 'info' : 'warning'),
            TextColumn::make('amount')->label('المقدار'),
            TextColumn::make('balance_after')->label('الرصيد بعد'),
            TextColumn::make('source_type')->label('المصدر')->toggleable(),
            TextColumn::make('source_id')->label('المعرف')->toggleable(),
            TextColumn::make('created_at')->label('الوقت')->dateTime('Y-m-d H:i')->sortable(),
        ])->filters([
            SelectFilter::make('reward_type')->label('النوع')->options(['xp'=>'XP','coin'=>'عملة']),
        ])->defaultSort('id', 'desc')->poll('10s');
    }
    public static function getPages(): array { return ['index' => ListGamificationRewardAudits::route('/')]; }
    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
