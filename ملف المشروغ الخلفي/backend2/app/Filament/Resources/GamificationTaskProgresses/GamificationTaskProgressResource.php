<?php
namespace App\Filament\Resources\GamificationTaskProgresses;

use App\Filament\Resources\GamificationTaskProgresses\Pages\ListGamificationTaskProgresses;
use App\Models\Gamification\GamificationTaskProgress;
use Filament\Resources\Resource;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;

class GamificationTaskProgressResource extends Resource
{
    protected static ?string $model = GamificationTaskProgress::class;
    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز - سجلات المستخدمين';
    protected static ?string $navigationLabel = 'تقدم المهام';
    protected static ?string $slug = 'gamification-task-progress-log';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-check-circle';
    protected static ?int $navigationSort = 2;
    protected static ?string $modelLabel = 'تقدم مهمة';
    protected static ?string $pluralModelLabel = 'تقدم المهام';

    public static function table(Table $table): Table
    {
        return $table->columns([
            TextColumn::make('id')->label('#')->sortable(),
            TextColumn::make('app_user_id')->label('المستخدم')->sortable(),
            TextColumn::make('task_id')->label('المهمة')->sortable(),
            TextColumn::make('period_key')->label('الفترة'),
            TextColumn::make('progress_value')->label('التقدم'),
            TextColumn::make('status')->label('الحالة')->badge()
                ->color(fn (string $state): string => match ($state) {
                    'completed' => 'success', 'in_progress' => 'warning', default => 'gray',
                }),
            TextColumn::make('completed_at')->label('تاريخ الإكمال')->dateTime('Y-m-d H:i')->sortable(),
            TextColumn::make('updated_at')->label('آخر تحديث')->dateTime('Y-m-d H:i')->sortable(),
        ])->filters([
            SelectFilter::make('status')->label('الحالة')->options([
                'in_progress' => 'قيد التنفيذ', 'completed' => 'مكتملة',
            ]),
        ])->defaultSort('updated_at', 'desc')->poll('10s');
    }
    public static function getPages(): array { return ['index' => ListGamificationTaskProgresses::route('/')]; }
    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
