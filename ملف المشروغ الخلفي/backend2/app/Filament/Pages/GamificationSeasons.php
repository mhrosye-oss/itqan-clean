<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationSeasons extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'المواسم';

    protected static ?string $slug = 'gamification-seasons';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-calendar-days';

    protected static ?int $navigationSort = 17;

    public function getHeading(): string
    {
        return 'المواسم';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة المواسم ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'إدارة مواسم التحفيز وتواريخها ونتائجها.';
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