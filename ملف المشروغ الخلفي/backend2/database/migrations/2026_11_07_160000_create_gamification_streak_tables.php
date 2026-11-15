<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gamification_activity_days', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id');
            $table->date('activity_date');
            $table->unsignedInteger('activity_count')->default(0);
            $table->json('pillars')->nullable();
            $table->timestamps();

            $table->unique(
                ['app_user_id', 'activity_date'],
                'gam_activity_day_unique'
            );

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->index(['app_user_id', 'activity_date']);
        });

        Schema::create('gamification_user_streaks', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id')->unique();

            $table->unsignedInteger('current_streak')->default(0);
            $table->unsignedInteger('longest_streak')->default(0);

            $table->date('last_active_date')->nullable();
            $table->date('longest_streak_achieved_at')->nullable();

            $table->timestamps();

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gamification_user_streaks');
        Schema::dropIfExists('gamification_activity_days');
    }
};
