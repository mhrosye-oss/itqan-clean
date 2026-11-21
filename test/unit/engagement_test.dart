import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/features/engagement/data/models/engagement_item.dart';

void main() {
  group('Engagement Models Tests', () {
    test('parses exact user response JSON correctly', () {
      final sampleJson = {
        "success": true,
        "count": 1,
        "data": [
          {
            "id": "itm_1",
            "uuid": "010c3e5a-c28c-40c8-bddb-211291105ea8",
            "key": "test_banner_1795272573",
            "type": "banner",
            "placement": "home_top_desktop",
            "media": {
              "image": "https://example.com/image.jpg",
              "video": null,
              "gallery": []
            },
            "text": {
              "title": "عرض خاص للتطبيق!",
              "subtitle": "خصم 50% على الاشتراكات"
            },
            "action": {
              "type": "url",
              "url": "https://google.com"
            },
            "display_order": 1
          }
        ]
      };

      final response = EngagementResponse.fromJson(sampleJson);
      expect(response.success, isTrue);
      expect(response.count, equals(1));
      expect(response.data.length, equals(1));

      final item = response.data.first;
      expect(item.id, equals('itm_1'));
      expect(item.uuid, equals('010c3e5a-c28c-40c8-bddb-211291105ea8'));
      expect(item.key, equals('test_banner_1795272573'));
      expect(item.type, equals('banner'));
      expect(item.placement, equals('home_top_desktop'));
      expect(item.media.image, equals('https://example.com/image.jpg'));
      expect(item.text.title, equals('عرض خاص للتطبيق!'));
      expect(item.text.subtitle, equals('خصم 50% على الاشتراكات'));
      expect(item.action?.type, equals('url'));
      expect(item.action?.url, equals('https://google.com'));
      expect(item.displayOrder, equals(1));
    });

    test('handles null media, screen action and defaults gracefully', () {
      final sampleJson = {
        "id": "itm_2",
        "uuid": "uuid-999",
        "key": "welcome_popup_1",
        "type": "popup",
        "placement": "welcome_popup",
        "media": null,
        "text": {
          "title": "أهلاً بك",
          "subtitle": "استمتع بمميزات التطبيق"
        },
        "action": {
          "type": "screen",
          "url": "prayer"
        },
        "display_order": 5
      };

      final item = EngagementItem.fromJson(sampleJson);
      expect(item.id, equals('itm_2'));
      expect(item.media.image, isNull);
      expect(item.media.gallery, isEmpty);
      expect(item.action?.type, equals('screen'));
      expect(item.action?.screen, equals('prayer'));
    });

    test('handles empty data with count 0', () {
      final emptyJson = {
        "success": true,
        "count": 0,
        "data": []
      };

      final response = EngagementResponse.fromJson(emptyJson);
      expect(response.success, isTrue);
      expect(response.count, equals(0));
      expect(response.data, isEmpty);
    });
  });
}
