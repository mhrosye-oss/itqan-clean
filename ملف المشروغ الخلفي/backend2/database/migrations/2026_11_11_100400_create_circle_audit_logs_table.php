<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('circle_audit_logs', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('circle_id')->nullable();
            $table->integer('actor_id')->nullable();
            $table->string('event_type', 50);
            $table->text('description')->nullable();
            $table->json('metadata')->nullable();
            $table->timestamp('created_at')->useCurrent();
            $table->foreign('circle_id')->references('id')->on('circles')->nullOnDelete();
            $table->foreign('actor_id')->references('id')->on('app_users')->nullOnDelete();
            $table->index(['circle_id', 'created_at']);
            $table->index(['event_type', 'created_at']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('circle_audit_logs');
    }
};
