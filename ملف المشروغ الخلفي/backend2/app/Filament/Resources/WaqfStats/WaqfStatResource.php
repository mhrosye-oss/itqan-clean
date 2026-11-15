<?php

namespace App\Filament\Resources\WaqfStats;

use App\Filament\Resources\WaqfStats\Pages\ManageWaqfStats;
use App\Models\WaqfStat;
use BackedEnum;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

class WaqfStatResource extends Resource
{
    protected static ?string $model = WaqfStat::class;
    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedRectangleStack;
    protected static ?string $navigationLabel = 'إحصاءات الوقف';
    protected static ?string $modelLabel = 'إحصائية وقف';
    protected static ?string $pluralModelLabel = 'إحصاءات الوقف';

    public static function form(Schema $schema): Schema
    {
        return $schema->components([]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('id')->label('الرقم')->sortable(),
                TextColumn::make('user_id')->label('معرّف المستخدم')->searchable(),
                TextColumn::make('ayahs_read')->label('الآيات المقروءة')->sortable(),
                TextColumn::make('khatmahs_completed')->label('الختمات المكتملة')->sortable(),
                TextColumn::make('tasbih_count')->label('عدد التسبيحات')->sortable(),
            ])
            ->defaultSort('id', 'desc');
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageWaqfStats::route('/'),
        ];
    }
}
