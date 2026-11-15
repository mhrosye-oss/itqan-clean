<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationSettings extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'إعدادات التحفيز';

    protected static ?string $slug = 'gamification-settings';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-cog-6-tooth';

    protected static ?int $navigationSort = 22;

    public function getHeading(): string
    {
        return 'إعدادات التحفيز';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة إعدادات التحفيز ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'إدارة إعدادات النظام وسياسات المشاركة والخصوصية.';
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