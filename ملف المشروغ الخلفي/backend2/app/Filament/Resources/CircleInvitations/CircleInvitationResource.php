<?php

namespace App\Filament\Resources\CircleInvitations;

use App\Filament\Resources\CircleInvitations\Pages\ListCircleInvitations;
use App\Models\Circles\CircleInvitation;
use Filament\Actions;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class CircleInvitationResource extends Resource
{
    protected static ?string $model = CircleInvitation::class;

    protected static \UnitEnum|string|null $navigationGroup = 'دوائر إتقان';
    protected static ?string $navigationLabel = 'الدعوات';
    protected static ?string $slug = 'circle-invitations';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-envelope';
    protected static ?int $navigationSort = 4;
    protected static ?string $modelLabel = 'دعوة';
    protected static ?string $pluralModelLabel = 'الدعوات';

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')->label('#')->sortable(),
                Tables\Columns\TextColumn::make('circle.name')->label('الدائرة')->searchable(),
                Tables\Columns\TextColumn::make('creator.email')->label('أنشأها')->searchable(),
                Tables\Columns\TextColumn::make('suggested_role')->label('الدور المقترح')->badge(),
                Tables\Columns\TextColumn::make('uses_count')
                    ->label('الاستخدامات')
                    ->formatStateUsing(fn ($record) => $record->uses_count . '/' . $record->max_uses),
                Tables\Columns\TextColumn::make('expires_at')
                    ->label('ينتهي في')
                    ->dateTime('Y-m-d H:i')
                    ->color(fn ($record) => $record->expires_at && $record->expires_at->isPast() ? 'danger' : null),
                Tables\Columns\TextColumn::make('status')
                    ->label('الحالة')
                    ->getStateUsing(function ($record) {
                        if ($record->revoked_at) return 'ملغاة';
                        if ($record->expires_at && $record->expires_at->isPast()) return 'منتهية';
                        if ($record->uses_count >= $record->max_uses) return 'مستنفدة';
                        return 'صالحة';
                    })
                    ->badge()
                    ->color(fn (string $state): string => match ($state) {
                        'صالحة' => 'success',
                        'منتهية' => 'warning',
                        'مستنفدة' => 'gray',
                        'ملغاة' => 'danger',
                        default => 'gray',
                    }),
                Tables\Columns\TextColumn::make('created_at')->label('الإنشاء')->dateTime('Y-m-d H:i')->sortable(),
            ])
            ->actions([
                Actions\Action::make('revoke')
                    ->label('إلغاء')
                    ->icon('heroicon-o-x-circle')
                    ->color('danger')
                    ->requiresConfirmation()
                    ->visible(fn (CircleInvitation $r) => $r->revoked_at === null)
                    ->action(fn (CircleInvitation $r) => $r->update(['revoked_at' => now()])),
            ])
            ->defaultSort('id', 'desc')
            ->poll('15s');
    }

    public static function getPages(): array
    {
        return ['index' => ListCircleInvitations::route('/')];
    }

    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
