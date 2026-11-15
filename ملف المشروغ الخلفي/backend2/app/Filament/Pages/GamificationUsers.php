<?php

namespace App\Filament\Pages;

use Filament\Pages\Page;

class GamificationUsers extends Page
{
    protected string $view = 'filament.pages.itqan-module';

    protected static \UnitEnum|string|null $navigationGroup = 'إدارة التحفيز';

    protected static ?string $navigationLabel = 'المستخدمون';

    protected static ?string $slug = 'gamification-users';

    protected static \BackedEnum|string|null $navigationIcon = 'heroicon-o-users';

    protected static ?int $navigationSort = 10;

    public function getHeading(): string
    {
        return 'المستخدمون';
    }

    public function getSubheading(): ?string
    {
        return 'إدارة المستخدمون ضمن منصة إتقان';
    }

    public function getDescription(): string
    {
        return 'إدارة ملفات المشاركين في نظام التحفيز وحالة المشاركة والخصوصية.';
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