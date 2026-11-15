<?php

namespace App\Filament\Resources\Khatmahs;

use App\Filament\Resources\Khatmahs\Pages\ManageKhatmahs;
use App\Models\Khatmah;
use BackedEnum;
use Filament\Actions\EditAction;
use Filament\Forms\Components\TextInput;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

class KhatmahResource extends Resource
{
    protected static ?string $model = Khatmah::class;
    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedRectangleStack;
    protected static ?string $navigationLabel = 'الختمات';
    protected static ?string $modelLabel = 'ختمة';
    protected static ?string $pluralModelLabel = 'الختمات';

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            TextInput::make('name')
                ->label('اسم الختمة')
                ->required()
                ->maxLength(100),

            TextInput::make('access_code')
                ->label('كود الختمة')
                ->required()
                ->maxLength(10)
                ->unique(ignoreRecord: true),

            TextInput::make('creator_name')
                ->label('اسم المنشئ')
                ->maxLength(50),

            TextInput::make('total_pages')
                ->label('عدد الصفحات')
                ->numeric()
                ->minValue(1)
                ->default(604)
                ->required(),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('id')->label('الرقم')->sortable(),
                TextColumn::make('name')->label('الختمة')->searchable()->sortable(),
                TextColumn::make('access_code')->label('كود الختمة')->searchable(),
                TextColumn::make('creator_name')->label('المنشئ')->placeholder('غير محدد'),
                TextColumn::make('total_pages')->label('عدد الصفحات'),
                TextColumn::make('members_count')->label('عدد المشاركين')->counts('members'),
                TextColumn::make('created_at')->label('تاريخ الإنشاء')->dateTime('Y-m-d H:i')->sortable(),
            ])
            ->recordActions([
                EditAction::make()->label('تعديل'),
            ])
            ->defaultSort('created_at', 'desc');
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageKhatmahs::route('/'),
        ];
    }
}
