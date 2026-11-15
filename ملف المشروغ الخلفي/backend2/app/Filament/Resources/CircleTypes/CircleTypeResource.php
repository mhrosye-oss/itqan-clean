<?php

namespace App\Filament\Resources\CircleTypes;

use App\Filament\Resources\CircleTypes\Pages\ListCircleTypes;
use App\Filament\Resources\CircleTypes\Pages\EditCircleType;
use App\Models\Circles\CircleType;
use Filament\Forms;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Tables;
use Filament\Tables\Table;

class CircleTypeResource extends Resource
{
    protected static ?string $model = CircleType::class;

    protected static \UnitEnum|string|null $navigationGroup = 'دوائر إتقان';
    protected static ?string $navigationLabel = 'أنواع الدوائر';
    protected static ?string $slug = 'circle-types';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-tag';
    protected static ?int $navigationSort = 1;
    protected static ?string $modelLabel = 'نوع';
    protected static ?string $pluralModelLabel = 'أنواع الدوائر';

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            Forms\Components\TextInput::make('key')
                ->label('المفتاح')
                ->required()
                ->maxLength(50)
                ->unique(ignoreRecord: true),
            Forms\Components\TextInput::make('name')
                ->label('الاسم')
                ->required()
                ->maxLength(100),
            Forms\Components\Textarea::make('description')
                ->label('الوصف')
                ->rows(3)
                ->maxLength(500),
            Forms\Components\Toggle::make('is_active')
                ->label('نشط')
                ->default(true),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')->label('#')->sortable(),
                Tables\Columns\TextColumn::make('key')->label('المفتاح')->badge()->searchable(),
                Tables\Columns\TextColumn::make('name')->label('الاسم')->searchable(),
                Tables\Columns\TextColumn::make('description')->label('الوصف')->limit(40)->toggleable(),
                Tables\Columns\TextColumn::make('circles_count')
                    ->label('عدد الدوائر')
                    ->counts('circles')
                    ->sortable(),
                Tables\Columns\IconColumn::make('is_active')->label('نشط')->boolean(),
                Tables\Columns\TextColumn::make('created_at')->label('الإنشاء')->dateTime('Y-m-d')->toggleable(),
            ])
            ->defaultSort('id');
    }

    public static function getPages(): array
    {
        return [
            'index' => ListCircleTypes::route('/'),
            'edit'  => EditCircleType::route('/{record}/edit'),
        ];
    }

    public static function canCreate(): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
