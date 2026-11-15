<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationAudit extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'سجل التدقيق';

    protected static ?string $slug = 'gamification-audit';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-shield-check';

    protected static ?int $navigationSort = 21;

    public function getHeading(): string
    {
        return 'سجل التدقيق';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة سجل التدقيق ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'مراجعة العمليات الإدارية وأحداث النظام والتغييرات الحساسة.';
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