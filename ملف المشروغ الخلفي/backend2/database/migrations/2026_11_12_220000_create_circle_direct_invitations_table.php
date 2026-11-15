<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('circle_direct_invitations')) {
            Schema::create('circle_direct_invitations', function (Blueprint $t) {
                $t->id();
                $t->uuid('uuid')->unique();
                $t->unsignedBigInteger('circle_id');
                $t->unsignedInteger('invited_user_id');
                $t->unsignedInteger('invited_by');
                $t->enum('status', ['pending', 'accepted', 'declined', 'expired', 'cancelled'])->default('pending');
                $t->text('message')->nullable();
                $t->timestamp('expires_at')->nullable();
                $t->timestamp('accepted_at')->nullable();
                $t->timestamp('declined_at')->nullable();
                $t->timestamps();

                $t->index(['circle_id', 'invited_user_id', 'status'], 'cdi_circle_user_status_idx');
                $t->index('invited_user_id', 'cdi_invited_user_idx');
                $t->foreign('circle_id')->references('id')->on('circles')->onDelete('cascade');
                $t->foreign('invited_user_id')->references('id')->on('app_users')->onDelete('cascade');
                $t->foreign('invited_by')->references('id')->on('app_users')->onDelete('cascade');
            });
        }
    }
    public function down(): void {
        Schema::dropIfExists('circle_direct_invitations');
    }
};
