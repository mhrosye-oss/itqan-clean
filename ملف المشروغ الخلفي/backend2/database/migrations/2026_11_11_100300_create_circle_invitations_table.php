<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('circle_invitations', function (Blueprint $table) {
            $table->id();
            $table->uuid('uuid')->unique();
            $table->unsignedBigInteger('circle_id');
            $table->integer('created_by');
            $table->string('code_hash', 64)->index();
            $table->string('suggested_role', 30)->default('member');
            $table->unsignedInteger('max_uses')->default(1);
            $table->unsignedInteger('uses_count')->default(0);
            $table->timestamp('expires_at')->nullable();
            $table->timestamp('revoked_at')->nullable();
            $table->timestamps();
            $table->foreign('circle_id')->references('id')->on('circles')->cascadeOnDelete();
            $table->foreign('created_by')->references('id')->on('app_users')->restrictOnDelete();
            $table->index(['circle_id', 'revoked_at']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('circle_invitations');
    }
};
