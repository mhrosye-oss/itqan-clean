<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gamification_security_events', function (Blueprint $table) {
            $table->bigIncrements('id');

            $table->integer('app_user_id');
            $table->string('activity_type', 100)->nullable();
            $table->string('event_key', 100);
            $table->string('severity', 20)->default('warning');
            $table->json('details')->nullable();

            $table->timestamp('created_at')->useCurrent();

            $table->foreign('app_user_id')
                ->references('id')
                ->on('app_users')
                ->cascadeOnDelete();

            $table->index(['app_user_id', 'created_at']);
            $table->index(['event_key', 'created_at']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gamification_security_events');
    }
};
