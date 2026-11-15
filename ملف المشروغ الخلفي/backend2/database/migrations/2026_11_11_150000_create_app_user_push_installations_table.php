<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        Schema::create('app_user_push_installations', function (Blueprint $table) {
            $table->id();
            $table->integer('app_user_id');
            $table->string('installation_id', 191)->unique();
            $table->string('platform', 20)->default('android');
            $table->string('app_version', 50)->nullable();
            $table->timestamp('last_seen_at')->nullable();
            $table->timestamps();
            $table->foreign('app_user_id')->references('id')->on('app_users')->cascadeOnDelete();
            $table->index('app_user_id');
        });
    }
    public function down(): void { Schema::dropIfExists('app_user_push_installations'); }
};
