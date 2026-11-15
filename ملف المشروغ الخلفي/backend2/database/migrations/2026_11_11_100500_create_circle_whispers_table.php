<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('circle_whispers', function (Blueprint $table) {
            $table->id();
            $table->uuid('uuid')->unique();
            $table->unsignedBigInteger('circle_id');
            $table->integer('sender_id');
            $table->string('template_key', 50);
            $table->text('message_text')->nullable();
            $table->boolean('is_anonymous')->default(false);
            $table->timestamps();
            $table->foreign('circle_id')->references('id')->on('circles')->cascadeOnDelete();
            $table->foreign('sender_id')->references('id')->on('app_users')->cascadeOnDelete();
            $table->index(['circle_id', 'created_at']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('circle_whispers');
    }
};
