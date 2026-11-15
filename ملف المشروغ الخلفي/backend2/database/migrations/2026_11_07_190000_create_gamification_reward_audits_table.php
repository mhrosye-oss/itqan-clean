<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gamification_reward_audits', function (Blueprint $table) {
            $table->bigIncrements('id');

            $table->integer('app_user_id');

            $table->string('reward_type', 20);
            $table->unsignedBigInteger('ledger_transaction_id');

            $table->string('source_type', 50)->nullable();
            $table->unsignedBigInteger('source_id')->nullable();

            $table->decimal('amount', 18, 4);
            $table->decimal('balance_after', 18, 4);

            $table->string('idempotency_key', 191)->nullable();
            $table->json('metadata')->nullable();

            $table->timestamp('created_at')->useCurrent();

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->unique(
                ['reward_type', 'ledger_transaction_id'],
                'gamification_reward_audit_transaction_unique'
            );

            $table->index(['app_user_id', 'created_at']);
            $table->index(['source_type', 'source_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gamification_reward_audits');
    }
};
