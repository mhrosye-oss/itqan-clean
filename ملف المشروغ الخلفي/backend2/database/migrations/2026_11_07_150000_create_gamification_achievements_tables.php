<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gamification_achievements', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('achievement_key', 100)->unique();
            $table->string('title', 150);
            $table->text('description')->nullable();
            $table->string('pillar', 30)->default('general');
            $table->string('rarity', 20)->default('common');
            $table->string('icon', 80)->nullable();
            $table->json('requirements');
            $table->boolean('is_active')->default(true);
            $table->unsignedInteger('sort_order')->default(0);
            $table->timestamps();

            $table->index(['pillar', 'is_active']);
        });

        Schema::create('gamification_user_achievements', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id');
            $table->unsignedBigInteger('achievement_id');
            $table->timestamp('earned_at');
            $table->timestamps();

            $table->unique(
                ['app_user_id', 'achievement_id'],
                'gam_user_achievement_unique'
            );

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->foreign('achievement_id')
                ->references('id')
                ->on('gamification_achievements')
                ->restrictOnDelete();

            $table->index(['app_user_id', 'earned_at']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gamification_user_achievements');
        Schema::dropIfExists('gamification_achievements');
    }
};
