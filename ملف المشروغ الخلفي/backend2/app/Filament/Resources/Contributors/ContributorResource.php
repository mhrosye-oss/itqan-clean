<?php

namespace App\Filament\Resources\Contributors;

use App\Filament\Resources\Contributors\Pages\ManageContributors;
use App\Models\Contributor;
use BackedEnum;
use Filament\Actions\EditAction;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\Textarea;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Toggle;
use Filament\Resources\Resource;
use Filament\Schemas\Schema;
use Filament\Support\Icons\Heroicon;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;

class ContributorResource extends Resource
{
    protected static ?string $model = Contributor::class;

    protected static string|BackedEnum|null $navigationIcon = Heroicon::OutlinedRectangleStack;

    protected static ?string $navigationLabel = 'المساهمون';

    protected static ?string $modelLabel = 'مساهم';

    protected static ?string $pluralModelLabel = 'المساهمون';

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            TextInput::make('name')
                ->label('اسم المساهم')
                ->maxLength(100),

            TextInput::make('country')
                ->label('الدولة')
                ->maxLength(50),

            TextInput::make('amount')
                ->label('مبلغ المساهمة')
                ->numeric()
                ->minValue(0)
                ->required(),

            TextInput::make('currency')
                ->label('العملة')
                ->default('ر.ي')
                ->required()
                ->maxLength(20),

            Select::make('tier_id')
                ->label('شريحة المساهمة')
                ->relationship('tier', 'name')
                ->searchable()
                ->preload()
                ->required(),

            Select::make('status')
                ->label('حالة المساهمة')
                ->options([
                    'pending' => 'قيد المراجعة',
                    'approved' => 'معتمدة',
                    'rejected' => 'مرفوضة',
                ])
                ->default('pending')
                ->required(),

            Toggle::make('is_anonymous')
                ->label('مساهمة مجهولة الاسم')
                ->default(false),

            Toggle::make('show_amount')
                ->label('إظهار مبلغ المساهمة')
                ->default(true),

            Textarea::make('message')
                ->label('رسالة المساهم')
                ->rows(4)
                ->columnSpanFull(),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('id')
                    ->label('الرقم')
                    ->sortable(),

                TextColumn::make('name')
                    ->label('المساهم')
                    ->formatStateUsing(
                        fn ($state, $record) => $record->is_anonymous
                            ? 'فاعل خير'
                            : ($state ?: 'فاعل خير')
                    )
                    ->searchable(),

                TextColumn::make('country')
                    ->label('الدولة')
                    ->placeholder('غير محدد')
                    ->searchable(),

                TextColumn::make('amount')
                    ->label('المبلغ')
                    ->formatStateUsing(
                        fn ($state, $record) => $record->show_amount
                            ? number_format((float) $state, 2) . ' ' . $record->currency
                            : 'غير معلن'
                    ),

                TextColumn::make('tier.name')
                    ->label('الشريحة')
                    ->placeholder('غير محددة'),

                TextColumn::make('status')
                    ->label('الحالة')
                    ->badge()
                    ->formatStateUsing(fn ($state) => match ($state) {
                        'approved' => 'معتمدة',
                        'pending' => 'قيد المراجعة',
                        'rejected' => 'مرفوضة',
                        default => $state,
                    })
                    ->color(fn ($state) => match ($state) {
                        'approved' => 'success',
                        'pending' => 'warning',
                        'rejected' => 'danger',
                        default => 'gray',
                    }),

                TextColumn::make('created_at')
                    ->label('تاريخ المساهمة')
                    ->dateTime('Y-m-d H:i')
                    ->sortable(),
            ])
            ->filters([
                SelectFilter::make('status')
                    ->label('حالة المساهمة')
                    ->options([
                        'pending' => 'قيد المراجعة',
                        'approved' => 'معتمدة',
                        'rejected' => 'مرفوضة',
                    ]),

                SelectFilter::make('tier_id')
                    ->label('الشريحة')
                    ->relationship('tier', 'name'),
            ])
            ->recordActions([
                EditAction::make()
                    ->label('تعديل'),
            ])
            ->defaultSort('created_at', 'desc');
    }

    public static function getPages(): array
    {
        return [
            'index' => ManageContributors::route('/'),
        ];
    }
}
