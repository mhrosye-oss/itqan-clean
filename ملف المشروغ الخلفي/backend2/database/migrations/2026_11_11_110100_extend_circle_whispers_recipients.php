<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        Schema::table('circle_whispers', function (Blueprint $table) {
            if (!Schema::hasColumn('circle_whispers', 'recipient_user_id')) {
                $table->integer('recipient_user_id')->nullable()->after('sender_id');
                $table->index('recipient_user_id');
            }
            if (!Schema::hasColumn('circle_whispers', 'read_at')) {
                $table->timestamp('read_at')->nullable()->after('is_anonymous');
            }
        });
    }
    public function down(): void {
        Schema::table('circle_whispers', function (Blueprint $table) {
            $table->dropColumn(['recipient_user_id', 'read_at']);
        });
    }
};
