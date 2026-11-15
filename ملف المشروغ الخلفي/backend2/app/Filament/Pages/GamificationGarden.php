<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationGarden extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'حديقة الأثر';

    protected static ?string $slug = 'gamification-garden';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-sparkles';

    protected static ?int $navigationSort = 19;

    public function getHeading(): string
    {
        return 'حديقة الأثر';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة حديقة الأثر ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'إدارة عناصر حديقة الأثر بوصفها تمثيلاً بصرياً للتقدم داخل التطبيق.';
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