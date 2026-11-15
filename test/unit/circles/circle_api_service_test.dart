import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:itqan/core/services/auth_service.dart';
import 'package:itqan/features/circles/data/circle_api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('fetches whisper templates from the public endpoint', () async {
    await AuthService.saveSession(
      name: 'Member',
      email: 'member@example.com',
      token: 'session-token',
      userId: 10,
    );
    http.Request? request;
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((incoming) async {
        request = incoming;
        return http.Response(
          jsonEncode({
            'success': true,
            'data': [
              {
                'id': 1,
                'key': 'well_done',
                'text_ar': 'أحسنت، بارك الله فيك',
                'category': 'encouragement',
                'icon': 'star',
              },
            ],
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final templates = await service.fetchWhisperTemplates();

    expect(request!.url.path, '/api/v1/whisper-templates');
    expect(request!.headers['accept'], 'application/json');
    expect(request!.headers['authorization'], 'Bearer session-token');
    expect(templates.single['key'], 'well_done');
    expect(templates.single['text_ar'], 'أحسنت، بارك الله فيك');
  });

  test('uses the alternate whisper endpoint when the primary is empty',
      () async {
    final requestedPaths = <String>[];
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((incoming) async {
        requestedPaths.add(incoming.url.path);
        final data = incoming.url.path.endsWith('/whisper-templates')
            ? <dynamic>[]
            : <dynamic>[
                {
                  'id': 2,
                  'key': 'dua',
                  'content': 'جزاك الله خيراً',
                },
              ];
        return http.Response(
          jsonEncode({'data': data}),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final templates = await service.fetchWhisperTemplates();

    expect(requestedPaths, [
      '/api/v1/whisper-templates',
      '/api/v1/whispers/templates',
    ]);
    expect(templates.single['key'], 'dua');
    expect(templates.single['text_ar'], 'جزاك الله خيراً');
  });

  test('sends whisper fields using the selected template key', () async {
    await AuthService.saveSession(
      name: 'Member',
      email: 'member@example.com',
      token: 'session-token',
      userId: 10,
    );
    http.Request? request;
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((incoming) async {
        request = incoming;
        return http.Response(
          jsonEncode({'success': true}),
          201,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    await service.sendWhisper(
      'circle-uuid',
      recipientUserId: 10,
      templateKey: 'whisper_1',
      isAnonymous: false,
      messageText: 'بارك الله فيك',
    );

    expect(request!.url.path, '/api/v1/circles/circle-uuid/whispers');
    expect(request!.headers['authorization'], 'Bearer session-token');
    expect(jsonDecode(request!.body), {
      'recipient_user_id': 10,
      'recipient_ids': [10],
      'template_key': 'whisper_1',
      'is_anonymous': false,
      'message_text': 'بارك الله فيك',
      'custom_text': 'بارك الله فيك',
    });
  });

  test('sends a null recipient list for all-members whispers', () async {
    http.Request? request;
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((incoming) async {
        request = incoming;
        return http.Response(
          jsonEncode({'success': true}),
          201,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    await service.sendWhisper(
      'circle-uuid',
      templateKey: 'whisper_1',
      isAnonymous: true,
    );

    final payload = jsonDecode(request!.body) as Map<String, dynamic>;
    expect(payload['recipient_user_id'], isNull);
    expect(payload['recipient_ids'], isNull);
    expect(payload['is_anonymous'], isTrue);
  });

  test('reads member names from direct or nested user API data', () async {
    await AuthService.saveSession(
      name: 'Member',
      email: 'member@example.com',
      token: 'session-token',
      userId: 10,
    );
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((_) async {
        return http.Response(
          jsonEncode({
            'success': true,
            'data': [
              {'id': 12, 'name': 'محمد أحمد'},
              {
                'user_id': 13,
                'user': {'name': 'فاطمة علي'},
              },
            ],
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final members = await service.fetchMembers('circle-uuid');

    expect(members.map((member) => member.displayName),
        ['محمد أحمد', 'فاطمة علي']);
    expect(members.map((member) => member.userId), [12, 13]);
  });

  test('fetches and parses the circle activity feed response', () async {
    http.Request? request;
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((incoming) async {
        request = incoming;
        return http.Response(
          jsonEncode({
            'data': [
              {
                'uuid': 'activity-1',
                'type': 'question',
                'tab_type': 'question',
                'title': 'سؤال اليوم',
                'message': 'نُشر سؤال جديد',
                'user_name': 'أحمد',
                'created_at': '2026-11-15T08:00:00Z',
              }
            ],
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final activities = await service.fetchActivities('circle-uuid');

    expect(request!.url.path, '/api/v1/circles/circle-uuid/activities');
    expect(activities.single.tabType, 'question');
    expect(activities.single.message, 'نُشر سؤال جديد');
    expect(activities.single.userName, 'أحمد');
  });

  test('fetches leader dashboard data from its circle endpoint', () async {
    http.Request? request;
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((incoming) async {
        request = incoming;
        return http.Response(
          jsonEncode({
            'data': {
              'is_leader': true,
              'stats': {'members': 8},
              'needs_attention': [],
              'recent_activities': [],
              'quick_actions': [],
            },
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final dashboard = await service.fetchLeaderDashboard('circle-uuid');

    expect(
      request!.url.path,
      '/api/v1/circles/circle-uuid/leader-dashboard',
    );
    expect(dashboard['is_leader'], isTrue);
    expect(dashboard['stats']['members'], 8);
  });

  test('uses the lesson endpoints and payload shapes', () async {
    final requests = <http.Request>[];
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((request) async {
        requests.add(request);
        final body = request.method == 'POST'
            ? {
                'data': {
                  'uuid': 'lesson-1',
                  'title': 'درس',
                  'youtube_video_id': 'video-id',
                }
              }
            : request.url.path.endsWith('/lessons')
                ? {
                    'data': [
                      {'uuid': 'lesson-1', 'title': 'درس'}
                    ]
                  }
                : {
                    'data': {
                      'uuid': 'lesson-1',
                      'title': 'درس',
                      'youtube_video_id': 'video-id',
                    }
                  };
        return http.Response(
          jsonEncode(body),
          request.method == 'POST' ? 201 : 200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final lessons = await service.fetchLessons('circle-uuid');
    final created = await service.createLesson(
      'circle-uuid',
      title: ' درس ',
      youtubeUrl: ' https://youtu.be/video-id ',
    );
    final details = await service.fetchLesson('lesson-1');
    await service.deleteLesson('lesson-1');

    expect(lessons.single['uuid'], 'lesson-1');
    expect(created['youtube_video_id'], 'video-id');
    expect(details['youtube_video_id'], 'video-id');
    expect(
      requests.map((request) => '${request.method} ${request.url.path}'),
      [
        'GET /api/v1/circles/circle-uuid/lessons',
        'POST /api/v1/circles/circle-uuid/lessons',
        'GET /api/v1/lessons/lesson-1',
        'DELETE /api/v1/lessons/lesson-1',
      ],
    );
    expect(
      jsonDecode(requests[1].body),
      {
        'title': 'درس',
        'youtube_url': 'https://youtu.be/video-id',
      },
    );
  });

  test('uses the member management endpoints and user IDs', () async {
    final requests = <http.Request>[];
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((request) async {
        requests.add(request);
        return http.Response(
          jsonEncode({'success': true}),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    await service.leaveCircle('circle-uuid');
    await service.removeCircleMember('circle-uuid', 42);
    await service.updateCircleMemberRole(
      'circle-uuid',
      userId: 42,
      role: 'admin',
    );
    await service.transferCircleOwnership(
      'circle-uuid',
      newOwnerId: 42,
    );

    expect(
      requests.map((request) => '${request.method} ${request.url.path}'),
      [
        'POST /api/v1/circles/circle-uuid/leave',
        'DELETE /api/v1/circles/circle-uuid/members/42',
        'PATCH /api/v1/circles/circle-uuid/members/42/role',
        'POST /api/v1/circles/circle-uuid/transfer-ownership',
      ],
    );
    expect(jsonDecode(requests[2].body), {'role': 'admin'});
    expect(jsonDecode(requests[3].body), {'new_owner_id': 42});
  });

  test('surfaces Laravel validation errors from a 422 whisper response',
      () async {
    await AuthService.saveSession(
      name: 'Member',
      email: 'member@example.com',
      token: 'session-token',
    );
    final service = CircleApiService(
      baseUrl: 'https://api.example.com',
      client: MockClient((_) async {
        return http.Response(
          jsonEncode({
            'message': 'The given data was invalid.',
            'errors': {
              'circle': ['أنت لست عضواً في هذه الدائرة'],
            },
          }),
          422,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    await expectLater(
      service.sendWhisper(
        'circle-uuid',
        templateKey: 'whisper_1',
        isAnonymous: true,
      ),
      throwsA(
        isA<CircleApiException>()
            .having((error) => error.status, 'status', 422)
            .having(
              (error) => error.message,
              'message',
              contains('أنت لست عضواً في هذه الدائرة'),
            ),
      ),
    );
  });
}
