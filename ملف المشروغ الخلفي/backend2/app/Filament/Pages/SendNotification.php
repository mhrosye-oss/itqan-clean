<?php
namespace App\Filament\Pages;

use App\Models\AppUser;
use App\Models\NotificationLog;
use App\Models\NotificationTemplate;
use App\Services\PushNotificationService;
use Filament\Forms\Components\Radio;
use Filament\Forms\Components\Select;
use Filament\Forms\Components\Textarea;
use Filament\Forms\Components\TextInput;
use Filament\Forms\Concerns\InteractsWithForms;
use Filament\Forms\Contracts\HasForms;
use Filament\Notifications\Notification;
use Filament\Pages\Page;
use Filament\Schemas\Components\Section;
use Filament\Schemas\Schema;
use Illuminate\Support\Facades\DB;

class SendNotification extends Page implements HasForms
{
    use InteractsWithForms;

    protected static string|\UnitEnum|null $navigationGroup = 'الإعدادات';
    protected static ?string $navigationLabel = 'إرسال إشعار';
    protected static ?string $title = 'لوحة إرسال الإشعارات';
    protected static ?string $slug = 'send-notification';
    protected static string|\BackedEnum|null $navigationIcon = 'heroicon-o-paper-airplane';
    protected static ?int $navigationSort = 11;

    protected string $view = 'filament.pages.send-notification';

    public ?array $data = [];

    public function mount(): void
    {
        $this->form->fill(['target_type' => 'all']);
    }

    public function form(Schema $schema): Schema
    {
        return $schema
            ->components([
                Section::make('1️⃣ القالب (اختياري)')
                    ->description('اختر قالباً لتعبئة العنوان والنص تلقائياً، أو اكتب يدوياً.')
                    ->schema([
                        Select::make('template_key')
                            ->label('القالب')
                            ->options(fn () => NotificationTemplate::where('is_active', true)
                                ->orderBy('category')->orderBy('name')
                                ->pluck('name', 'key')->toArray())
                            ->placeholder('بدون قالب — كتابة يدوية')
                            ->live()
                            ->afterStateUpdated(function ($state, $set) {
                                if (!$state) return;
                                $tpl = NotificationTemplate::where('key', $state)->first();
                                if ($tpl) {
                                    $set('title', $tpl->title_template);
                                    $set('body', $tpl->body_template);
                                }
                            }),
                    ]),

                Section::make('2️⃣ محتوى الإشعار')
                    ->schema([
                        TextInput::make('title')
                            ->label('العنوان')
                            ->required()
                            ->maxLength(200)
                            ->placeholder('مثال: تحديث جديد'),
                        Textarea::make('body')
                            ->label('النص')
                            ->required()
                            ->rows(3)
                            ->maxLength(500)
                            ->placeholder('نص الإشعار...'),
                    ]),

                Section::make('3️⃣ الفئة المستهدفة')
                    ->schema([
                        Radio::make('target_type')
                            ->label('نوع الإرسال')
                            ->options([
                                'all'     => '📢 جميع المستخدمين',
                                'user'    => '👤 مستخدم محدد',
                                'circle'  => '👥 دائرة محددة',
                                'segment' => '🎯 فئة معينة (منصة / نشاط)',
                            ])
                            ->default('all')
                            ->required()
                            ->live()
                            ->helperText(fn ($get) => $get('target_type') === 'all'
                                ? '⚠️ سيُرسَل لجميع الأجهزة المسجلة — راجع المحتوى قبل الإرسال'
                                : null),

                        Select::make('user_id')
                            ->label('المستخدم')
                            ->searchable()
                            ->getSearchResultsUsing(fn (string $search) => AppUser::query()
                                ->where('name', 'like', "%{$search}%")
                                ->orWhere('email', 'like', "%{$search}%")
                                ->limit(30)->pluck('name', 'id')->toArray())
                            ->getOptionLabelUsing(fn ($value) => AppUser::find($value)?->name)
                            ->visible(fn ($get) => $get('target_type') === 'user')
                            ->required(fn ($get) => $get('target_type') === 'user'),

                        Select::make('circle_id')
                            ->label('الدائرة')
                            ->searchable()
                            ->getSearchResultsUsing(fn (string $search) => DB::table('circles')
                                ->whereNull('deleted_at')
                                ->where('name', 'like', "%{$search}%")
                                ->limit(30)->pluck('name', 'id')->toArray())
                            ->getOptionLabelUsing(fn ($value) => DB::table('circles')->where('id', $value)->value('name'))
                            ->visible(fn ($get) => $get('target_type') === 'circle')
                            ->required(fn ($get) => $get('target_type') === 'circle'),

                        Select::make('segment')
                            ->label('الفئة')
                            ->options([
                                'android'    => '📱 أندرويد فقط',
                                'ios'        => '🍎 iOS فقط',
                                'active_7d'  => '⚡ نشط آخر 7 أيام',
                                'active_30d' => '📊 نشط آخر 30 يوم',
                            ])
                            ->visible(fn ($get) => $get('target_type') === 'segment')
                            ->required(fn ($get) => $get('target_type') === 'segment'),
                    ]),
            ])
            ->statePath('data');
    }

    public function send(): void
    {
        $data = $this->form->getState();
        $svc = app(PushNotificationService::class);

        if (!$svc->isReady()) {
            Notification::make()
                ->title('Firebase غير جاهز')
                ->body($svc->getInitError() ?? 'تحقق من ملف الاعتماد')
                ->danger()->send();
            return;
        }

        $targetType = $data['target_type'];
        $targetId = match ($targetType) {
            'user'    => $data['user_id'] ?? null,
            'circle'  => $data['circle_id'] ?? null,
            'segment' => $data['segment'] ?? null,
            default   => null,
        };

        $log = NotificationLog::create([
            'template_key' => $data['template_key'] ?? null,
            'title'        => $data['title'],
            'body'         => $data['body'],
            'target_type'  => $targetType,
            'target_id'    => $targetId ? (string) $targetId : null,
            'status'       => 'sending',
            'sent_by'      => auth()->id(),
            'payload'      => ['manual' => true],
        ]);

        try {
            $result = match ($targetType) {
                'all'     => $svc->sendToAll($data['title'], $data['body']),
                'user'    => $svc->sendToAppUser((int) $data['user_id'], $data['title'], $data['body']),
                'circle'  => $svc->sendToCircle((int) $data['circle_id'], $data['title'], $data['body']),
                'segment' => $svc->sendToSegment($data['segment'], $data['title'], $data['body']),
            };

            $success = $result['success'] ?? 0;
            $failure = $result['failure'] ?? 0;

            $log->update([
                'target_count'  => $success + $failure,
                'success_count' => $success,
                'failure_count' => $failure,
                'status'        => $failure === 0 ? 'sent' : ($success > 0 ? 'partial' : 'failed'),
                'error_message' => $result['error'] ?? null,
                'sent_at'       => now(),
            ]);

            Notification::make()
                ->title('تم الإرسال ✅')
                ->body("نجح: {$success} — فشل: {$failure}")
                ->success()
                ->send();

            $this->form->fill(['target_type' => 'all']);
        } catch (\Throwable $e) {
            $log->update([
                'status'        => 'failed',
                'error_message' => $e->getMessage(),
                'sent_at'       => now(),
            ]);

            Notification::make()
                ->title('فشل الإرسال')
                ->body($e->getMessage())
                ->danger()->send();
        }
    }

    protected function getHeaderWidgets(): array
    {
        return [\App\Filament\Widgets\NotificationStatsWidget::class];
    }
}
