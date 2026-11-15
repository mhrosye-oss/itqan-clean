<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gamification_activities', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id');
            $table->string('activity_type', 60);
            $table->string('source_type', 60)->nullable();
            $table->unsignedBigInteger('source_id')->nullable();
            $table->string('idempotency_key', 100);
            $table->string('verification_status', 20)->default('pending');
            $table->json('metadata')->nullable();
            $table->timestamp('recorded_at')->nullable();
            $table->timestamps();

            $table->unique(
                ['app_user_id', 'idempotency_key'],
                'gamification_activity_user_key_unique'
            );

            $table->index(
                ['app_user_id', 'activity_type', 'recorded_at'],
                'gamification_activity_user_type_index'
            );

            $table->index(
                ['verification_status', 'recorded_at'],
                'gamification_activity_status_index'
            );

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();
        });

        Schema::create('gamification_xp_wallets', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id')->unique();
            $table->bigInteger('balance')->default(0);
            $table->timestamps();

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();
        });

        Schema::create('gamification_xp_transactions', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id');
            $table->unsignedBigInteger('activity_id')->nullable()->unique();
            $table->bigInteger('amount');
            $table->bigInteger('balance_after');
            $table->string('reason', 100);
            $table->string('idempotency_key', 100)->nullable();
            $table->json('metadata')->nullable();
            $table->timestamps();

            $table->unique(
                ['app_user_id', 'idempotency_key'],
                'gamification_xp_user_key_unique'
            );

            $table->index(['app_user_id', 'created_at']);

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->foreign('activity_id')
                ->references('id')
                ->on('gamification_activities')
                ->restrictOnDelete();
        });

        Schema::create('gamification_coin_wallets', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id')->unique();
            $table->bigInteger('balance')->default(0);
            $table->timestamps();

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();
        });

        Schema::create('gamification_coin_transactions', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id');
            $table->unsignedBigInteger('activity_id')->nullable()->unique();
            $table->bigInteger('amount');
            $table->bigInteger('balance_after');
            $table->string('reason', 100);
            $table->string('idempotency_key', 100)->nullable();
            $table->json('metadata')->nullable();
            $table->timestamps();

            $table->unique(
                ['app_user_id', 'idempotency_key'],
                'gamification_coin_user_key_unique'
            );

            $table->index(['app_user_id', 'created_at']);

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->foreign('activity_id')
                ->references('id')
                ->on('gamification_activities')
                ->restrictOnDelete();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gamification_coin_transactions');
        Schema::dropIfExists('gamification_coin_wallets');
        Schema::dropIfExists('gamification_xp_transactions');
        Schema::dropIfExists('gamification_xp_wallets');
        Schema::dropIfExists('gamification_activities');
    }
};
