<?php

namespace App\Filament\Resources\HifzChallenges;

use App\Filament\Resources\HifzChallenges\Pages\ManageHifzChallenges;
use App\Models\HifzChallenge;
use BackedEnum;
use Filament\Actions\EditAction;
use Filament\Forms\Components\TextInput;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Table;

class HifzChallengeResource extends Resource
{
    protected static ?string $model = HifzChallenge::class;
    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedRectangleStack;
    protected static ?string $navigationLabel = 'تحديات الحفظ';
    protected static ?string $modelLabel = 'تحدي حفظ';
    protected static ?string $pluralModelLabel = 'تحديات الحفظ';

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            TextInput::make('name')
                ->label('اسم التحدي')
                ->required()
                ->maxLength(100),

            TextInput::make('creator_name')
                ->label('اسم المنشئ')
                ->maxLength(50),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('id')->label('الرقم')->sortable(),
                TextColumn::make('name')->label('التحدي')->searchable()->sortable(),
                TextColumn::make('creator_name')->label('المنشئ')->placeholder('غير محدد'),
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
            'index' => ManageHifzChallenges::route('/'),
        ];
    }
}
