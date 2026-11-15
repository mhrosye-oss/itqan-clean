<?php
namespace App\Filament\Resources\CircleWhisperTemplates;

use App\Filament\Resources\CircleWhisperTemplates\Pages\ListCircleWhisperTemplates;
use App\Models\Circles\CircleWhisperTemplate;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class CircleWhisperTemplateResource extends Resource
{
    protected static ?string $model = CircleWhisperTemplate::class;
    protected static \UnitEnum|string|null $navigationGroup = 'دوائر إتقان';
    protected static ?string $navigationLabel = 'قوالب الهمسات';
    protected static ?string $slug = 'circle-whisper-templates';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-chat-bubble-left-right';
    protected static ?int $navigationSort = 6;

    public static function table(Table $table): Table {
        return $table->columns([
            Tables\Columns\TextColumn::make('id')->label('#'),
            Tables\Columns\TextColumn::make('key')->label('المفتاح')->badge(),
            Tables\Columns\TextColumn::make('text_ar')->label('النص')->searchable(),
            Tables\Columns\TextColumn::make('category')->label('الفئة')->badge(),
            Tables\Columns\IconColumn::make('is_active')->label('نشط')->boolean(),
        ])->defaultSort('sort_order');
    }

    public static function getPages(): array {
        return ['index' => ListCircleWhisperTemplates::route('/')];
    }
    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
