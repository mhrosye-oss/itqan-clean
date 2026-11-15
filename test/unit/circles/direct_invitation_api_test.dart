import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/core/services/auth_service.dart';
import 'package:itqan/features/circles/data/circles_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  CirclesApi createStubApi({
    required int statusCode,
    required Object responseBody,
    required void Function(RequestOptions) onRequest,
  }) {
    final dio = Dio(
      BaseOptions(baseUrl: CirclesApi.defaultBaseUrl),
    );
    final api = CirclesApi(dioClient: dio);
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          onRequest(options);
          final response = Response(
            requestOptions: options,
            statusCode: statusCode,
            data: responseBody,
          );
          if (statusCode >= 200 && statusCode < 300) {
            handler.resolve(response);
          } else {
            handler.reject(
              DioException(
                requestOptions: options,
                response: response,
                type: DioExceptionType.badResponse,
              ),
            );
          }
        },
      ),
    );
    return api;
  }

  test('searches the circle endpoint with email and bearer token', () async {
    await AuthService.saveSession(
      name: 'Owner',
      email: 'owner@example.com',
      token: 'session-token',
    );
    RequestOptions? request;
    final api = createStubApi(
      statusCode: 200,
      responseBody: {
        'success': true,
        'data': [
          {
            'id': 15,
            'name': 'محمد أحمد',
            'email_masked': 'm***d@gmail.com',
            'is_member': false,
            'has_pending_invitation': false,
          },
        ],
      },
      onRequest: (options) => request = options,
    );

    final users = await api.searchCircleUsers(
      'circle-uuid',
      email: 'member@example.com',
    );

    expect(
      request!.uri.path,
      '/api/v1/circles/circle-uuid/search-user',
    );
    expect(request!.uri.queryParameters['email'], 'member@example.com');
    expect(request!.headers['Authorization'], 'Bearer session-token');
    expect(users.single['id'], 15);
    expect(users.single['name'], 'محمد أحمد');
  });

  test('returns an empty list when the backend found no users', () async {
    final api = createStubApi(
      statusCode: 200,
      responseBody: {'success': true, 'data': []},
      onRequest: (_) {},
    );

    expect(
      await api.searchCircleUsers('circle-uuid', email: 'missing@example.com'),
      isEmpty,
    );
  });

  test('sends the selected user ID to the direct invitation endpoint',
      () async {
    RequestOptions? request;
    final api = createStubApi(
      statusCode: 201,
      responseBody: {'success': true},
      onRequest: (options) => request = options,
    );

    await api.sendDirectInvitation(
      circleUuid: 'circle-uuid',
      userId: 15,
      message: 'أهلاً بك',
    );

    expect(
      request!.uri.path,
      '/api/v1/circles/circle-uuid/direct-invitations',
    );
    expect(request!.data, {
      'user_id': 15,
      'message': 'أهلاً بك',
    });
  });

  test('maps forbidden responses to an owner/admin message', () async {
    final api = createStubApi(
      statusCode: 403,
      responseBody: {'message': 'Forbidden'},
      onRequest: (_) {},
    );

    await expectLater(
      api.searchCircleUsers('circle-uuid', email: 'member@example.com'),
      throwsA(
        isA<CirclesApiException>()
            .having((error) => error.statusCode, 'statusCode', 403)
            .having((error) => error.message, 'message',
                contains('مالكًا أو مشرفًا')),
      ),
    );
  });

  test('creates a task with the member ID array', () async {
    RequestOptions? request;
    final api = createStubApi(
      statusCode: 201,
      responseBody: {
        'success': true,
        'data': {'uuid': 'task-1', 'title': 'تسبيح'},
      },
      onRequest: (options) => request = options,
    );

    await api.createTask(
      circleUuid: 'circle-uuid',
      title: 'تسبيح جماعي',
      taskType: 'tasbih',
      assignedTo: [10, 11, 12],
      targetValue: 100,
      targetUnit: 'times',
    );

    expect(request!.uri.path, '/api/v1/circles/circle-uuid/tasks');
    expect(request!.data['task_type'], 'tasbih');
    expect(request!.data['assigned_to'], [10, 11, 12]);
    expect(request!.data['target_value'], 100);
    expect(request!.data['target_unit'], 'times');
    expect(request!.data.containsKey('assigned_to_user_id'), isFalse);
  });

  test('rejects task types outside the server contract', () async {
    final api = createStubApi(
      statusCode: 201,
      responseBody: {
        'success': true,
        'data': {'uuid': 'task-1'}
      },
      onRequest: (_) => fail('Invalid task types must not be sent'),
    );

    await expectLater(
      api.createTask(
        circleUuid: 'circle-uuid',
        title: 'مهمة',
        taskType: 'general',
      ),
      throwsArgumentError,
    );
  });

  test('shows Laravel validation messages instead of a generic 422 message',
      () async {
    final api = createStubApi(
      statusCode: 422,
      responseBody: {
        'message': 'The selected task type is invalid.',
        'errors': {
          'circle': ['أنت لست عضواً في هذه الدائرة'],
        },
      },
      onRequest: (_) {},
    );

    await expectLater(
      api.createTask(circleUuid: 'circle-uuid', title: 'مهمة'),
      throwsA(
        isA<CirclesApiException>().having(
          (error) => error.message,
          'message',
          contains('أنت لست عضواً في هذه الدائرة'),
        ),
      ),
    );
  });

  test('sends a date-only deadline when creating a khatmah', () async {
    RequestOptions? request;
    final api = createStubApi(
      statusCode: 201,
      responseBody: {
        'success': true,
        'data': {'uuid': 'khatmah-1'}
      },
      onRequest: (options) => request = options,
    );

    await api.createCircleKhatmah(
      circleUuid: 'circle-uuid',
      title: 'ختمة الدائرة',
      deadlineAt: DateTime(2026, 12, 31),
    );

    expect(request!.uri.path, '/api/v1/circles/circle-uuid/khatmahs');
    expect(request!.data['deadline_at'], '2026-12-31');
  });

  test('completes a khatmah assignment using the backend route', () async {
    RequestOptions? request;
    final api = createStubApi(
      statusCode: 200,
      responseBody: {'success': true},
      onRequest: (options) => request = options,
    );

    await api.completeKhatmahAssignment('assignment-uuid');

    expect(
      request!.uri.path,
      '/api/v1/khatmah-assignments/assignment-uuid/complete',
    );
    expect(request!.method, 'POST');
  });

  test('increments a task using the supported me task endpoint', () async {
    RequestOptions? request;
    final api = createStubApi(
      statusCode: 200,
      responseBody: {
        'success': true,
        'data': {'progress_value': 3, 'completed': false},
      },
      onRequest: (options) => request = options,
    );

    final response = await api.incrementTask('task-uuid', amount: 1);

    expect(request!.uri.path, '/api/v1/me/tasks/task-uuid/increment');
    expect(request!.method, 'POST');
    expect(request!.data, {'amount': 1});
    expect(response['progress_value'], 3);
    expect(response['completed'], isFalse);
  });

  test('completes a task with optional notes and evidence URL', () async {
    RequestOptions? request;
    final api = createStubApi(
      statusCode: 200,
      responseBody: {'success': true},
      onRequest: (options) => request = options,
    );

    expect(
      await api.completeTask(
        'task-uuid',
        notes: 'تمت القراءة',
        evidenceUrl: 'https://example.com/evidence',
      ),
      isTrue,
    );
    expect(request!.uri.path, '/api/v1/me/tasks/task-uuid/complete');
    expect(request!.method, 'POST');
    expect(request!.data, {
      'notes': 'تمت القراءة',
      'evidence_url': 'https://example.com/evidence',
    });
  });
}
