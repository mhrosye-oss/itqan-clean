<?php
namespace App\Filament\Resources\GamificationActivities;

use App\Filament\Resources\GamificationActivities\Pages\ListGamificationActivities;
use App\Models\Gamification\GamificationActivity;
use Filament\Resources\Resource;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;

class GamificationActivityResource extends Resource
{
    protected static ?string $model = GamificationActivity::class;
    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز - سجلات المستخدمين';
    protected static ?string $navigationLabel = 'الأنشطة المسجلة';
    protected static ?string $slug = 'gamification-activities-log';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-clipboard-document-list';
    protected static ?int $navigationSort = 1;
    protected static ?string $modelLabel = 'نشاط';
    protected static ?string $pluralModelLabel = 'الأنشطة المسجلة';

    public static function table(Table $table): Table
    {
        return $table->columns([
            TextColumn::make('id')->label('#')->sortable(),
            TextColumn::make('app_user_id')->label('المستخدم')->sortable(),
            TextColumn::make('activity_type')->label('النوع')->badge()
                ->color(fn (string $state): string => match ($state) {
                    'quran.reading' => 'success',
                    'adhkar' => 'info',
                    'dua' => 'warning',
                    'share' => 'primary',
                    default => 'gray',
                }),
            TextColumn::make('verification_status')->label('الحالة')->badge()
                ->color(fn (string $state): string => match ($state) {
                    'approved' => 'success', 'pending' => 'warning', 'rejected' => 'danger', default => 'gray',
                }),
            TextColumn::make('source_type')->label('المصدر')->toggleable(),
            TextColumn::make('recorded_at')->label('الوقت')->dateTime('Y-m-d H:i')->sortable(),
        ])->filters([
            SelectFilter::make('activity_type')->label('النوع')->options([
                'quran.reading' => 'قرآن', 'adhkar' => 'أذكار', 'dua' => 'أدعية', 'share' => 'مشاركة',
            ]),
            SelectFilter::make('verification_status')->label('الحالة')->options([
                'approved' => 'معتمد', 'pending' => 'قيد المراجعة', 'rejected' => 'مرفوض',
            ]),
        ])->defaultSort('id', 'desc')->poll('10s');
    }
    public static function getPages(): array { return ['index' => ListGamificationActivities::route('/')]; }
    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
