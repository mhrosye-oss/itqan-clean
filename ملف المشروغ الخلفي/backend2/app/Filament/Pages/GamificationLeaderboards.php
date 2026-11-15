<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationLeaderboards extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'لوحات الترتيب';

    protected static ?string $slug = 'gamification-leaderboards';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-chart-bar-square';

    protected static ?int $navigationSort = 18;

    public function getHeading(): string
    {
        return 'لوحات الترتيب';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة لوحات الترتيب ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'إدارة لوحات الترتيب وفق قواعد عادلة تحترم الخصوصية.';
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