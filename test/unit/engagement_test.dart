import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/features/engagement/data/models/engagement_item.dart';
import 'package:itqan/features/engagement/data/services/engagement_service.dart';
import 'package:itqan/features/engagement/presentation/widgets/banner_slider_widget.dart';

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
            "action": {"type": "url", "url": "https://google.com"},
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
      expect(item.action?.isUrlAction, isTrue);
      expect(item.action?.url, equals('https://google.com'));
      expect(item.displayOrder, equals(1));
    });

    test(
        'parses production byPlacement response with object media, badge, cta, open_url',
        () {
      final prodJson = {
        "success": true,
        "placement": {"key": "home_top_mobile", "type": "banner"},
        "count": 1,
        "data": [
          {
            "id": "itm_23",
            "uuid": "07fd9a89-86b5-4f02-a3b5-8d121e563999",
            "key": "itqan_home_mobile_banner",
            "type": "banner",
            "placement": "home_top_mobile",
            "placement_name": "بنر رئيسي (جوال)",
            "media": {
              "image": {
                "url":
                    "https://blueviolet-viper-439935.hostingersite.com/storage/media/images/itqan-mobile.png",
                "alt": "بنر إتقان للهاتف",
                "width": 640,
                "height": 320,
                "mime": "image/png",
                "variants": []
              },
              "video": null,
              "gallery": [],
              "icon": null
            },
            "text": {
              "title": "عرض إتقان",
              "subtitle": "اكتشف خدماتنا وعروضنا",
              "badge": "عرض مميز",
              "cta": "اكتشف المزيد",
              "alt": "عرض إتقان"
            },
            "action": {
              "type": "open_url",
              "url": "https://blueviolet-viper-439935.hostingersite.com"
            },
            "display_order": 0,
            "schedule": {"starts_at": null, "ends_at": null}
          }
        ]
      };

      final response = EngagementResponse.fromJson(prodJson);
      expect(response.success, isTrue);
      expect(response.data.length, equals(1));
      final item = response.data.first;
      expect(item.media.image, contains('itqan-mobile.png'));
      expect(item.media.imageInfo?.width, equals(640));
      expect(item.text.badge, equals('عرض مميز'));
      expect(item.text.cta, equals('اكتشف المزيد'));
      expect(item.action?.isUrlAction, isTrue);
      expect(item.resolvedCtaText(isArabic: true), equals('اكتشف المزيد'));
      expect(item.isSeedDemoItem, isFalse);
    });

    test('parses /all nested Map response format correctly', () {
      final allJson = {
        "success": true,
        "count": 2,
        "data": {
          "home_top_mobile": {
            "placement": {"key": "home_top_mobile"},
            "count": 1,
            "items": [
              {
                "id": "itm_23",
                "uuid": "u1",
                "key": "itqan_home_mobile_banner",
                "type": "banner",
                "media": {
                  "image": {"url": "https://example.com/m.png"}
                },
                "text": {"title": "Mobile", "subtitle": "Sub"},
                "action": {"type": "open_url", "url": "https://example.com"},
                "display_order": 0
              }
            ]
          },
          "popup": {
            "placement": {"key": "popup"},
            "count": 1,
            "items": [
              {
                "id": "itm_20",
                "uuid": "u2",
                "key": "promo_popup",
                "type": "popup",
                "media": {
                  "video": {
                    "type": "video",
                    "source": "youtube",
                    "url": "https://youtu.be/dQw4w9WgXcQ",
                    "youtube_id": "dQw4w9WgXcQ"
                  }
                },
                "text": {"title": "Popup", "subtitle": "Video"},
                "video_behavior": {"autoplay": true, "muted": true},
                "display_order": 0
              }
            ]
          }
        }
      };

      final response = EngagementResponse.fromJson(allJson);
      expect(response.success, isTrue);
      expect(response.itemsForPlacement('home_top_mobile').length, equals(1));
      expect(response.itemsForPlacement('popup').length, equals(1));
      final popup = response.itemsForPlacement('popup').first;
      expect(popup.media.videoInfo?.youtubeId, equals('dQw4w9WgXcQ'));
      expect(popup.videoBehavior?.autoplay, isTrue);
    });

    test(
        'filters expired schedule and seed demo items and sorts by displayOrder',
        () {
      final now = DateTime.now().toUtc();
      final items = [
        EngagementItem(
          id: 'itm_seed',
          uuid: 'u-seed',
          key: 'seed_popup_123',
          type: 'popup',
          placement: 'popup',
          media: const EngagementMedia(),
          text: const EngagementText(title: 'Seed', subtitle: 'Demo'),
          action:
              const EngagementAction(type: 'url', url: 'https://google.com'),
          displayOrder: 0,
        ),
        EngagementItem(
          id: 'itm_expired',
          uuid: 'u-exp',
          key: 'expired_item',
          type: 'banner',
          placement: 'home_top_desktop',
          media: const EngagementMedia(),
          text: const EngagementText(title: 'Old', subtitle: ''),
          schedule: EngagementSchedule(
            startsAt: now.subtract(const Duration(days: 5)),
            endsAt: now.subtract(const Duration(days: 1)),
          ),
          displayOrder: 0,
        ),
        EngagementItem(
          id: 'itm_2',
          uuid: 'u-2',
          key: 'second_item',
          type: 'banner',
          placement: 'home_top_mobile',
          media: const EngagementMedia(),
          text: const EngagementText(title: 'Second', subtitle: ''),
          displayOrder: 2,
        ),
        EngagementItem(
          id: 'itm_1',
          uuid: 'u-1',
          key: 'first_item',
          type: 'banner',
          placement: 'home_top_mobile',
          media: const EngagementMedia(),
          text: const EngagementText(title: 'First', subtitle: ''),
          displayOrder: 1,
        ),
      ];

      final filtered = EngagementService.instance.filterAndSortItems(items);
      expect(filtered.map((e) => e.id).toList(), equals(['itm_1', 'itm_2']));
    });

    test('handles null media, screen action and defaults gracefully', () {
      final sampleJson = {
        "id": "itm_2",
        "uuid": "uuid-999",
        "key": "welcome_popup_1",
        "type": "popup",
        "placement": "welcome_popup",
        "media": null,
        "text": {"title": "أهلاً بك", "subtitle": "استمتع بمميزات التطبيق"},
        "action": {"type": "screen", "url": "prayer"},
        "display_order": 5
      };

      final item = EngagementItem.fromJson(sampleJson);
      expect(item.id, equals('itm_2'));
      expect(item.media.image, isNull);
      expect(item.media.gallery, isEmpty);
      expect(item.action?.type, equals('screen'));
      expect(item.action?.isScreenAction, isTrue);
      expect(item.action?.screen, equals('prayer'));
    });

    test('accepts byPlacement response without success field', () {
      final response = EngagementResponse.fromJson({
        "placement": {"key": "home_top_mobile"},
        "count": 1,
        "data": [
          {
            "id": "itm_23",
            "uuid": "u23",
            "key": "itqan_home_mobile_banner",
            "type": "banner",
            "placement": "home_top_mobile",
            "media": {
              "image": {"url": "https://example.com/banner.png"}
            },
            "text": {"title": "عرض إتقان"},
            "action": {"type": "open_url", "url": "https://example.com"},
            "display_order": 0
          }
        ]
      });

      expect(response.success, isTrue);
      expect(response.data, hasLength(1));
      expect(response.data.first.media.primaryImageUrl,
          equals('https://example.com/banner.png'));
    });

    test('handles empty data with count 0', () {
      final emptyJson = {"success": true, "count": 0, "data": []};

      final response = EngagementResponse.fromJson(emptyJson);
      expect(response.success, isTrue);
      expect(response.count, equals(0));
      expect(response.data, isEmpty);
    });

    testWidgets(
        'BannerSliderWidget mounts cleanly without build-time setState errors',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('ar'),
          home: Scaffold(
            body: BannerSliderWidget(responsiveHomeTop: true),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  });
}
