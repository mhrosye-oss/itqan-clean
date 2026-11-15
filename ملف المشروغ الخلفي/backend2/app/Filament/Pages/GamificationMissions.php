<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationMissions extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'المهام';

    protected static ?string $slug = 'gamification-missions';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-clipboard-document-check';

    protected static ?int $navigationSort = 15;

    public function getHeading(): string
    {
        return 'المهام';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة المهام ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'إنشاء المهام ومتابعة إكمالها وقواعد احتساب التقدم.';
    }

    public function getOverviewCards(): array
    {
        return [
            [
                'label' => 'إجمالي السجلات',
                'value' => '—',
                'note' => 'بانتظار ربط قاعدة البيانات',
            ],
            [
                'label' => 'الحالة',
                'value' => 'جاهز',
                'note' => 'واجهة الإدارة منشأة',
            ],
            [
                'label' => 'آخر تحديث',
                'value' => '—',
                'note' => 'لا توجد بيانات تشغيلية بعد',
            ],
            [
                'label' => 'إجراءات معلقة',
                'value' => '—',
                'note' => 'تحدد بعد ربط الوحدة',
            ],
        ];
    }
}