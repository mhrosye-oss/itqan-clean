<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('notification_log')) {
            Schema::create('notification_log', function (Blueprint $t) {
                $t->id();
                $t->string('template_key', 100)->nullable();
                $t->string('title', 500);
                $t->text('body');
                $t->string('target_type', 30);
                $t->string('target_id', 100)->nullable();
                $t->unsignedInteger('target_count')->default(0);
                $t->unsignedInteger('success_count')->default(0);
                $t->unsignedInteger('failure_count')->default(0);
                $t->string('status', 20)->default('queued');
                $t->unsignedBigInteger('sent_by')->nullable();
                $t->text('error_message')->nullable();
                $t->json('payload')->nullable();
                $t->timestamp('sent_at')->nullable();
                $t->timestamps();
                $t->index(['template_key', 'sent_at']);
                $t->index('status');
            });
        }
    }
    public function down(): void { Schema::dropIfExists('notification_log'); }
};
