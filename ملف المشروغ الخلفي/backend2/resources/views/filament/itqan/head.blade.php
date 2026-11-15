<style>
:root {
    --itqan-green: #087f5b;
    --itqan-green-dark: #065f46;
    --itqan-green-soft: #e8f5ef;
    --itqan-gold: #c49a36;
    --itqan-ink: #172b25;
    --itqan-muted: #718078;
    --itqan-border: #e5ece8;
    --itqan-bg: #f5f8f6;
}
html, body, body * {
    font-family: Tahoma, Arial, sans-serif;
}
body {
    direction: rtl;
}
.fi-layout {
    direction: rtl;
    background: var(--itqan-bg);
}
.fi-sidebar {
    border-left: 1px solid var(--itqan-border);
    border-right: 0 !important;
}
.fi-sidebar-header {
    background: linear-gradient(145deg, #075b43, #087f5b) !important;
    color: white !important;
}
.fi-sidebar-header * {
    color: white !important;
}
.fi-sidebar-nav {
    padding: 12px;
}
.fi-sidebar-item a {
    border-radius: 12px !important;
    margin-block: 3px;
}
.fi-sidebar-item-active a {
    background: var(--itqan-green-soft) !important;
    color: var(--itqan-green-dark) !important;
    font-weight: 700;
}
.fi-topbar {
    background: white !important;
    border-bottom: 1px solid var(--itqan-border);
}
.fi-main {
    background: var(--itqan-bg);
}
.fi-header-heading {
    color: var(--itqan-ink);
    font-weight: 800;
}
.fi-btn-color-primary {
    background: var(--itqan-green) !important;
}
.fi-btn-color-primary:hover {
    background: var(--itqan-green-dark) !important;
}
.fi-section, .fi-ta-ctn, .fi-wi-stats-overview-stat {
    border-color: var(--itqan-border) !important;
    border-radius: 16px !important;
}
.fi-input-wrp, .fi-select-input {
    border-radius: 10px !important;
}
.fi-login-page {
    background:
        radial-gradient(circle at 15% 15%, rgba(196,154,54,.12), transparent 28%),
        linear-gradient(145deg, #eaf5ef, #f8faf9 55%, #f3f7f4);
}
.fi-simple-main {
    border: 1px solid #e5ece8;
    border-radius: 24px !important;
    box-shadow: 0 22px 70px rgba(6,95,70,.10) !important;
    overflow: hidden;
}
.fi-simple-header {
    padding-top: 25px;
}
.fi-simple-header-heading {
    color: #075b43 !important;
    font-weight: 900 !important;
}
.fi-simple-header-subheading {
    color: #718078 !important;
}
.fi-simple-main .fi-btn {
    border-radius: 12px !important;
    min-height: 46px;
    font-weight: 700;
}
.fi-logo {
    color: var(--itqan-green-dark);
}
.itqan-page {
    direction: rtl;
    color: var(--itqan-ink);
}
.itqan-hero {
    background: linear-gradient(125deg, #075b43, #07845e);
    color: white;
    border-radius: 20px;
    padding: 25px;
    position: relative;
    overflow: hidden;
    margin-bottom: 22px;
}
.itqan-hero:after {
    content: "";
    position: absolute;
    width: 210px;
    height: 210px;
    left: -55px;
    top: -95px;
    border: 1px solid rgba(255,255,255,.15);
    border-radius: 50%;
    box-shadow: 0 0 0 24px rgba(255,255,255,.035),
                0 0 0 48px rgba(255,255,255,.025);
}
.itqan-hero h2 {
    font-size: 23px;
    font-weight: 900;
    margin: 0 0 9px;
}
.itqan-hero p {
    color: rgba(255,255,255,.82);
    margin: 0;
    font-size: 14px;
}
.itqan-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 14px;
    margin-bottom: 22px;
}
.itqan-card {
    background: white;
    border: 1px solid var(--itqan-border);
    border-radius: 16px;
    padding: 18px;
    min-width: 0;
}
.itqan-card-label {
    color: var(--itqan-muted);
    font-size: 13px;
    margin-bottom: 12px;
}
.itqan-card-value {
    font-size: 25px;
    color: var(--itqan-green-dark);
    font-weight: 900;
}
.itqan-card-note {
    color: var(--itqan-muted);
    font-size: 12px;
    margin-top: 8px;
}
.itqan-panel {
    background: white;
    border: 1px solid var(--itqan-border);
    border-radius: 16px;
    padding: 20px;
    margin-bottom: 18px;
}
.itqan-panel h3 {
    font-size: 16px;
    font-weight: 800;
    margin: 0 0 12px;
}
.itqan-empty {
    padding: 28px 15px;
    border: 1px dashed #d7e3dc;
    border-radius: 13px;
    color: var(--itqan-muted);
    text-align: center;
    background: #fbfdfb;
}
.itqan-tag {
    display: inline-block;
    background: var(--itqan-green-soft);
    color: var(--itqan-green-dark);
    border-radius: 20px;
    padding: 5px 10px;
    font-size: 12px;
    font-weight: 700;
}
.itqan-gold {
    color: var(--itqan-gold);
}
@media(max-width: 900px) {
    .itqan-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
}
@media(max-width: 520px) {
    .itqan-grid { grid-template-columns: 1fr 1fr; gap: 9px; }
    .itqan-card { padding: 13px; }
    .itqan-card-value { font-size: 21px; }
    .itqan-hero { padding: 19px; }
}
</style>
