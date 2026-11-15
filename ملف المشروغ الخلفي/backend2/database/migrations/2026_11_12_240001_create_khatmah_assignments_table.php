<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('khatmah_assignments')) {
            Schema::create('khatmah_assignments', function (Blueprint $t) {
                $t->id();
                $t->uuid('uuid')->unique();
                $t->unsignedBigInteger('khatmah_id');
                $t->integer('user_id');                    // ← integer (وليس unsignedInteger) ليتوافق مع app_users.id
                $t->unsignedTinyInteger('part_number');
                $t->string('status', 20)->default('pending');  // ← string بدل enum (أكثر مرونة)
                $t->timestamp('completed_at')->nullable();
                $t->integer('reassigned_from_user_id')->nullable();
                $t->timestamps();

                $t->index(['khatmah_id', 'status'], 'khatmah_assignments_status_idx');
                $t->index('user_id', 'khatmah_assignments_user_idx');
                $t->unique(['khatmah_id', 'part_number'], 'khatmah_assignments_part_unique');
                // بدون foreign keys — نتجنب مشاكل النوع، ونعتمد على logic في الكود
            });
        }
    }
    public function down(): void {
        Schema::dropIfExists('khatmah_assignments');
    }
};
