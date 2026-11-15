<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('dua_requests')) {
            Schema::create('dua_requests', function (Blueprint $t) {
                $t->id();
                $t->uuid('uuid')->unique();
                $t->unsignedBigInteger('circle_id');
                $t->integer('created_by');
                $t->integer('target_user_id')->nullable();
                $t->string('request_text', 1000);
                $t->boolean('is_anonymous')->default(false);
                $t->string('status', 20)->default('open');
                $t->unsignedInteger('prayer_count')->default(0);
                $t->timestamp('answered_at')->nullable();
                $t->timestamps();
                $t->index(['circle_id', 'status'], 'dua_circle_status_idx');
            });
        }
    }
    public function down(): void { Schema::dropIfExists('dua_requests'); }
};
