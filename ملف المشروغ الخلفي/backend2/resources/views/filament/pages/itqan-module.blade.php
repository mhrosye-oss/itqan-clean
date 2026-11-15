<x-filament-panels::page>
    <div class="itqan-page">
        <section class="itqan-hero">
            <h2>{{ $this->getHeading() }}</h2>
            <p>{{ $this->getSubheading() }}</p>
        </section>

        <section class="itqan-grid">
            @foreach ($this->getOverviewCards() as $card)
                <article class="itqan-card">
                    <div class="itqan-card-label">{{ $card['label'] }}</div>
                    <div class="itqan-card-value">{{ $card['value'] }}</div>
                    <div class="itqan-card-note">{{ $card['note'] }}</div>
                </article>
            @endforeach
        </section>

        <section class="itqan-panel">
            <h3>نظرة عامة</h3>
            <p style="color:#718078;font-size:13px;line-height:2">
                {{ $this->getDescription() }}
            </p>
            <div style="margin-top:18px">
                <span class="itqan-tag">وحدة إتقان</span>
                <span class="itqan-tag">واجهة الإدارة</span>
                <span class="itqan-tag">جاهزة للربط بالبيانات</span>
            </div>
        </section>

        <section class="itqan-panel">
            <h3>بيانات الوحدة</h3>
            <div class="itqan-empty">
                <div style="font-size:25px;margin-bottom:10px">◇</div>
                <strong>لم يتم ربط بيانات هذه الوحدة بعد</strong>
                <p style="font-size:12px;margin-top:8px">
                    ستظهر السجلات والإحصاءات هنا بعد تنفيذ طبقة البيانات والصلاحيات الخاصة بهذه الوحدة.
                </p>
            </div>
        </section>
    </div>
</x-filament-panels::page>
