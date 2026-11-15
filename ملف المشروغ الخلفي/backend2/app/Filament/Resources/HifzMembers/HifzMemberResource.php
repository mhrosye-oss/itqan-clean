<?php

namespace App\Filament\Resources\HifzMembers;

use App\Filament\Resources\HifzMembers\Pages\ManageHifzMembers;
use App\Models\HifzMember;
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

class HifzMemberResource extends Resource
{
    protected static ?string $model = HifzMember::class;
    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedRectangleStack;
    protected static ?string $navigationLabel = 'أعضاء الحفظ';
    protected static ?string $modelLabel = 'مشارك';
    protected static ?string $pluralModelLabel = 'أعضاء الحفظ';

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            Select::make('challenge_id')
                ->label('تحدي الحفظ')
                ->relationship('challenge', 'name')
                ->searchable()
                ->preload()
                ->required(),

            TextInput::make('member_name')
                ->label('اسم المشارك')
                ->required()
                ->maxLength(50),

            TextInput::make('member_code')
                ->label('الكود الشخصي')
                ->maxLength(20)
                ->unique(ignoreRecord: true),

            TextInput::make('assigned_surah')
                ->label('السورة المخصصة')
                ->maxLength(100),

            Toggle::make('is_completed')
                ->label('اكتمل الحفظ')
                ->default(false),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('id')->label('الرقم')->sortable(),
                TextColumn::make('challenge.name')->label('التحدي')->searchable(),
                TextColumn::make('member_name')->label('المشارك')->searchable(),
                TextColumn::make('assigned_surah')->label('السورة')->placeholder('غير محددة'),
                TextColumn::make('member_code')->label('الكود')->searchable(),
                TextColumn::make('is_completed')
                    ->label('الحالة')
                    ->badge()
                    ->formatStateUsing(fn ($state) => $state ? 'مكتمل' : 'قيد الحفظ')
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
            'index' => ManageHifzMembers::route('/'),
        ];
    }
}
