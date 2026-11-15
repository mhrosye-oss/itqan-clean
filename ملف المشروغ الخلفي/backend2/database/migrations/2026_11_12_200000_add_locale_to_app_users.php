<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        if (!Schema::hasColumn('app_users', 'locale')) {
            Schema::table('app_users', function (Blueprint $t) {
                $t->string('locale', 5)->default('ar')->after('email');
            });
        }
    }
    public function down(): void {
        Schema::table('app_users', function (Blueprint $t) {
            $t->dropColumn('locale');
        });
    }
};
