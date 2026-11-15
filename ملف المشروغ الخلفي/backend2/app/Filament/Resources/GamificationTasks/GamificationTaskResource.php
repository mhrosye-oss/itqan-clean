<?php

namespace App\Filament\Resources\GamificationTasks;

use App\Filament\Resources\GamificationTasks\Pages\ListGamificationTasks;
use App\Models\Gamification\GamificationTask;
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

class GamificationTaskResource extends Resource
{
    protected static ?string $model = GamificationTask::class;

    protected static string|UnitEnum|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'المهام والتحديات';

    protected static ?string $modelLabel = 'مهمة';

    protected static ?string $pluralModelLabel = 'المهام';

    protected static ?int $navigationSort = 10;

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            TextInput::make('task_key')
                ->label('المعرف البرمجي')
                ->required()
                ->maxLength(100)
                ->unique(ignoreRecord: true),

            TextInput::make('title')
                ->label('اسم المهمة')
                ->required()
                ->maxLength(255),

            Textarea::make('description')
                ->label('وصف المهمة')
                ->rows(3)
                ->columnSpanFull(),

            Select::make('pillar')
                ->label('المحور')
                ->options([
                    'quran' => 'القرآن الكريم',
                    'adhkar' => 'الأذكار',
                    'dua' => 'الأدعية',
                    'sharing' => 'مشاركة الخير',
                ])
                ->required(),

            Select::make('cadence')
                ->label('نوع المهمة')
                ->options([
                    'core' => 'أساسية',
                    'daily' => 'يومية',
                    'weekly' => 'أسبوعية',
                ])
                ->required(),

            TextInput::make('metric_key')
                ->label('مفتاح النشاط')
                ->required()
                ->maxLength(100),

            TextInput::make('target_value')
                ->label('الهدف المطلوب')
                ->numeric()
                ->integer()
                ->minValue(1)
                ->required(),

            TextInput::make('xp_reward')
                ->label('مكافأة XP')
                ->numeric()
                ->integer()
                ->minValue(0)
                ->required(),

            TextInput::make('coin_reward')
                ->label('مكافأة العملات')
                ->numeric()
                ->integer()
                ->minValue(0)
                ->required(),

            TextInput::make('sort_order')
                ->label('ترتيب العرض')
                ->numeric()
                ->integer()
                ->default(0),

            Toggle::make('is_repeatable')
                ->label('قابلة للتكرار')
                ->default(false),

            Toggle::make('is_active')
                ->label('مفعّلة')
                ->default(true),

            KeyValue::make('metadata')
                ->label('بيانات إضافية')
                ->columnSpanFull(),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('title')
                    ->label('المهمة')
                    ->searchable()
                    ->sortable(),

                TextColumn::make('pillar')
                    ->label('المحور')
                    ->badge(),

                TextColumn::make('cadence')
                    ->label('التكرار')
                    ->badge(),

                TextColumn::make('target_value')
                    ->label('الهدف')
                    ->sortable(),

                TextColumn::make('xp_reward')
                    ->label('XP')
                    ->sortable(),

                TextColumn::make('coin_reward')
                    ->label('العملات')
                    ->sortable(),

                ToggleColumn::make('is_active')
                    ->label('مفعّلة'),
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
            'index' => ListGamificationTasks::route('/'),
        ];
    }
}
