<?php
namespace App\Filament\Resources;

use App\Filament\Resources\NotificationTemplates\Pages\ListNotificationTemplates;
use App\Filament\Resources\NotificationTemplates\Pages\EditNotificationTemplate;
use App\Models\NotificationTemplate;
use Filament\Forms\Components\Textarea;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Components\Toggle;
use Filament\Resources\Resource;
use Filament\Schemas\Components\Grid;
use Filament\Schemas\Components\Section;
use Filament\Schemas\Schema;
use Filament\Tables\Columns\IconColumn;
use Filament\Tables\Columns\TextColumn;
use Filament\Tables\Filters\SelectFilter;
use Filament\Tables\Table;

class NotificationTemplateResource extends Resource
{
    protected static ?string $model = NotificationTemplate::class;
    protected static string|\UnitEnum|null $navigationGroup = 'الإعدادات';
    protected static ?string $navigationLabel = 'قوالب الإشعارات';
    protected static ?string $modelLabel = 'قالب';
    protected static ?string $pluralModelLabel = 'قوالب الإشعارات';
    protected static string|\BackedEnum|null $navigationIcon = 'heroicon-o-document-duplicate';
    protected static ?int $navigationSort = 13;

    public static function form(Schema $schema): Schema
    {
        return $schema->components([
            Section::make('معلومات القالب')->schema([
                Grid::make(2)->schema([
                    TextInput::make('key')->label('المفتاح')->disabled(),
                    TextInput::make('name')->label('الاسم الظاهر')->required(),
                ]),
                Toggle::make('is_active')->label('مفعّل')->default(true)->onColor('success'),
            ]),
            Section::make('المحتوى')->schema([
                TextInput::make('title_template')
                    ->label('العنوان')
                    ->required()
                    ->helperText('يمكن استخدام متغيرات مثل {name}, {task_title}, {circle_name}'),
                Textarea::make('body_template')
                    ->label('النص')
                    ->required()
                    ->rows(3)
                    ->helperText('نفس المتغيرات متاحة'),
            ]),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                TextColumn::make('key')->label('المفتاح')->badge()->color('gray'),
                TextColumn::make('name')->label('الاسم')->searchable(),
                TextColumn::make('category')->label('الفئة')->badge()->color('info'),
                TextColumn::make('title_template')->label('العنوان')->limit(30),
                IconColumn::make('is_active')->label('مفعّل')->boolean(),
            ])
            ->defaultSort('category', 'asc')
            ->filters([
                SelectFilter::make('category')->label('الفئة')->options([
                    'system' => 'نظام', 'task' => 'مهام',
                    'whisper' => 'همسات', 'circle' => 'دوائر',
                ]),
            ]);
    }

    public static function canCreate(): bool { return false; }
    public static function canDelete($record): bool { return false; }

    public static function getPages(): array
    {
        return [
            'index' => ListNotificationTemplates::route('/'),
            'edit'  => EditNotificationTemplate::route('/{record}/edit'),
        ];
    }
}
