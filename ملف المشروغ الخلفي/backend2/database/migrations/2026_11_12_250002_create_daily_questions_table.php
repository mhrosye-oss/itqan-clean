<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('daily_questions')) {
            Schema::create('daily_questions', function (Blueprint $t) {
                $t->id();
                $t->uuid('uuid')->unique();
                $t->unsignedBigInteger('circle_id');
                $t->integer('created_by');
                $t->string('question', 500);
                $t->text('options');                    // JSON: ["A","B","C","D"]
                $t->unsignedTinyInteger('correct_index');
                $t->string('category', 50)->default('general');
                $t->text('explanation')->nullable();
                $t->date('question_date');
                $t->boolean('is_active')->default(true);
                $t->timestamps();
                $t->index(['circle_id', 'question_date'], 'daily_questions_date_idx');
            });
        }
    }
    public function down(): void { Schema::dropIfExists('daily_questions'); }
};
