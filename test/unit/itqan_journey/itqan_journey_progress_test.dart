import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/features/itqan_journey/world/presentation/itqan_journey_progress.dart';

void main() {
  group('itqanJourneyProgressRatio', () {
    test('uses the backend completion percentage', () {
      expect(
        itqanJourneyProgressRatio(
          {'completion_percentage': 62.5},
          {
            'counts': {'completed': 1, 'total': 2}
          },
        ),
        0.625,
      );
    });

    test('accepts a nested journey and clamps invalid percentages', () {
      expect(
        itqanJourneyProgressRatio(
          {
            'journey': {'completion_percentage': 140},
          },
          null,
        ),
        1,
      );
      expect(
        itqanJourneyProgressRatio(
          {'completion_percentage': -10},
          null,
        ),
        0,
      );
    });

    test('falls back to completed stage counts', () {
      expect(
        itqanJourneyProgressRatio(
          {'completed_stages': 3, 'total_stages': 8},
          null,
        ),
        0.375,
      );
    });

    test('falls back to task counts when journey data has no totals', () {
      expect(
        itqanJourneyProgressRatio(
          {'current_world': 'الواحة'},
          {
            'counts': {'completed': '2', 'total': 5},
          },
        ),
        0.4,
      );
    });

    test('returns null when the backend has no usable progress', () {
      expect(itqanJourneyProgressRatio(null, null), isNull);
      expect(
        itqanJourneyProgressRatio(
          {'completed_stages': 2, 'total_stages': 0},
          {
            'counts': {'completed': 1, 'total': 0}
          },
        ),
        isNull,
      );
    });
  });
}
