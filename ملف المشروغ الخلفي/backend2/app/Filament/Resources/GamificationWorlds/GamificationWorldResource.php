<?php

namespace App\Filament\Resources\GamificationWorlds;

use App\Filament\Resources\GamificationWorlds\Pages\ListGamificationWorlds;
use App\Models\Gamification\GamificationWorld;
use Filament\Actions\CreateAction;
use Filament\Actions\EditAction;
use Filament\Forms\Components\Textarea;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Toggle;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Columns\ToggleColumn;
use Filament\Tables\Table;
use UnitEnum;

class GamificationWorldResource extends Resource
{
    protected static ?string $model = GamificationWorld::class;

    protected static string|UnitEnum|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'العوالم';

    protected static ?string $modelLabel = 'عالم';

    protected static ?string $pluralModelLabel = 'العوالم';

    protected static ?int $navigationSort = 30;

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            TextInput::make('world_key')
                ->label('المعرف البرمجي')
                ->required()
                ->maxLength(100)
                ->unique(ignoreRecord: true),

            TextInput::make('name')
                ->label('اسم العالم')
                ->required()
                ->maxLength(255),

            Textarea::make('description')
                ->label('وصف العالم')
                ->rows(4)
                ->columnSpanFull(),

            TextInput::make('sort_order')
                ->label('ترتيب العالم')
                ->numeric()
                ->integer()
                ->default(0),

            Toggle::make('is_active')
                ->label('العالم مفعّل')
                ->default(true),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('name')
                    ->label('العالم')
                    ->searchable()
                    ->sortable(),

                TextColumn::make('world_key')
                    ->label('المعرف')
                    ->searchable(),

                TextColumn::make('sort_order')
                    ->label('الترتيب')
                    ->sortable(),

                ToggleColumn::make('is_active')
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
            'index' => ListGamificationWorlds::route('/'),
        ];
    }
}
