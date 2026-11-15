<?php
namespace App\Filament\Pages;

use App\Models\Setting;
use Filament\Forms\Components\Toggle;
use Filament\Forms\Concerns\InteractsWithForms;
use Filament\Forms\Contracts\HasForms;
use Filament\Notifications\Notification;
use Filament\Pages\Page;
use Filament\Schemas\Components\Grid;
use Filament\Schemas\Components\Section;
use Filament\Schemas\Schema;

class NotificationSettings extends Page implements HasForms
{
    use InteractsWithForms;

    protected static string|\UnitEnum|null $navigationGroup = 'الإعدادات';
    protected static ?string $navigationLabel = 'إعدادات الإشعارات';
    protected static ?string $title = 'إدارة إشعارات التطبيق (FCM)';
    protected static ?string $slug = 'notification-settings';
    protected static string|\BackedEnum|null $navigationIcon = 'heroicon-o-bell';
    protected static ?int $navigationSort = 10;

    protected string $view = 'filament.pages.notification-settings';

    public ?array $data = [];

    public function mount(): void
    {
        $this->form->fill([
            'global_enabled'      => Setting::get('push_notifications_enabled', '1') === '1',
            'task_alerts'         => Setting::get('push_task_alerts_enabled', '1') === '1',
            'whisper_alerts'      => Setting::get('push_whisper_alerts_enabled', '1') === '1',
            'circle_alerts'       => Setting::get('push_circle_alerts_enabled', '1') === '1',
            'announcement_alerts' => Setting::get('push_announcement_alerts_enabled', '1') === '1',
            'welcome_alerts'      => Setting::get('push_welcome_alerts_enabled', '1') === '1',
            'platform_android'    => Setting::get('push_platform_android_enabled', '1') === '1',
            'platform_ios'        => Setting::get('push_platform_ios_enabled', '1') === '1',
        ]);
    }

    public function form(Schema $schema): Schema
    {
        return $schema->components([
            Section::make('1️⃣ التحكم العام')
                ->description('المفتاح الرئيسي — إن أُوقف، لن يُرسَل أي إشعار بغض النظر عن باقي المفاتيح.')
                ->schema([
                    Toggle::make('global_enabled')
                        ->label('تفعيل الإشعارات للتطبيق بالكامل')
                        ->helperText('إذا تم إيقافه، لن يتم إرسال أي إشعار لأي مستخدم.')
                        ->default(true)
                        ->onColor('success')
                        ->offColor('danger'),
                ]),

            Section::make('2️⃣ أنواع الإشعارات')
                ->description('تحكم دقيق لكل نوع. لن يعمل أي نوع إذا كان المفتاح العام مُعطّلاً.')
                ->schema([
                    Grid::make(2)->schema([
                        Toggle::make('task_alerts')
                            ->label('المهام (إسناد / إكمال / تأخر)')
                            ->default(true)->onColor('success'),
                        Toggle::make('whisper_alerts')
                            ->label('الهمسات')
                            ->default(true)->onColor('success'),
                        Toggle::make('circle_alerts')
                            ->label('أحداث الدوائر (دعوة / انضمام / مغادرة)')
                            ->default(true)->onColor('success'),
                        Toggle::make('announcement_alerts')
                            ->label('الإعلانات العامة')
                            ->default(true)->onColor('success'),
                        Toggle::make('welcome_alerts')
                            ->label('رسالة الترحيب للمستخدم الجديد')
                            ->default(true)->onColor('success'),
                    ]),
                ]),

            Section::make('3️⃣ المنصات')
                ->description('إن أُوقف أحد المنصتين، لن تُرسَل إشعارات أجهزتها حتى لو كان النوع مفعّلاً.')
                ->schema([
                    Grid::make(2)->schema([
                        Toggle::make('platform_android')
                            ->label('📱 أندرويد')
                            ->default(true)->onColor('success'),
                        Toggle::make('platform_ios')
                            ->label('🍎 iOS')
                            ->default(true)->onColor('success'),
                    ]),
                ]),
        ])->statePath('data');
    }

    public function save(): void
    {
        $d = $this->form->getState();

        Setting::set('push_notifications_enabled',        $d['global_enabled'] ? '1' : '0');
        Setting::set('push_task_alerts_enabled',          $d['task_alerts'] ? '1' : '0');
        Setting::set('push_whisper_alerts_enabled',       $d['whisper_alerts'] ? '1' : '0');
        Setting::set('push_circle_alerts_enabled',        $d['circle_alerts'] ? '1' : '0');
        Setting::set('push_announcement_alerts_enabled',  $d['announcement_alerts'] ? '1' : '0');
        Setting::set('push_welcome_alerts_enabled',       $d['welcome_alerts'] ? '1' : '0');
        Setting::set('push_platform_android_enabled',     $d['platform_android'] ? '1' : '0');
        Setting::set('push_platform_ios_enabled',         $d['platform_ios'] ? '1' : '0');

        Notification::make()
            ->title('✅ تم حفظ الإعدادات بنجاح')
            ->success()
            ->send();
    }

    protected function getHeaderWidgets(): array
    {
        return [\App\Filament\Widgets\NotificationStatsWidget::class];
    }
}
