<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('dua_responses')) {
            Schema::create('dua_responses', function (Blueprint $t) {
                $t->id();
                $t->unsignedBigInteger('dua_request_id');
                $t->integer('user_id');
                $t->timestamps();
                $t->unique(['dua_request_id', 'user_id'], 'dua_responses_unique');
                $t->index('user_id');
            });
        }
    }
    public function down(): void { Schema::dropIfExists('dua_responses'); }
};
