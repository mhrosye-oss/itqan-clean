<?php
namespace App\Filament\Resources\GamificationUserAchievements;

use App\Filament\Resources\GamificationUserAchievements\Pages\ListGamificationUserAchievements;
use App\Models\Gamification\GamificationUserAchievement;
use Filament\Resources\Resource;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

class GamificationUserAchievementResource extends Resource
{
    protected static ?string $model = GamificationUserAchievement::class;
    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز - سجلات المستخدمين';
    protected static ?string $navigationLabel = 'الأوسمة المكتسبة';
    protected static ?string $slug = 'gamification-achievements-earned';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-trophy';
    protected static ?int $navigationSort = 3;
    protected static ?string $modelLabel = 'وسم';
    protected static ?string $pluralModelLabel = 'الأوسمة المكتسبة';

    public static function table(Table $table): Table
    {
        return $table->columns([
            TextColumn::make('id')->label('#')->sortable(),
            TextColumn::make('app_user_id')->label('المستخدم')->sortable(),
            TextColumn::make('achievement_id')->label('الوسم')->sortable(),
            TextColumn::make('earned_at')->label('تاريخ الحصول')->dateTime('Y-m-d H:i')->sortable(),
        ])->defaultSort('earned_at', 'desc')->poll('10s');
    }
    public static function getPages(): array { return ['index' => ListGamificationUserAchievements::route('/')]; }
    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
