<?php

namespace App\Filament\Resources\Circles;

use App\Filament\Resources\Circles\Pages\ListCircles;
use App\Models\Circles\Circle;
use Filament\Actions;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class CircleResource extends Resource
{
    protected static ?string $model = Circle::class;

    protected static \UnitEnum|string|null $navigationGroup = 'دوائر إتقان';
    protected static ?string $navigationLabel = 'الدوائر';
    protected static ?string $slug = 'circles';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-user-group';
    protected static ?int $navigationSort = 2;
    protected static ?string $modelLabel = 'دائرة';
    protected static ?string $pluralModelLabel = 'الدوائر';

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')->label('#')->sortable(),
                Tables\Columns\TextColumn::make('uuid')->label('UUID')->limit(8)->toggleable(),
                Tables\Columns\TextColumn::make('name')->label('الاسم')->searchable()->sortable(),
                Tables\Columns\TextColumn::make('type.name')->label('النوع')->badge(),
                Tables\Columns\TextColumn::make('owner.email')->label('المالك')->searchable(),
                Tables\Columns\TextColumn::make('status')
                    ->label('الحالة')
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'active' => 'success',
                        'suspended' => 'warning',
                        'archived' => 'gray',
                        default => 'gray',
                    }),
                Tables\Columns\TextColumn::make('privacy_mode')->label('الخصوصية')->toggleable(),
                Tables\Columns\TextColumn::make('members_count')
                    ->label('الأعضاء')
                    ->counts('activeMembers')
                    ->sortable(),
                Tables\Columns\TextColumn::make('created_at')->label('الإنشاء')->dateTime('Y-m-d H:i')->sortable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('status')
                    ->label('الحالة')
                    ->options([
                        'active' => 'نشطة',
                        'suspended' => 'معلّقة',
                        'archived' => 'مؤرشفة',
                    ]),
                Tables\Filters\SelectFilter::make('type_id')
                    ->label('النوع')
                    ->relationship('type', 'name'),
                Tables\Filters\SelectFilter::make('privacy_mode')
                    ->label('الخصوصية')
                    ->options([
                        'private' => 'خاصة',
                        'invite_only' => 'بدعوة',
                        'public' => 'عامة',
                    ]),
            ])
            ->actions([
                Actions\Action::make('suspend')
                    ->label('تعليق')
                    ->icon('heroicon-o-pause')
                    ->color('warning')
                    ->requiresConfirmation()
                    ->visible(fn (Circle $r) => $r->status === 'active')
                    ->action(fn (Circle $r) => $r->update(['status' => 'suspended'])),
                Actions\Action::make('activate')
                    ->label('تفعيل')
                    ->icon('heroicon-o-play')
                    ->color('success')
                    ->requiresConfirmation()
                    ->visible(fn (Circle $r) => $r->status === 'suspended')
                    ->action(fn (Circle $r) => $r->update(['status' => 'active'])),
                Actions\Action::make('archive')
                    ->label('أرشفة')
                    ->icon('heroicon-o-archive-box')
                    ->color('gray')
                    ->requiresConfirmation()
                    ->visible(fn (Circle $r) => in_array($r->status, ['active', 'suspended'], true))
                    ->action(fn (Circle $r) => $r->update(['status' => 'archived'])),
            ])
            ->defaultSort('id', 'desc')
            ->poll('15s');
    }

    public static function getPages(): array
    {
        return ['index' => ListCircles::route('/')];
    }

    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
