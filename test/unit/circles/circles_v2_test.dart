import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/features/circles/data/circles_api.dart';
import 'package:itqan/features/circles/data/models/circle.dart';
import 'package:itqan/features/circles/data/models/circle_type.dart';
import 'package:itqan/features/circles/data/models/circle_task.dart';
import 'package:itqan/features/circles/data/models/circle_member.dart';
import 'package:itqan/features/circles/data/models/circle_dashboard.dart';
import 'package:itqan/features/circles/presentation/widgets/priority_badge.dart';
import 'package:itqan/features/circles/presentation/widgets/task_tile.dart';
import 'package:itqan/features/circles/presentation/widgets/circle_card.dart';
import 'package:itqan/features/circles/presentation/widgets/empty_state.dart';
import 'package:itqan/features/circles/domain/circles_providers.dart';
import 'package:itqan/features/circles/presentation/circle_community_features_screen.dart';

void main() {
  group('Circles V2 Models Tests', () {
    test('CircleType parses id, key, name, description correctly', () {
      final json = {
        'id': 1,
        'key': 'family',
        'name': 'العائلة',
        'description': 'دائرة أسرية',
      };
      final type = CircleType.fromJson(json);
      expect(type.id, 1);
      expect(type.key, 'family');
      expect(type.name, 'العائلة');
      expect(type.description, 'دائرة أسرية');
      expect(type.toJson()['key'], 'family');
    });

    test('Circle model role detection: owner vs member vs admin', () {
      const type = CircleType(id: 1, key: 'family', name: 'العائلة');

      const ownerCircle = Circle(
        uuid: 'c-1',
        name: 'دائرة الأسرة',
        type: type,
        myRole: 'owner',
        membersCount: 4,
      );
      expect(ownerCircle.isOwner, true);
      expect(ownerCircle.isAdmin, true);
      expect(ownerCircle.isMember, false);

      const leaderCircle = Circle(
        uuid: 'c-2',
        name: 'حلقة العلم',
        type: type,
        myRole: 'leader',
        membersCount: 10,
      );
      expect(leaderCircle.isOwner, true);
      expect(leaderCircle.isMember, false);

      const memberCircle = Circle(
        uuid: 'c-3',
        name: 'أصدقاء الخير',
        type: type,
        myRole: 'member',
        membersCount: 3,
      );
      expect(memberCircle.isOwner, false);
      expect(memberCircle.isAdmin, false);
      expect(memberCircle.isMember, true);
    });

    test('CircleTask model priority and status parsing', () {
      final json = {
        'uuid': 'task-100',
        'title': 'قراءة سورة الكهف',
        'priority': 'high',
        'status': 'pending',
        'assigned_to_user_id': 7,
        'is_secret': true,
      };

      final task = CircleTask.fromJson(json);
      expect(task.uuid, 'task-100');
      expect(task.title, 'قراءة سورة الكهف');
      expect(task.priority, TaskPriority.high);
      expect(task.priority.label, 'عالية');
      expect(task.status, TaskStatus.pending);
      expect(task.status.label, 'قيد الانتظار');
      expect(task.isPending, true);
      expect(task.isCompleted, false);
      expect(task.assignedToUserId, 7);
      expect(task.isSecret, true);
      expect(task.copyWith(isSecret: false).isSecret, false);
      expect(
        CircleTask.fromJson({...json, 'is_secret': '1'}).isSecret,
        true,
      );
    });

    test('CircleTask does not treat numeric circle ID as a UUID', () {
      final task = CircleTask.fromJson({
        'uuid': 'task-101',
        'title': 'ذكر',
        'circle_id': 12,
        'circle': {'uuid': 'circle-uuid', 'name': 'الأسرة'},
      });

      expect(task.circleUuid, 'circle-uuid');
      expect(task.circleName, 'الأسرة');
    });

    test('CircleTask parses assigned Quran page range from description', () {
      final task = CircleTask.fromJson({
        'uuid': 'task-quran',
        'title': 'قراءة ورد من القرآن',
        'task_type': 'quran',
        'target_value': 10,
        'target_unit': 'pages',
        'description': 'نطاق قراءة المصحف: الصفحات 21 إلى 30\nقراءة بتدبر',
      });

      expect(task.quranStartPage, 21);
      expect(task.quranEndPage, 30);
      expect(task.targetValue, 10);
    });

    test('CircleTask parses target mode, progress, and evidence requirement',
        () {
      final task = CircleTask.fromJson({
        'uuid': 'task-evidence',
        'title': 'إتمام الورد',
        'target_type': 'collective',
        'target_value': 10,
        'target_unit': 'صفحات',
        'my_progress': 3,
        'evidence_required': '1',
      });

      expect(task.targetType, 'collective');
      expect(task.progressValue, 3);
      expect(task.evidenceRequired, true);
      expect(task.copyWith(evidenceRequired: false).evidenceRequired, false);
      expect(task.toJson()['target_type'], 'collective');
      expect(task.toJson()['evidence_required'], true);
    });

    testWidgets('TaskTile displays target mode and target progress',
        (tester) async {
      final task = CircleTask.fromJson({
        'uuid': 'task-progress',
        'title': 'إتمام الورد',
        'target_type': 'collective',
        'target_value': 10,
        'target_unit': 'صفحات',
        'my_progress': 3,
      });

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TaskTile(
              task: task,
              onComplete: ({String? evidenceUrl}) async => true,
            ),
          ),
        ),
      );

      expect(find.text('جماعي'), findsOneWidget);
      expect(find.text('التقدم: 3 / 10 صفحات'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);
    });

    testWidgets('TaskTile requires and submits a valid evidence URL',
        (tester) async {
      String? submittedEvidenceUrl;
      const task = CircleTask(
        uuid: 'task-evidence',
        title: 'مهمة تتطلب إثباتاً',
        evidenceRequired: true,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TaskTile(
              task: task,
              onComplete: ({String? evidenceUrl}) async {
                submittedEvidenceUrl = evidenceUrl;
                return true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('إنجاز'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(submittedEvidenceUrl, isNull);
      expect(find.text('رابط دليل الإنجاز'), findsOneWidget);

      await tester.tap(find.text('متابعة'));
      await tester.pump();
      expect(find.text('أدخل رابطاً صحيحاً يبدأ بـ https://'), findsOneWidget);

      await tester.enterText(
          find.byType(TextField), 'https://example.com/proof');
      await tester.tap(find.text('متابعة'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(submittedEvidenceUrl, 'https://example.com/proof');
    });

    testWidgets(
        'Dua request dialog submits and reloads without framework errors',
        (tester) async {
      final api = _FakeDuaCirclesApi();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [circlesApiProvider.overrideWithValue(api)],
          child: const MaterialApp(
            home: CircleCommunityFeaturesScreen(
              circleUuid: 'circle-uuid',
              canManage: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(FloatingActionButton).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.enterText(find.byType(TextField).first, 'طلب دعاء للاختبار');
      tester.testTextInput.hide();
      await tester.tap(find.text('إرسال'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(api.createdRequestText, 'طلب دعاء للاختبار');
      expect(find.text('طلب دعاء للاختبار'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    test('CircleMember model role badges and displayName', () {
      final json = {
        'uuid': 'm-1',
        'user_id': 19,
        'display_name': 'عمر بن الخطاب',
        'role': 'owner',
        'relationship': {'name': 'أب'},
      };
      final member = CircleMember.fromJson(json);
      expect(member.uuid, 'm-1');
      expect(member.userId, 19);
      expect(member.displayName, 'عمر بن الخطاب');
      expect(member.isOwner, true);
      expect(member.roleLabel, 'مالك');
      expect(member.relationshipLabel, 'أب');
    });

    test('CircleMember uses API name from direct or nested user data', () {
      final direct = CircleMember.fromJson({
        'id': 19,
        'name': 'اسم العضو',
        'display_name': 'عضو',
      });
      final nested = CircleMember.fromJson({
        'user_id': 20,
        'user': {'name': 'اسم متداخل'},
      });

      expect(direct.userId, 19);
      expect(direct.displayName, 'اسم العضو');
      expect(nested.displayName, 'اسم متداخل');
    });

    test('CircleDashboardData parses stats and canLeave accurately', () {
      const type = CircleType(id: 1, key: 'family', name: 'العائلة');
      const ownerCircle = Circle(
        uuid: 'c-1',
        name: 'دائرتي',
        type: type,
        myRole: 'owner',
      );
      const memberCircle = Circle(
        uuid: 'c-2',
        name: 'دائرتهم',
        type: type,
        myRole: 'member',
      );

      final ownerDash = CircleDashboardData(
        circle: ownerCircle,
        membersCount: 5,
        tasksCount: 3,
        completedTasksCount: 1,
        whispersCount: 2,
      );
      expect(ownerDash.canLeave, false);

      final memberDash = CircleDashboardData(
        circle: memberCircle,
        membersCount: 5,
        tasksCount: 3,
        completedTasksCount: 1,
        whispersCount: 2,
      );
      expect(memberDash.canLeave, true);
    });
  });

  group('Circles V2 Widgets Tests', () {
    testWidgets('PriorityBadge renders high priority with label عالية',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PriorityBadge(priority: TaskPriority.high),
          ),
        ),
      );
      expect(find.text('عالية'), findsOneWidget);
    });

    testWidgets('CirclesEmptyState renders mosque icon and action buttons',
        (tester) async {
      bool createTapped = false;
      bool joinTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CirclesEmptyState(
              onCreateTap: () => createTapped = true,
              onJoinTap: () => joinTapped = true,
            ),
          ),
        ),
      );

      expect(find.text('🕌'), findsOneWidget);
      expect(find.text('لم تنضم لأي دائرة بعد'), findsOneWidget);
      expect(find.text('إنشاء دائرة'), findsOneWidget);
      expect(find.text('الانضمام بكود'), findsOneWidget);

      await tester.tap(find.text('إنشاء دائرة'));
      expect(createTapped, true);

      await tester.tap(find.text('الانضمام بكود'));
      expect(joinTapped, true);
    });

    testWidgets(
        'CircleCard displays owner buttons (لوحة التحكم / الأعضاء) when isOwner',
        (tester) async {
      const circle = Circle(
        uuid: 'c-owner-1',
        name: 'دائرة العائلة الكريمة',
        type: CircleType(id: 1, key: 'family', name: 'العائلة'),
        membersCount: 6,
        myRole: 'owner',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CircleCard(
              circle: circle,
              onTap: () {},
              onDashboardTap: () {},
              onMembersTap: () {},
              onTasksTap: () {},
              onWhispersTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('دائرة العائلة الكريمة'), findsOneWidget);
      expect(find.text('العائلة'), findsOneWidget);
      expect(find.text('6 أعضاء'), findsOneWidget);
      expect(find.text('لوحة التحكم'), findsOneWidget);
      expect(find.text('الأعضاء'), findsOneWidget);
      expect(find.text('عرض المهام'), findsNothing);
    });

    testWidgets(
        'CircleCard displays member buttons (عرض المهام / الهمسات) when isMember',
        (tester) async {
      const circle = Circle(
        uuid: 'c-member-1',
        name: 'حلقة الترتيل',
        type: CircleType(id: 2, key: 'classroom', name: 'الفصل التعليمي'),
        membersCount: 15,
        myRole: 'member',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CircleCard(
              circle: circle,
              onTap: () {},
              onDashboardTap: () {},
              onMembersTap: () {},
              onTasksTap: () {},
              onWhispersTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('حلقة الترتيل'), findsOneWidget);
      expect(find.text('عرض المهام'), findsOneWidget);
      expect(find.text('الهمسات'), findsOneWidget);
      expect(find.text('لوحة التحكم'), findsNothing);
    });

    testWidgets(
        'TaskTile displays إنجاز button only when assignedToUserId == currentUserId and pending',
        (tester) async {
      const myPendingTask = CircleTask(
        uuid: 't-1',
        title: 'قراءة جزء عم',
        priority: TaskPriority.normal,
        status: TaskStatus.pending,
        assignedToUserId: 10,
      );

      const otherPendingTask = CircleTask(
        uuid: 't-2',
        title: 'حفظ سورة النبأ',
        priority: TaskPriority.normal,
        status: TaskStatus.pending,
        assignedToUserId: 99,
      );

      const completedTask = CircleTask(
        uuid: 't-3',
        title: 'صلاة الوتر',
        priority: TaskPriority.high,
        status: TaskStatus.completed,
        assignedToUserId: 10,
      );

      // 1. My pending task: Should show "إنجاز"
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TaskTile(
              task: myPendingTask,
              currentUserId: 10,
            ),
          ),
        ),
      );
      expect(find.text('إنجاز'), findsOneWidget);

      // 2. Someone else's task: Should NOT show "إنجاز"
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TaskTile(
              task: otherPendingTask,
              currentUserId: 10,
            ),
          ),
        ),
      );
      expect(find.text('إنجاز'), findsNothing);

      // 3. Completed task: Should NOT show "إنجاز" but "تم الإنجاز بنجاح"
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TaskTile(
              task: completedTask,
              currentUserId: 10,
            ),
          ),
        ),
      );
      expect(find.text('إنجاز'), findsNothing);
      expect(find.text('تم الإنجاز بنجاح'), findsOneWidget);
    });

    testWidgets('Quran task opens only for its assigned member',
        (tester) async {
      const task = CircleTask(
        uuid: 'quran-1',
        title: 'قراءة ورد',
        taskType: 'quran',
        targetValue: 5,
        quranStartPage: 11,
        quranEndPage: 15,
        assignedToUserId: 10,
        priority: TaskPriority.normal,
        status: TaskStatus.pending,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TaskTile(
              task: task,
              currentUserId: 10,
              onComplete: _successfulTaskCompletion,
            ),
          ),
        ),
      );

      final assignedButton = tester.widget<OutlinedButton>(
        find.widgetWithText(OutlinedButton, 'اقرأ الآن'),
      );
      expect(assignedButton.onPressed, isNotNull);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TaskTile(
              task: task,
              currentUserId: 99,
              onComplete: _successfulTaskCompletion,
            ),
          ),
        ),
      );

      final unassignedButton = tester.widget<OutlinedButton>(
        find.widgetWithText(OutlinedButton, 'اقرأ الآن'),
      );
      expect(unassignedButton.onPressed, isNull);
    });

    testWidgets('tasbih task opens its dedicated counter and saves increments',
        (tester) async {
      var savedIncrements = 0;
      const task = CircleTask(
        uuid: 'tasbih-1',
        title: 'التسبيح الجماعي',
        description: 'سبحان الله',
        taskType: 'tasbih',
        targetValue: 2,
        progressValue: 1,
        priority: TaskPriority.normal,
        status: TaskStatus.inProgress,
        assignedToUserId: 10,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TaskTile(
              task: task,
              currentUserId: 10,
              onIncrement: () async {
                savedIncrements++;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('التسبيح الجماعي').first);
      await tester.pumpAndSettle();

      expect(find.text('سبحان الله'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);

      await tester.ensureVisible(find.text('سبّح'));
      await tester.tap(find.text('سبّح'));
      await tester.pumpAndSettle();

      expect(savedIncrements, 1);
      expect(find.text('أحسنت، اكتمل العدد المطلوب'), findsOneWidget);
      expect(find.text('اكتملت المهمة'), findsOneWidget);
    });
  });
}

Future<bool> _successfulTaskCompletion({String? evidenceUrl}) async => true;

class _FakeDuaCirclesApi extends CirclesApi {
  String? createdRequestText;

  @override
  Future<List<Map<String, dynamic>>> fetchDuaRequests(
    String circleUuid,
  ) async {
    final text = createdRequestText;
    return text == null
        ? []
        : [
            {'uuid': 'dua-1', 'request_text': text}
          ];
  }

  @override
  Future<void> createDuaRequest({
    required String circleUuid,
    required String requestText,
    bool isAnonymous = false,
    int? targetUserId,
  }) async {
    createdRequestText = requestText;
  }
}
