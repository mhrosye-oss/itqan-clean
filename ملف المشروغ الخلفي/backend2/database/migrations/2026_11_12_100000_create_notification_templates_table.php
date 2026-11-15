<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void {
        if (!Schema::hasTable('notification_templates')) {
            Schema::create('notification_templates', function (Blueprint $t) {
                $t->id();
                $t->string('key', 100)->unique();
                $t->string('name', 150);
                $t->string('category', 50)->default('system');
                $t->text('title_template');
                $t->text('body_template');
                $t->string('icon', 100)->nullable();
                $t->string('image_url', 500)->nullable();
                $t->string('action_type', 50)->nullable();
                $t->string('action_id_template', 150)->nullable();
                $t->boolean('is_active')->default(true);
                $t->timestamps();
            });
        }
    }
    public function down(): void { Schema::dropIfExists('notification_templates'); }
};
