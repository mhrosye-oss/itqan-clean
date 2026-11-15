<?php

namespace App\Filament\Resources\KhatmahMembers;

use App\Filament\Resources\KhatmahMembers\Pages\ManageKhatmahMembers;
use App\Models\KhatmahMember;
use BackedEnum;
use Filament\Actions\EditAction;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Toggle;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

class KhatmahMemberResource extends Resource
{
    protected static ?string $model = KhatmahMember::class;
    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedRectangleStack;
    protected static ?string $navigationLabel = 'أعضاء الختمات';
    protected static ?string $modelLabel = 'مشارك في ختمة';
    protected static ?string $pluralModelLabel = 'أعضاء الختمات';

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            Select::make('khatmah_id')
                ->label('الختمة')
                ->relationship('khatmah', 'name')
                ->searchable()
                ->preload()
                ->required(),

            TextInput::make('member_name')
                ->label('اسم المشارك')
                ->required()
                ->maxLength(50),

            TextInput::make('start_page')
                ->label('من الصفحة')
                ->numeric()
                ->minValue(1)
                ->maxValue(604)
                ->required(),

            TextInput::make('end_page')
                ->label('إلى الصفحة')
                ->numeric()
                ->minValue(1)
                ->maxValue(604)
                ->required(),

            TextInput::make('member_code')
                ->label('الكود الشخصي')
                ->maxLength(20)
                ->unique(ignoreRecord: true),

            Toggle::make('is_completed')
                ->label('اكتملت القراءة')
                ->default(false),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('id')->label('الرقم')->sortable(),
                TextColumn::make('khatmah.name')->label('الختمة')->searchable(),
                TextColumn::make('member_name')->label('المشارك')->searchable(),
                TextColumn::make('start_page')->label('من'),
                TextColumn::make('end_page')->label('إلى'),
                TextColumn::make('member_code')->label('الكود')->searchable(),
                TextColumn::make('is_completed')
                    ->label('الحالة')
                    ->badge()
                    ->formatStateUsing(fn ($state) => $state ? 'مكتمل' : 'قيد القراءة')
                    ->color(fn ($state) => $state ? 'success' : 'warning'),
            ])
            ->recordActions([
                EditAction::make()->label('تعديل'),
            ])
            ->defaultSort('id', 'desc');
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageKhatmahMembers::route('/'),
        ];
    }
}
