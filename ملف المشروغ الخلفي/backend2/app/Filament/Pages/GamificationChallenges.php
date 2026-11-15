<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationChallenges extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'التحديات';

    protected static ?string $slug = 'gamification-challenges';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-flag';

    protected static ?int $navigationSort = 16;

    public function getHeading(): string
    {
        return 'التحديات';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة التحديات ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'إدارة التحديات الفردية والجماعية ومراحلها.';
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