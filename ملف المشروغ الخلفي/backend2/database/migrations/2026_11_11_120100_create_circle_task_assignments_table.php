<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        Schema::create('circle_task_assignments', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('task_id');
            $table->integer('user_id');
            $table->string('status', 20)->default('pending'); // pending|in_progress|completed|skipped
            $table->unsignedInteger('progress_value')->default(0);
            $table->timestamp('completed_at')->nullable();
            $table->text('notes')->nullable();
            $table->timestamps();

            $table->foreign('task_id')->references('id')->on('circle_tasks')->cascadeOnDelete();
            $table->foreign('user_id')->references('id')->on('app_users')->cascadeOnDelete();
            $table->unique(['task_id', 'user_id']);
            $table->index(['user_id', 'status']);
        });
    }
    public function down(): void { Schema::dropIfExists('circle_task_assignments'); }
};
