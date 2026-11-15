<?php
namespace App\Filament\Resources;

use App\Filament\Resources\NotificationLogs\Pages\ListNotificationLogs;
use App\Models\NotificationLog;
use Filament\Resources\Resource;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;

class NotificationLogResource extends Resource
{
    protected static ?string $model = NotificationLog::class;
    protected static string|\UnitEnum|null $navigationGroup = 'الإعدادات';
    protected static ?string $navigationLabel = 'سجل الإشعارات';
    protected static ?string $modelLabel = 'إشعار';
    protected static ?string $pluralModelLabel = 'سجل الإشعارات';
    protected static string|\BackedEnum|null $navigationIcon = 'heroicon-o-document-text';
    protected static ?int $navigationSort = 12;

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('created_at')
                    ->label('التاريخ')
                    ->dateTime('Y-m-d H:i')
                    ->sortable(),
                TextColumn::make('title')
                    ->label('العنوان')
                    ->limit(40)
                    ->searchable()
                    ->tooltip(fn ($record) => $record->title),
                TextColumn::make('body')
                    ->label('النص')
                    ->limit(30)
                    ->toggleable()
                    ->tooltip(fn ($record) => $record->body),
                TextColumn::make('target_type')
                    ->label('الهدف')
                    ->badge()
                    ->formatStateUsing(fn ($state) => match ($state) {
                        'all' => 'الجميع',
                        'user' => 'مستخدم',
                        'circle' => 'دائرة',
                        'segment' => 'فئة',
                        default => $state,
                    })
                    ->color('info'),
                TextColumn::make('success_count')
                    ->label('نجح')
                    ->color('success')
                    ->badge(),
                TextColumn::make('failure_count')
                    ->label('فشل')
                    ->color('danger')
                    ->badge(),
                TextColumn::make('status')
                    ->label('الحالة')
                    ->badge()
                    ->formatStateUsing(fn ($state) => match ($state) {
                        'sent' => 'تم',
                        'partial' => 'جزئي',
                        'failed' => 'فشل',
                        'sending' => 'جارٍ',
                        'queued' => 'بالانتظار',
                        default => $state,
                    })
                    ->color(fn ($state) => match ($state) {
                        'sent' => 'success',
                        'partial' => 'warning',
                        'failed' => 'danger',
                        default => 'gray',
                    }),
                TextColumn::make('error_message')
                    ->label('خطأ')
                    ->limit(30)
                    ->toggleable()
                    ->color('danger')
                    ->placeholder('—'),
            ])
            ->defaultSort('created_at', 'desc')
            ->filters([
                SelectFilter::make('status')->label('الحالة')->options([
                    'sent' => 'تم', 'partial' => 'جزئي', 'failed' => 'فشل',
                    'sending' => 'جارٍ', 'queued' => 'بالانتظار',
                ]),
                SelectFilter::make('target_type')->label('الهدف')->options([
                    'all' => 'الجميع', 'user' => 'مستخدم',
                    'circle' => 'دائرة', 'segment' => 'فئة',
                ]),
                SelectFilter::make('template_key')->label('القالب')
                    ->options(fn () => NotificationLog::query()
                        ->whereNotNull('template_key')
                        ->distinct()->pluck('template_key', 'template_key')->toArray()),
            ]);
    }

    public static function canCreate(): bool { return false; }
    public static function canEdit($record): bool { return false; }
    public static function canDelete($record): bool { return false; }

    public static function getPages(): array
    {
        return [
            'index' => ListNotificationLogs::route('/'),
        ];
    }
}
