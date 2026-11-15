<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gamification_referral_codes', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->integer('app_user_id')->unique();
            $table->string('code', 32)->unique();
            $table->boolean('is_active')->default(true);
            $table->timestamps();

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();
        });

        Schema::create('gamification_referral_clicks', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->unsignedBigInteger('referral_code_id');
            $table->timestamp('visited_at')->useCurrent();
            $table->string('source', 50)->nullable();
            $table->timestamps();

            $table->foreign('referral_code_id')
                ->references('id')
                ->on('gamification_referral_codes')
                ->cascadeOnDelete();

            $table->index(['referral_code_id', 'visited_at']);
        });

        Schema::create('gamification_referrals', function (Blueprint $table) {
            $table->bigIncrements('id');

            $table->integer('referrer_app_user_id');
            $table->integer('referred_app_user_id')->unique();
            $table->unsignedBigInteger('referral_code_id');

            $table->string('status', 30)->default('registered');
            $table->timestamp('registered_at')->nullable();
            $table->timestamp('first_activity_reported_at')->nullable();
            $table->timestamp('qualified_at')->nullable();

            $table->json('metadata')->nullable();
            $table->timestamps();

            $table->foreign('referrer_app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->foreign('referred_app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->foreign('referral_code_id')
                ->references('id')
                ->on('gamification_referral_codes')
                ->cascadeOnDelete();

            $table->index(['referrer_app_user_id', 'status']);
            $table->index(['status', 'registered_at']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gamification_referrals');
        Schema::dropIfExists('gamification_referral_clicks');
        Schema::dropIfExists('gamification_referral_codes');
    }
};
