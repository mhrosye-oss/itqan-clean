<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gamification_tasks', function (Blueprint $table) {
            $table->bigIncrements('id');

            $table->string('task_key', 100)->unique();
            $table->string('title', 150);
            $table->text('description')->nullable();

            $table->string('pillar', 30);
            $table->string('cadence', 20);

            $table->string('metric_key', 60);
            $table->unsignedInteger('target_value')->default(1);

            $table->unsignedInteger('xp_reward')->default(0);
            $table->unsignedInteger('coin_reward')->default(0);

            $table->boolean('is_repeatable')->default(false);
            $table->boolean('is_active')->default(true);

            $table->unsignedInteger('sort_order')->default(0);
            $table->json('metadata')->nullable();

            $table->timestamps();

            $table->index(['pillar', 'cadence', 'is_active']);
            $table->index(['cadence', 'sort_order']);
        });

        Schema::create('gamification_task_progress', function (Blueprint $table) {
            $table->bigIncrements('id');

            $table->integer('app_user_id');
            $table->unsignedBigInteger('task_id');

            // all للمهام الأساسية، وتاريخ اليوم أو الأسبوع للمهام المتكررة.
            $table->string('period_key', 20)->default('all');

            $table->unsignedInteger('progress_value')->default(0);
            $table->string('status', 20)->default('in_progress');

            $table->timestamp('started_at')->nullable();
            $table->timestamp('completed_at')->nullable();

            $table->timestamps();

            $table->unique(
                ['app_user_id', 'task_id', 'period_key'],
                'gam_task_progress_unique'
            );

            $table->index(['app_user_id', 'status']);
            $table->index(['task_id', 'status']);

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->foreign('task_id')
                ->references('id')
                ->on('gamification_tasks')
                ->restrictOnDelete();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gamification_task_progress');
        Schema::dropIfExists('gamification_tasks');
    }
};
