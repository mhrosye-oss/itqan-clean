<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('khatmah_sessions')) {
            Schema::create('khatmah_sessions', function (Blueprint $t) {
                $t->id();
                $t->uuid('uuid')->unique();
                $t->unsignedBigInteger('circle_id');
                $t->unsignedInteger('created_by');
                $t->string('title', 200);
                $t->text('description')->nullable();
                $t->unsignedTinyInteger('total_parts')->default(30);
                $t->unsignedTinyInteger('completed_parts')->default(0);
                $t->enum('status', ['active', 'completed', 'cancelled'])->default('active');
                $t->timestamp('started_at')->nullable();
                $t->timestamp('completed_at')->nullable();
                $t->timestamp('deadline_at')->nullable();
                $t->timestamps();

                $t->index(['circle_id', 'status']);
                $t->foreign('circle_id')->references('id')->on('circles')->onDelete('cascade');
                $t->foreign('created_by')->references('id')->on('app_users')->onDelete('cascade');
            });
        }
    }
    public function down(): void {
        Schema::dropIfExists('khatmah_sessions');
    }
};
