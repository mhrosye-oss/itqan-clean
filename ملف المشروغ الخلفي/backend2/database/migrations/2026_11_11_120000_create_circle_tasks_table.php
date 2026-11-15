<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        Schema::create('circle_tasks', function (Blueprint $table) {
            $table->id();
            $table->uuid('uuid')->unique();
            $table->unsignedBigInteger('circle_id');
            $table->integer('created_by');
            $table->string('title', 150);
            $table->text('description')->nullable();
            $table->string('task_type', 30)->default('custom'); // quran|adhkar|dua|custom
            $table->unsignedInteger('target_value')->default(1);
            $table->string('target_unit', 20)->default('times'); // pages|times|minutes
            $table->unsignedInteger('xp_reward')->default(0);
            $table->timestamp('due_at')->nullable();
            $table->string('priority', 20)->default('normal'); // low|normal|high
            $table->boolean('is_recurring')->default(false);
            $table->string('recurring_pattern', 30)->nullable(); // daily|weekly|monthly
            $table->timestamps();

            $table->foreign('circle_id')->references('id')->on('circles')->cascadeOnDelete();
            $table->foreign('created_by')->references('id')->on('app_users')->restrictOnDelete();
            $table->index(['circle_id', 'due_at']);
        });
    }
    public function down(): void { Schema::dropIfExists('circle_tasks'); }
};
