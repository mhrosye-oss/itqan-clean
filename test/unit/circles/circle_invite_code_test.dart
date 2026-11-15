import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/features/circles/domain/circle_invite_code.dart';

void main() {
  group('parseCircleInviteCode', () {
    test('keeps a raw invitation code and trims surrounding whitespace', () {
      expect(parseCircleInviteCode('  FAM-7890  '), 'FAM-7890');
    });

    test('extracts the code from the existing Itqan QR link format', () {
      expect(
        parseCircleInviteCode('itqan://circle/invite?code=FAM-7890'),
        'FAM-7890',
      );
    });

    test('decodes an escaped code from a QR link', () {
      expect(
        parseCircleInviteCode('itqan://circle/invite?code=FAM%2D7890'),
        'FAM-7890',
      );
    });

    test('accepts a code at the backend maximum length', () {
      expect(parseCircleInviteCode('A' * 32), 'A' * 32);
    });

    test('rejects codes longer than the backend maximum', () {
      expect(parseCircleInviteCode('A' * 33), isNull);
      expect(
        parseCircleInviteCode(
          'itqan://circle/invite?code=${'A' * 33}',
        ),
        isNull,
      );
    });

    test('rejects unsupported links and links without a code', () {
      expect(parseCircleInviteCode('https://example.test/invite?code=ABC'),
          isNull);
      expect(parseCircleInviteCode('itqan://circle/invite'), isNull);
      expect(parseCircleInviteCode(''), isNull);
    });
  });
}
