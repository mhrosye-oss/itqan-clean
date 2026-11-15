<?php

namespace App\Filament\Resources\ContributorTiers;

use App\Filament\Resources\ContributorTiers\Pages\ManageContributorTiers;
use App\Models\ContributorTier;
use BackedEnum;
use Filament\Actions\EditAction;
use Filament\Forms\Components\TextInput;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

class ContributorTierResource extends Resource
{
    protected static ?string $model = ContributorTier::class;
    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedRectangleStack;
    protected static ?string $navigationLabel = 'شرائح المساهمين';
    protected static ?string $modelLabel = 'شريحة مساهمة';
    protected static ?string $pluralModelLabel = 'شرائح المساهمين';

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            TextInput::make('name')
                ->label('اسم الشريحة')
                ->required()
                ->maxLength(50),

            TextInput::make('min_amount')
                ->label('الحد الأدنى للمساهمة')
                ->numeric()
                ->minValue(0)
                ->required(),

            TextInput::make('color_hex')
                ->label('رمز اللون')
                ->placeholder('#D4AF37')
                ->maxLength(10)
                ->regex('/^#[0-9A-Fa-f]{6}$/'),

            TextInput::make('icon_name')
                ->label('اسم الأيقونة')
                ->maxLength(50),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('id')->label('الرقم')->sortable(),
                TextColumn::make('name')->label('الشريحة')->searchable()->sortable(),
                TextColumn::make('min_amount')->label('الحد الأدنى')->sortable(),
                TextColumn::make('color_hex')->label('اللون'),
                TextColumn::make('icon_name')->label('الأيقونة'),
                TextColumn::make('contributors_count')
                    ->label('عدد المساهمين')
                    ->counts('contributors'),
            ])
            ->recordActions([
                EditAction::make()->label('تعديل'),
            ])
            ->defaultSort('min_amount');
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageContributorTiers::route('/'),
        ];
    }
}
