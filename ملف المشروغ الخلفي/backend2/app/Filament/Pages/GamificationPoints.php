<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationPoints extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'النقاط والخبرة';

    protected static ?string $slug = 'gamification-points';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-star';

    protected static ?int $navigationSort = 11;

    public function getHeading(): string
    {
        return 'النقاط والخبرة';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة النقاط والخبرة ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'متابعة سجل نقاط الخبرة وقواعد منح النقاط والأرصدة.';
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