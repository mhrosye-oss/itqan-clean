<?php
namespace Database\Seeders;

use App\Models\NotificationTemplate;
use Illuminate\Database\Seeder;

class NotificationTemplateSeeder extends Seeder
{
    public function run(): void
    {
        $templates = [
            ['key' => 'welcome', 'name' => 'ترحيب بمستخدم جديد', 'category' => 'system',
             'title_template' => 'مرحباً {name}!',
             'body_template' => 'أهلاً بك في إتقان. ابدأ رحلتك الآن واكتشف الدوائر!',
             'icon' => 'waving_hand', 'action_type' => 'open_home', 'is_active' => true],

            ['key' => 'task_assigned', 'name' => 'إسناد مهمة جديدة', 'category' => 'task',
             'title_template' => 'مهمة جديدة: {task_title}',
             'body_template' => 'أسند إليك {assigner_name} مهمة في دائرة {circle_name}.',
             'icon' => 'clipboard', 'action_type' => 'open_task',
             'action_id_template' => '{task_uuid}', 'is_active' => true],

            ['key' => 'task_completed', 'name' => 'إكمال مهمة', 'category' => 'task',
             'title_template' => 'تم إنجاز المهمة: {task_title}',
             'body_template' => 'أنجز {user_name} المهمة في دائرة {circle_name}.',
             'icon' => 'check_circle', 'action_type' => 'open_task',
             'action_id_template' => '{task_uuid}', 'is_active' => true],

            ['key' => 'task_overdue', 'name' => 'مهمة متأخرة', 'category' => 'task',
             'title_template' => 'مهمة متأخرة: {task_title}',
             'body_template' => 'تجاوزت المهمة في دائرة {circle_name} موعدها. بادر بإنجازها.',
             'icon' => 'clock_alert', 'action_type' => 'open_task',
             'action_id_template' => '{task_uuid}', 'is_active' => true],

            ['key' => 'whisper_received', 'name' => 'همسة جديدة', 'category' => 'whisper',
             'title_template' => 'همسة من {sender_name}',
             'body_template' => 'وصلتك همسة جديدة في دائرة {circle_name}.',
             'icon' => 'chat_bubble', 'action_type' => 'open_whisper',
             'action_id_template' => '{whisper_uuid}', 'is_active' => true],

            ['key' => 'circle_invitation', 'name' => 'دعوة لدائرة', 'category' => 'circle',
             'title_template' => 'دعوة للانضمام إلى {circle_name}',
             'body_template' => 'دعاك {inviter_name} للانضمام إلى دائرة {circle_name}.',
             'icon' => 'user_plus', 'action_type' => 'open_invitation',
             'action_id_template' => '{invitation_uuid}', 'is_active' => true],

            ['key' => 'circle_member_joined', 'name' => 'عضو انضم للدائرة', 'category' => 'circle',
             'title_template' => 'عضو جديد في {circle_name}',
             'body_template' => 'انضم {member_name} إلى دائرتك {circle_name}.',
             'icon' => 'user_add', 'action_type' => 'open_circle',
             'action_id_template' => '{circle_uuid}', 'is_active' => true],

            ['key' => 'circle_member_left', 'name' => 'عضو غادر الدائرة', 'category' => 'circle',
             'title_template' => 'مغادرة من {circle_name}',
             'body_template' => 'غادر {member_name} دائرة {circle_name}.',
             'icon' => 'user_minus', 'action_type' => 'open_circle',
             'action_id_template' => '{circle_uuid}', 'is_active' => true],

            ['key' => 'announcement', 'name' => 'إعلان عام', 'category' => 'system',
             'title_template' => '{title}',
             'body_template' => '{body}',
             'icon' => 'megaphone', 'action_type' => 'open_home', 'is_active' => true],
        ];

        foreach ($templates as $tpl) {
            NotificationTemplate::updateOrCreate(['key' => $tpl['key']], $tpl);
        }
        $this->command->info('✅ Seeded ' . count($templates) . ' notification templates.');
    }
}
