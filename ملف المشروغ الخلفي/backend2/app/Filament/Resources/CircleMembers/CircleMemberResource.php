<?php

namespace App\Filament\Resources\CircleMembers;

use App\Filament\Resources\CircleMembers\Pages\ListCircleMembers;
use App\Models\Circles\CircleMember;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class CircleMemberResource extends Resource
{
    protected static ?string $model = CircleMember::class;

    protected static \UnitEnum|string|null $navigationGroup = 'دوائر إتقان';
    protected static ?string $navigationLabel = 'الأعضاء';
    protected static ?string $slug = 'circle-members';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-users';
    protected static ?int $navigationSort = 3;
    protected static ?string $modelLabel = 'عضو';
    protected static ?string $pluralModelLabel = 'الأعضاء';

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')->label('#')->sortable(),
                Tables\Columns\TextColumn::make('circle.name')->label('الدائرة')->searchable(),
                Tables\Columns\TextColumn::make('user.email')->label('المستخدم')->searchable(),
                Tables\Columns\TextColumn::make('role')
                    ->label('الدور')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'owner' => 'danger',
                        'admin' => 'warning',
                        'member' => 'info',
                        default => 'gray',
                    }),
                Tables\Columns\TextColumn::make('relationship')->label('العلاقة')->toggleable(),
                Tables\Columns\TextColumn::make('status')
                    ->label('الحالة')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'active' => 'success',
                        'left' => 'gray',
                        'removed' => 'danger',
                        default => 'gray',
                    }),
                Tables\Columns\TextColumn::make('joined_at')->label('تاريخ الانضمام')->dateTime('Y-m-d')->sortable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->label('الحالة')
                    ->options([
                        'active' => 'نشط',
                        'left' => 'غادر',
                        'removed' => 'مُزال',
                    ]),
                Tables\Filters\SelectFilter::make('role')
                    ->label('الدور')
                    ->options([
                        'owner' => 'مالك',
                        'admin' => 'مشرف',
                        'member' => 'عضو',
                    ]),
            ])
            ->defaultSort('id', 'desc')
            ->poll('15s');
    }

    public static function getPages(): array
    {
        return ['index' => ListCircleMembers::route('/')];
    }

    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
