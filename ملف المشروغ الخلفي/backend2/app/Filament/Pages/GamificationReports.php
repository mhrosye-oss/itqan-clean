<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationReports extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'التقارير والتحليلات';

    protected static ?string $slug = 'gamification-reports';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-presentation-chart-line';

    protected static ?int $navigationSort = 20;

    public function getHeading(): string
    {
        return 'التقارير والتحليلات';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة التقارير والتحليلات ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'عرض مؤشرات الاستخدام والتفاعل ومخرجات نظام التحفيز.';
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