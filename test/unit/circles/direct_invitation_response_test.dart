import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/features/circles/data/circles_api.dart';

void main() {
  group('parseCircleUserSearchResponse', () {
    test('parses the backend data list response', () {
      expect(
        parseCircleUserSearchResponse({
          'success': true,
          'data': [
            {
              'id': 42,
              'name': 'Reader',
              'email_masked': 'r****r@example.com',
              'is_member': false,
              'has_pending_invitation': false,
            },
            {'id': 43, 'name': 'Another reader'},
          ],
        }),
        [
          {
            'id': 42,
            'name': 'Reader',
            'email_masked': 'r****r@example.com',
            'is_member': false,
            'has_pending_invitation': false,
          },
          {'id': 43, 'name': 'Another reader'},
        ],
      );
    });

    test('accepts a numeric-string ID and normalizes it to an integer', () {
      expect(
        parseCircleUserSearchResponse({
          'success': true,
          'data': [
            {'id': '8', 'name': 'User'},
          ],
        }),
        [
          {'id': 8, 'name': 'User'},
        ],
      );
    });

    test('uses the masked email when the server does not include a name', () {
      expect(
        parseCircleUserSearchResponse({
          'success': true,
          'data': [
            {'id': 8, 'email_masked': 'u***r@example.com'},
          ],
        }),
        [
          {
            'id': 8,
            'email_masked': 'u***r@example.com',
            'name': 'u***r@example.com'
          },
        ],
      );
    });

    test('returns an empty list when no user matches', () {
      expect(parseCircleUserSearchResponse({'success': true, 'data': []}),
          isEmpty);
    });

    test('rejects malformed responses with a format error', () {
      expect(
        () => parseCircleUserSearchResponse({'data': null}),
        throwsFormatException,
      );
      expect(
        () => parseCircleUserSearchResponse({
          'data': [
            {'name': 'User'},
          ],
        }),
        throwsFormatException,
      );
    });
  });
}
