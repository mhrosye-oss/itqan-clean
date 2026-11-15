<x-filament-panels::page>
    <div class="space-y-6">

        <div class="grid grid-cols-1 gap-4 md:grid-cols-2 xl:grid-cols-4">

            <x-filament::section>
                <div class="text-sm text-gray-500">المستخدمون النشطون</div>
                <div class="mt-2 text-3xl font-bold">
                    {{ number_format($stats['active_users']) }}
                </div>
                <div class="mt-1 text-xs text-gray-400">
                    المستخدمون الذين سجلوا نشاطاً
                </div>
            </x-filament::section>

            <x-filament::section>
                <div class="text-sm text-gray-500">إجمالي الأنشطة</div>
                <div class="mt-2 text-3xl font-bold">
                    {{ number_format($stats['total_activities']) }}
                </div>
                <div class="mt-1 text-xs text-gray-400">
                    جميع الأنشطة المسجلة
                </div>
            </x-filament::section>

            <x-filament::section>
                <div class="text-sm text-gray-500">إجمالي XP الممنوح</div>
                <div class="mt-2 text-3xl font-bold">
                    {{ number_format($stats['xp_granted']) }}
                </div>
                <div class="mt-1 text-xs text-gray-400">
                    مجموع معاملات XP الموجبة
                </div>
            </x-filament::section>

            <x-filament::section>
                <div class="text-sm text-gray-500">إجمالي العملات الممنوحة</div>
                <div class="mt-2 text-3xl font-bold">
                    {{ number_format($stats['coins_granted']) }}
                </div>
                <div class="mt-1 text-xs text-gray-400">
                    مجموع معاملات العملات الموجبة
                </div>
            </x-filament::section>

        </div>

        <x-filament::section>
            <x-slot name="heading">الأنشطة حسب المحور</x-slot>

            @if ($availability['activities'])
                @if ($activities->isNotEmpty())
                    <div class="overflow-x-auto">
                        <table class="w-full text-sm text-right">
                            <thead>
                                <tr class="border-b">
                                    <th class="p-3">المحور</th>
                                    <th class="p-3">عدد الأنشطة</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($activities as $activity)
                                    <tr class="border-b">
                                        <td class="p-3">{{ $activity->label }}</td>
                                        <td class="p-3 font-semibold">
                                            {{ number_format($activity->total) }}
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                @else
                    <p class="text-sm text-gray-500">لا توجد أنشطة مسجلة بعد.</p>
                @endif
            @else
                <p class="text-sm text-warning-600">
                    جدول الأنشطة غير متاح حتى الآن.
                </p>
            @endif
        </x-filament::section>

        <x-filament::section>
            <x-slot name="heading">النشاط خلال آخر سبعة أيام</x-slot>

            @if ($availability['activities'] && $dailyActivities->isNotEmpty())
                <div class="overflow-x-auto">
                    <table class="w-full text-sm text-right">
                        <thead>
                            <tr class="border-b">
                                <th class="p-3">التاريخ</th>
                                <th class="p-3">عدد الأنشطة</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($dailyActivities as $day)
                                <tr class="border-b">
                                    <td class="p-3">{{ $day->activity_day }}</td>
                                    <td class="p-3 font-semibold">
                                        {{ number_format($day->total) }}
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            @else
                <p class="text-sm text-gray-500">لا تتوفر بيانات يومية بعد.</p>
            @endif
        </x-filament::section>

        <x-filament::section>
            <x-slot name="heading">توزيع المستخدمين على العوالم</x-slot>

            @if ($availability['stages'] && $stageDistribution->isNotEmpty())
                <div class="overflow-x-auto">
                    <table class="w-full text-sm text-right">
                        <thead>
                            <tr class="border-b">
                                <th class="p-3">العالم</th>
                                <th class="p-3">المستخدمون</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($stageDistribution as $world)
                                <tr class="border-b">
                                    <td class="p-3">{{ $world->world_name }}</td>
                                    <td class="p-3 font-semibold">
                                        {{ number_format($world->users) }}
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            @else
                <p class="text-sm text-gray-500">
                    بيانات تقدم المراحل غير متاحة أو لا توجد نتائج.
                </p>
            @endif
        </x-filament::section>

        <x-filament::section>
            <x-slot name="heading">أكثر المهام إنجازاً</x-slot>

            @if ($availability['tasks'] && $topTasks->isNotEmpty())
                <div class="overflow-x-auto">
                    <table class="w-full text-sm text-right">
                        <thead>
                            <tr class="border-b">
                                <th class="p-3">المهمة</th>
                                <th class="p-3">مرات الإنجاز</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($topTasks as $task)
                                <tr class="border-b">
                                    <td class="p-3">{{ $task->title }}</td>
                                    <td class="p-3 font-semibold">
                                        {{ number_format($task->completions) }}
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            @else
                <p class="text-sm text-gray-500">
                    بيانات إنجاز المهام غير متاحة أو لا توجد نتائج.
                </p>
            @endif
        </x-filament::section>

        <div class="text-xs text-gray-400">
            هذه الصفحة إحصائية للقراءة فقط، ولا تنفذ أي تغييرات على أرصدة
            المستخدمين أو تقدمهم.
        </div>

    </div>
</x-filament-panels::page>
