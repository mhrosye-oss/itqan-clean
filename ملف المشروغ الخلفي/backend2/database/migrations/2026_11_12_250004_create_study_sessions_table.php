<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('study_sessions')) {
            Schema::create('study_sessions', function (Blueprint $t) {
                $t->id();
                $t->uuid('uuid')->unique();
                $t->unsignedBigInteger('circle_id');
                $t->integer('created_by');
                $t->string('title', 200);
                $t->text('description')->nullable();
                $t->unsignedSmallInteger('duration_minutes')->default(25);
                $t->timestamp('starts_at')->nullable();
                $t->string('status', 20)->default('scheduled');
                $t->unsignedSmallInteger('focus_minutes_total')->default(0);
                $t->timestamps();
                $t->index(['circle_id', 'status'], 'study_sessions_status_idx');
            });
        }
    }
    public function down(): void { Schema::dropIfExists('study_sessions'); }
};
