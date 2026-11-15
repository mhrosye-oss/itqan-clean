import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/features/circles/domain/circle_models.dart';

void main() {
  group('CircleModels Tests', () {
    test('CircleTypeInfo fromJson / toJson', () {
      final json = {
        'id': 1,
        'key': 'family',
        'name': 'دائرة العائلة',
        'description': 'وصف تجريبي',
      };
      final model = CircleTypeInfo.fromJson(json);
      expect(model.key, 'family');
      expect(model.name, 'دائرة العائلة');
      expect(model.description, 'وصف تجريبي');
      expect(model.toJson()['key'], 'family');
    });

    test('CircleModel fromJson parses nested type correctly', () {
      final json = {
        'uuid': 'uuid-1234',
        'name': 'عائلة إتقان',
        'description': 'دائرة هادئة',
        'status': 'active',
        'privacy_mode': 'private',
        'members_count': 5,
        'active_activities_count': 2,
        'type': {
          'key': 'family',
          'name': 'دائرة العائلة',
        },
      };
      final circle = CircleModel.fromJson(json);
      expect(circle.uuid, 'uuid-1234');
      expect(circle.name, 'عائلة إتقان');
      expect(circle.membersCount, 5);
      expect(circle.type.key, 'family');
      expect(circle.isFamily, true);
      expect(circle.isClassroom, false);
    });

    test('ActiveCircleContext handles experience and permissions', () {
      final circle = CircleModel(
        uuid: 'c-1',
        name: 'حلقة العلم',
        type:
            const CircleTypeInfo(id: 3, key: 'study_circle', name: 'حلقة علم'),
      );
      final context = ActiveCircleContext(
        circle: circle,
        permissions: const ['circle.view', 'activities.participate'],
        enabledModules: const ['majlis', 'wird'],
        dashboardKey: 'study_circle_member',
      );

      expect(context.hasPermission('circle.view'), true);
      expect(context.hasPermission('members.remove'), false);
      expect(context.isModuleEnabled('majlis'), true);
      expect(context.isModuleEnabled('garden'), false);
      expect(context.circle.name, 'حلقة العلم');
    });

    test('CircleMemberModel parses role and relationship', () {
      final json = {
        'uuid': 'm-99',
        'user_id': 99,
        'display_name': 'سارة',
        'is_managed_profile': false,
        'age_group': 'adult',
        'roles': [
          {'key': 'co_leader', 'name': 'مساعد قائد'}
        ],
        'relationship': {'key': 'mother', 'name': 'أم'},
      };
      final member = CircleMemberModel.fromJson(json);
      expect(member.uuid, 'm-99');
      expect(member.userId, 99);
      expect(member.displayName, 'سارة');
      expect(member.isManagedProfile, false);
      expect(member.primaryRole, 'مساعد قائد');
      expect(member.relationshipLabel, 'أم');
    });

    test('CircleMemberModel prefers server name and reads API member fields',
        () {
      final member = CircleMemberModel.fromJson({
        'id': 10,
        'name': 'SALAH SSQ',
        'display_name': 'عضو',
        'email': 'ssqsalah@gmail.com',
        'role': 'admin',
      });

      expect(member.userId, 10);
      expect(member.displayName, 'SALAH SSQ');
      expect(member.roleNames, ['مشرف']);
    });

    test('CircleTask reads progress and status from current user assignment',
        () {
      final task = CircleTask.fromJson(
        {
          'uuid': 'task-1',
          'title': 'تسبيح',
          'task_type': 'tasbih',
          'status': 'completed',
          'assignments': [
            {'user_id': 9, 'status': 'completed', 'progress_value': 33},
            {'user_id': 10, 'status': 'in_progress', 'progress_value': 4},
          ],
        },
        currentUserId: 10,
      );

      expect(task.status, TaskStatus.inProgress);
      expect(task.assignedToUserId, 10);
      expect(task.progressValue, 4);

      final unassignedTask = CircleTask.fromJson(
        {
          'uuid': 'task-2',
          'title': 'دعاء',
          'assignments': [
            {'user_id': 9, 'status': 'pending', 'progress_value': 0},
          ],
        },
        currentUserId: 10,
      );
      expect(unassignedTask.hasCurrentUserAssignment, isFalse);
    });

    test('CircleTask ignores root progress when assignments are present', () {
      final task = CircleTask.fromJson(
        {
          'uuid': 'task-2',
          'title': 'ختمة',
          'status': 'completed',
          'progress_value': 30,
          'assignments': [
            {'user_id': 9, 'status': 'completed', 'progress_value': 30},
          ],
        },
        currentUserId: 10,
      );

      expect(task.status, TaskStatus.pending);
      expect(task.progressValue, 0);
    });

    test('CircleTask accepts map assignment payloads and status aliases', () {
      final task = CircleTask.fromJson(
        {
          'uuid': 'task-3',
          'title': 'تلاوة',
          'priority': 'medium',
          'status': 'in progress',
          'assignments': {
            'user_id': 5,
            'status': 'in progress',
            'progress_value': 7,
          },
        },
        currentUserId: 5,
      );

      expect(task.priority, TaskPriority.normal);
      expect(task.status, TaskStatus.inProgress);
      expect(task.progressValue, 7);
      expect(task.hasCurrentUserAssignment, isTrue);
    });

    test('CircleActivityModel parses counter', () {
      final json = {
        'uuid': 'act-1',
        'title': 'تسبيح الأسرة',
        'status': 'active',
        'type': {'key': 'tasbeeh', 'name': 'المسبحة الجماعية'},
        'counter': {'current': 250, 'target': 1000},
      };
      final act = CircleActivityModel.fromJson(json);
      expect(act.uuid, 'act-1');
      expect(act.currentCount, 250);
      expect(act.targetCount, 1000);
      expect(act.progress, 0.25);
    });

    test('CircleActivityModel parses backend activity feed fields', () {
      final activity = CircleActivityModel.fromJson({
        'uuid': 'activity-1',
        'type': 'question',
        'tab_type': 'question',
        'title': 'سؤال اليوم',
        'message': 'تم نشر سؤال جديد',
        'user_name': 'أحمد',
        'created_at': '2026-11-15T08:00:00Z',
      });

      expect(activity.tabType, 'question');
      expect(activity.typeKey, 'question');
      expect(activity.typeName, 'السؤال');
      expect(activity.message, 'تم نشر سؤال جديد');
      expect(activity.userName, 'أحمد');
      expect(activity.createdAt, '2026-11-15T08:00:00Z');
    });

    test('CircleWhisperModel allowed responses', () {
      final json = {
        'uuid': 'w-1',
        'template_key': 'call_to_god',
        'content': 'موعدنا مع الله.. صلاة تجمعنا',
        'has_responded': false,
        'allowed_responses': [
          {'key': 'completed', 'label': 'أتممت بحمد الله'},
          {'key': 'will_do', 'label': 'سأفعل بإذن الله'}
        ]
      };
      final whisper = CircleWhisperModel.fromJson(json);
      expect(whisper.uuid, 'w-1');
      expect(whisper.hasResponded, false);
      expect(whisper.allowedResponses.length, 2);
    });
  });
}
