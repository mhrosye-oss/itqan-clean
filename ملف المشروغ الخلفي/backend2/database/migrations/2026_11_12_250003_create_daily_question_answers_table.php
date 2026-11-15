<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('daily_question_answers')) {
            Schema::create('daily_question_answers', function (Blueprint $t) {
                $t->id();
                $t->unsignedBigInteger('question_id');
                $t->integer('user_id');
                $t->unsignedTinyInteger('chosen_index');
                $t->boolean('is_correct')->default(false);
                $t->timestamps();
                $t->unique(['question_id', 'user_id'], 'daily_q_answers_unique');
                $t->index('user_id');
            });
        }
    }
    public function down(): void { Schema::dropIfExists('daily_question_answers'); }
};
