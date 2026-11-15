<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gamification_worlds', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('world_key', 60)->unique();
            $table->string('name', 120);
            $table->text('description')->nullable();
            $table->unsignedInteger('sort_order')->default(0);
            $table->boolean('is_active')->default(true);
            $table->timestamps();
        });

        Schema::create('gamification_stages', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('world_id');

            $table->unsignedInteger('stage_number')->unique();
            $table->string('stage_key', 80)->unique();
            $table->string('name', 120);
            $table->text('description')->nullable();

            // أهداف تراكمية لكل محور.
            $table->json('requirements');

            $table->unsignedInteger('sort_order')->default(0);
            $table->boolean('is_active')->default(true);
            $table->timestamps();

            $table->foreign('world_id')
                ->references('id')
                ->on('gamification_worlds')
                ->restrictOnDelete();

            $table->index(['world_id', 'sort_order']);
        });

        Schema::create('gamification_stage_progress', function (Blueprint $table) {
            $table->bigIncrements('id');

            $table->integer('app_user_id');
            $table->unsignedBigInteger('stage_id');

            $table->string('status', 20)->default('locked');
            $table->timestamp('unlocked_at')->nullable();
            $table->timestamp('completed_at')->nullable();

            $table->timestamps();

            $table->unique(
                ['app_user_id', 'stage_id'],
                'gam_stage_user_unique'
            );

            $table->index(['app_user_id', 'status']);

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->foreign('stage_id')
                ->references('id')
                ->on('gamification_stages')
                ->restrictOnDelete();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gamification_stage_progress');
        Schema::dropIfExists('gamification_stages');
        Schema::dropIfExists('gamification_worlds');
    }
};
