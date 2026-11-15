<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('circle_members', function (Blueprint $table) {
            $table->id();
            $table->uuid('uuid')->unique();
            $table->unsignedBigInteger('circle_id');
            $table->integer('user_id');
            $table->string('role', 30)->default('member');
            $table->string('relationship', 50)->nullable();
            $table->string('status', 20)->default('active');
            $table->timestamp('joined_at')->useCurrent();
            $table->timestamp('left_at')->nullable();
            $table->timestamps();
            $table->foreign('circle_id')->references('id')->on('circles')->cascadeOnDelete();
            $table->foreign('user_id')->references('id')->on('app_users')->cascadeOnDelete();
            $table->unique(['circle_id', 'user_id']);
            $table->index(['user_id', 'status']);
            $table->index(['circle_id', 'status']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('circle_members');
    }
};
