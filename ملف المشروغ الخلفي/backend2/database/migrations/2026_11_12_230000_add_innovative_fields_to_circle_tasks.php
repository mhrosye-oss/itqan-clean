<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        Schema::table('circle_tasks', function (Blueprint $t) {
            if (!Schema::hasColumn('circle_tasks', 'is_secret')) {
                $t->boolean('is_secret')->default(false);
            }
            if (!Schema::hasColumn('circle_tasks', 'action_type')) {
                $t->string('action_type', 30)->nullable();
            }
            if (!Schema::hasColumn('circle_tasks', 'next_user_id')) {
                $t->unsignedBigInteger('next_user_id')->nullable();
            }
            if (!Schema::hasColumn('circle_tasks', 'current_value')) {
                $t->unsignedInteger('current_value')->default(0);
            }
            if (!Schema::hasColumn('circle_tasks', 'evidence_url')) {
                $t->string('evidence_url', 500)->nullable();
            }
            if (!Schema::hasColumn('circle_tasks', 'evidence_required')) {
                $t->boolean('evidence_required')->default(false);
            }
        });
    }
    public function down(): void {
        Schema::table('circle_tasks', function (Blueprint $t) {
            $t->dropColumn(['is_secret','action_type','next_user_id','current_value','evidence_url','evidence_required']);
        });
    }
};
