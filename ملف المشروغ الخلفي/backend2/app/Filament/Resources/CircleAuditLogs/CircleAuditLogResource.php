<?php

namespace App\Filament\Resources\CircleAuditLogs;

use App\Filament\Resources\CircleAuditLogs\Pages\ListCircleAuditLogs;
use App\Models\Circles\CircleAuditLog;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;

class CircleAuditLogResource extends Resource
{
    protected static ?string $model = CircleAuditLog::class;

    protected static \UnitEnum|string|null $navigationGroup = 'دوائر إتقان';
    protected static ?string $navigationLabel = 'سجل الأحداث';
    protected static ?string $slug = 'circle-audit-logs';
    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-shield-check';
    protected static ?int $navigationSort = 5;
    protected static ?string $modelLabel = 'حدث';
    protected static ?string $pluralModelLabel = 'سجل الأحداث';

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\TextColumn::make('id')->label('#')->sortable(),
                Tables\Columns\TextColumn::make('circle.name')->label('الدائرة')->placeholder('—')->searchable(),
                Tables\Columns\TextColumn::make('actor.email')->label('المستخدم')->placeholder('—'),
                Tables\Columns\TextColumn::make('event_type')
                    ->label('نوع الحدث')
                    ->badge()
                    ->color(fn (string $state): string => match (true) {
                        str_contains($state, 'created') => 'success',
                        str_contains($state, 'joined') => 'info',
                        str_contains($state, 'removed'), str_contains($state, 'left') => 'warning',
                        default => 'gray',
                    }),
                Tables\Columns\TextColumn::make('description')->label('الوصف')->limit(60),
                Tables\Columns\TextColumn::make('created_at')->label('الوقت')->dateTime('Y-m-d H:i:s')->sortable(),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('event_type')
                    ->label('نوع الحدث')
                    ->options([
                        'invitation_created' => 'دعوة أُنشئت',
                        'member_joined' => 'عضو انضم',
                        'member_left' => 'عضو غادر',
                        'member_removed' => 'عضو مُزال',
                        'circle_suspended' => 'دائرة معلّقة',
                        'circle_archived' => 'دائرة مؤرشفة',
                    ]),
            ])
            ->defaultSort('id', 'desc')
            ->poll('15s');
    }

    public static function getPages(): array
    {
        return ['index' => ListCircleAuditLogs::route('/')];
    }

    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }
}
