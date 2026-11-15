<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationLevels extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'المستويات';

    protected static ?string $slug = 'gamification-levels';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-chart-bar';

    protected static ?int $navigationSort = 12;

    public function getHeading(): string
    {
        return 'المستويات';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة المستويات ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'تعريف مستويات التقدم وشروط الانتقال بينها.';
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