<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('study_session_participants')) {
            Schema::create('study_session_participants', function (Blueprint $t) {
                $t->id();
                $t->unsignedBigInteger('session_id');
                $t->integer('user_id');
                $t->timestamp('joined_at')->nullable();
                $t->timestamp('left_at')->nullable();
                $t->unsignedSmallInteger('focus_minutes')->default(0);
                $t->timestamps();
                $t->unique(['session_id', 'user_id'], 'study_participants_unique');
                $t->index('user_id');
            });
        }
    }
    public function down(): void { Schema::dropIfExists('study_session_participants'); }
};
