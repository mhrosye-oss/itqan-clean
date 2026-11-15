<?php

namespace App\Filament\Resources\GamificationStages;

use App\Filament\Resources\GamificationStages\Pages\ListGamificationStages;
use App\Models\Gamification\GamificationStage;
use App\Models\Gamification\GamificationWorld;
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

class GamificationStageResource extends Resource
{
    protected static ?string $model = GamificationStage::class;

    protected static string|UnitEnum|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'المراحل الثلاثون';

    protected static ?string $modelLabel = 'مرحلة';

    protected static ?string $pluralModelLabel = 'المراحل';

    protected static ?int $navigationSort = 40;

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            Select::make('world_id')
                ->label('العالم')
                ->options(fn () => GamificationWorld::query()
                    ->orderBy('sort_order')
                    ->pluck('name', 'id')
                    ->all())
                ->searchable()
                ->required(),

            TextInput::make('stage_number')
                ->label('رقم المرحلة')
                ->numeric()
                ->integer()
                ->minValue(1)
                ->maxValue(30)
                ->required(),

            TextInput::make('title')
                ->label('اسم المرحلة')
                ->required()
                ->maxLength(255),

            Textarea::make('description')
                ->label('وصف المرحلة')
                ->rows(3)
                ->columnSpanFull(),

            KeyValue::make('requirements')
                ->label('متطلبات المحاور')
                ->keyLabel('المحور')
                ->valueLabel('العدد المطلوب')
                ->columnSpanFull(),

            Toggle::make('is_active')
                ->label('المرحلة مفعّلة')
                ->default(true),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('stage_number')
                    ->label('رقم المرحلة')
                    ->sortable(),

                TextColumn::make('title')
                    ->label('المرحلة')
                    ->searchable()
                    ->sortable(),

                TextColumn::make('world.name')
                    ->label('العالم')
                    ->sortable(),

                ToggleColumn::make('is_active')
                    ->label('مفعّلة'),
            ])
            ->defaultSort('stage_number')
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
            'index' => ListGamificationStages::route('/'),
        ];
    }
}
