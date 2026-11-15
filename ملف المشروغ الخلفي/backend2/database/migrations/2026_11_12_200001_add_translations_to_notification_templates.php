<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::table('notification_templates', function (Blueprint $t) {
            if (!Schema::hasColumn('notification_templates', 'title_translations')) {
                $t->json('title_translations')->nullable();
            }
            if (!Schema::hasColumn('notification_templates', 'body_translations')) {
                $t->json('body_translations')->nullable();
            }
        });
    }
    public function down(): void {
        Schema::table('notification_templates', function (Blueprint $t) {
            $t->dropColumn(['title_translations', 'body_translations']);
        });
    }
};
