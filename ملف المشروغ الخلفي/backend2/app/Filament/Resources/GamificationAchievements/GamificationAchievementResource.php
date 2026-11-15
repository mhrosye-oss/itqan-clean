<?php

namespace App\Filament\Resources\GamificationAchievements;

use App\Filament\Resources\GamificationAchievements\Pages\ListGamificationAchievements;
use App\Models\Gamification\GamificationAchievement;
use Filament\Actions\CreateAction;
use Filament\Actions\EditAction;
use Filament\Forms\Components\KeyValue;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\Textarea;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Toggle;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Columns\ToggleColumn;
use Filament\Tables\Table;
use UnitEnum;

class GamificationAchievementResource extends Resource
{
    protected static ?string $model = GamificationAchievement::class;

    protected static string|UnitEnum|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'الإنجازات والشارات';

    protected static ?string $modelLabel = 'إنجاز';

    protected static ?string $pluralModelLabel = 'الإنجازات';

    protected static ?int $navigationSort = 20;

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            TextInput::make('achievement_key')
                ->label('المعرف البرمجي')
                ->required()
                ->maxLength(100)
                ->unique(ignoreRecord: true),

            TextInput::make('title')
                ->label('اسم الإنجاز')
                ->required()
                ->maxLength(255),

            Textarea::make('description')
                ->label('وصف الإنجاز')
                ->rows(3)
                ->columnSpanFull(),

            Select::make('pillar')
                ->label('المحور')
                ->options([
                    'quran' => 'القرآن الكريم',
                    'adhkar' => 'الأذكار',
                    'dua' => 'الأدعية',
                    'sharing' => 'مشاركة الخير',
                    'general' => 'عام',
                ]),

            TextInput::make('rarity')
                ->label('درجة الندرة')
                ->maxLength(50),

            TextInput::make('icon')
                ->label('رمز الإنجاز')
                ->maxLength(100),

            KeyValue::make('requirements')
                ->label('شروط الحصول على الإنجاز')
                ->keyLabel('مفتاح الشرط')
                ->valueLabel('القيمة المطلوبة')
                ->columnSpanFull(),

            TextInput::make('sort_order')
                ->label('ترتيب العرض')
                ->numeric()
                ->integer()
                ->default(0),

            Toggle::make('active')
                ->label('الإنجاز مفعّل')
                ->default(true),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('title')
                    ->label('الإنجاز')
                    ->searchable()
                    ->sortable(),

                TextColumn::make('pillar')
                    ->label('المحور')
                    ->badge(),

                TextColumn::make('rarity')
                    ->label('الندرة')
                    ->badge(),

                TextColumn::make('achievement_key')
                    ->label('المعرف')
                    ->searchable(),

                ToggleColumn::make('active')
                    ->label('مفعّل'),
            ])
            ->defaultSort('sort_order')
            ->recordActions([
                EditAction::make(),
            ])
            ->toolbarActions([
                CreateAction::make(),
            ]);
    }

    public static function getPages(): array
    {
        return [
            'index' => ListGamificationAchievements::route('/'),
        ];
    }
}
