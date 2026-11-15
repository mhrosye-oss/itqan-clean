<?php
namespace App\Filament\Widgets;

use Filament\Widgets\StatsOverviewWidget as BaseWidget;
use Filament\Widgets\StatsOverviewWidget\Stat;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class NotificationStatsWidget extends BaseWidget
{
    // بدون static — هذا هو الشكل الصحيح في إصدارك
    protected ?string $pollingInterval = '30s';

    protected function getStats(): array
    {
        $table = 'app_user_push_installations';

        if (!Schema::hasTable($table)) {
            return [
                Stat::make('الأجهزة', '—')
                    ->description('جدول الأجهزة غير موجود')
                    ->color('danger'),
            ];
        }

        $stats = [
            Stat::make('الأجهزة المسجلة', DB::table($table)->count())
                ->description('إجمالي الأجهزة المتصلة بـ FCM')
                ->descriptionIcon('heroicon-m-device-phone-mobile')
                ->color('primary'),
        ];

        // نشطة اليوم — فقط إذا كان العمود موجوداً
        if (Schema::hasColumn($table, 'last_seen_at')) {
            $stats[] = Stat::make('نشطة اليوم',
                DB::table($table)->whereDate('last_seen_at', today())->count()
            )
                ->description('أجهزة فُتح فيها التطبيق اليوم')
                ->descriptionIcon('heroicon-m-bolt')
                ->color('success');
        }

        // توزيع المنصات — فقط إذا كان العمود موجوداً
        if (Schema::hasColumn($table, 'platform')) {
            $android = DB::table($table)->where('platform', 'android')->count();
            $ios     = DB::table($table)->where('platform', 'ios')->count();
            $stats[] = Stat::make('Android / iOS', "{$android} / {$ios}")
                ->description('توزيع المنصات')
                ->descriptionIcon('heroicon-m-chart-pie')
                ->color('info');
        }

        return $stats;
    }
}
