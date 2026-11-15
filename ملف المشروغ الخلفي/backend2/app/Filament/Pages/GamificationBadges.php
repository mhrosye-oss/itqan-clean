<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationBadges extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'الشارات';

    protected static ?string $slug = 'gamification-badges';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-trophy';

    protected static ?int $navigationSort = 13;

    public function getHeading(): string
    {
        return 'الشارات';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة الشارات ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'إدارة الشارات وشروط استحقاقها وعرضها.';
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