/// Structured image/gallery media metadata.
class EngagementMediaImage {
  final String url;
  final String? alt;
  final int? width;
  final int? height;
  final String? mime;
  final List<dynamic> variants;

  const EngagementMediaImage({
    required this.url,
    this.alt,
    this.width,
    this.height,
    this.mime,
    this.variants = const [],
  });

  factory EngagementMediaImage.fromJson(Map<String, dynamic> json) {
    return EngagementMediaImage(
      url: (json['url'] ?? '').toString(),
      alt: json['alt']?.toString(),
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      mime: json['mime']?.toString(),
      variants: (json['variants'] as List<dynamic>?) ?? const [],
    );
  }

  Map<String, dynamic> toJson() => {
        'url': url,
        if (alt != null) 'alt': alt,
        if (width != null) 'width': width,
        if (height != null) 'height': height,
        if (mime != null) 'mime': mime,
        'variants': variants,
      };
}

/// Structured video media metadata.
class EngagementVideo {
  final String source; // "youtube" | "vimeo" | "upload" | "external"
  final String url;
  final String? youtubeId;
  final String? embedUrl;
  final String? vimeoId;
  final String? mp4;
  final String? poster;
  final String? captions;
  final String? transcript;
  final int? durationSeconds;

  const EngagementVideo({
    required this.source,
    required this.url,
    this.youtubeId,
    this.embedUrl,
    this.vimeoId,
    this.mp4,
    this.poster,
    this.captions,
    this.transcript,
    this.durationSeconds,
  });

  factory EngagementVideo.fromJson(Map<String, dynamic> json) {
    return EngagementVideo(
      source: (json['source'] ?? 'upload').toString().toLowerCase(),
      url: (json['url'] ?? json['mp4'] ?? json['embed_url'] ?? '').toString(),
      youtubeId: json['youtube_id']?.toString(),
      embedUrl: json['embed_url']?.toString(),
      vimeoId: json['vimeo_id']?.toString(),
      mp4: json['mp4']?.toString(),
      poster: json['poster']?.toString(),
      captions: json['captions']?.toString(),
      transcript: json['transcript']?.toString(),
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toJson() => {
        'type': 'video',
        'source': source,
        'url': url,
        if (youtubeId != null) 'youtube_id': youtubeId,
        if (embedUrl != null) 'embed_url': embedUrl,
        if (vimeoId != null) 'vimeo_id': vimeoId,
        if (mp4 != null) 'mp4': mp4,
        if (poster != null) 'poster': poster,
        if (captions != null) 'captions': captions,
        if (transcript != null) 'transcript': transcript,
        if (durationSeconds != null) 'duration_seconds': durationSeconds,
      };
}

/// Video playback preferences from backend.
class EngagementVideoBehavior {
  final bool autoplay;
  final bool muted;
  final bool loop;
  final bool controls;
  final bool playOnWifiOnly;
  final bool posterRequired;

  const EngagementVideoBehavior({
    this.autoplay = false,
    this.muted = true,
    this.loop = false,
    this.controls = true,
    this.playOnWifiOnly = true,
    this.posterRequired = true,
  });

  factory EngagementVideoBehavior.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const EngagementVideoBehavior();
    return EngagementVideoBehavior(
      autoplay: json['autoplay'] == true,
      muted: json['muted'] != false,
      loop: json['loop'] == true,
      controls: json['controls'] != false,
      playOnWifiOnly: json['play_on_wifi_only'] != false,
      posterRequired: json['poster_required'] != false,
    );
  }

  Map<String, dynamic> toJson() => {
        'autoplay': autoplay,
        'muted': muted,
        'loop': loop,
        'controls': controls,
        'play_on_wifi_only': playOnWifiOnly,
        'poster_required': posterRequired,
      };
}

/// Model representing an engagement media object.
class EngagementMedia {
  final String? image;
  final String? imageAlt;
  final EngagementMediaImage? imageInfo;
  final String? video;
  final EngagementVideo? videoInfo;
  final List<dynamic> gallery;
  final List<EngagementMediaImage> galleryItems;
  final String? icon;

  const EngagementMedia({
    this.image,
    this.imageAlt,
    this.imageInfo,
    this.video,
    this.videoInfo,
    this.gallery = const [],
    this.galleryItems = const [],
    this.icon,
  });

  factory EngagementMedia.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const EngagementMedia();

    // Handle image: plain URL string or object {"url": "...", "alt": "...", ...}
    String? imageUrl;
    String? imageAlt;
    EngagementMediaImage? imageInfo;
    final rawImage = json['image'];
    if (rawImage is String && rawImage.trim().isNotEmpty) {
      imageUrl = rawImage.trim();
      imageInfo = EngagementMediaImage(url: imageUrl);
    } else if (rawImage is Map<String, dynamic>) {
      imageInfo = EngagementMediaImage.fromJson(rawImage);
      imageUrl = imageInfo.url.trim().isNotEmpty ? imageInfo.url.trim() : null;
      imageAlt = imageInfo.alt;
    }

    // Handle video: plain URL string or object {"url": "...", "source": "...", ...}
    String? videoUrl;
    EngagementVideo? videoInfo;
    final rawVideo = json['video'];
    if (rawVideo is String && rawVideo.trim().isNotEmpty) {
      videoUrl = rawVideo.trim();
      videoInfo = EngagementVideo(source: 'external', url: videoUrl);
    } else if (rawVideo is Map<String, dynamic>) {
      videoInfo = EngagementVideo.fromJson(rawVideo);
      videoUrl = videoInfo.url.trim().isNotEmpty ? videoInfo.url.trim() : null;
    }

    final rawGallery = (json['gallery'] as List<dynamic>?) ?? const [];
    final galleryItems = <EngagementMediaImage>[];
    for (final entry in rawGallery) {
      if (entry is String && entry.trim().isNotEmpty) {
        galleryItems.add(EngagementMediaImage(url: entry.trim()));
      } else if (entry is Map<String, dynamic>) {
        final img = EngagementMediaImage.fromJson(entry);
        if (img.url.trim().isNotEmpty) {
          galleryItems.add(img);
        }
      }
    }

    String? iconUrl;
    final rawIcon = json['icon'];
    if (rawIcon is String && rawIcon.trim().isNotEmpty) {
      iconUrl = rawIcon.trim();
    } else if (rawIcon is Map<String, dynamic>) {
      final url = rawIcon['url']?.toString().trim();
      if (url != null && url.isNotEmpty) iconUrl = url;
    }

    return EngagementMedia(
      image: imageUrl,
      imageAlt: imageAlt,
      imageInfo: imageInfo,
      video: videoUrl,
      videoInfo: videoInfo,
      gallery: rawGallery,
      galleryItems: galleryItems,
      icon: iconUrl,
    );
  }

  /// Primary display image URL (hero image, first gallery image, or video poster).
  String? get primaryImageUrl {
    if (image != null && image!.trim().isNotEmpty) return image!.trim();
    if (galleryItems.isNotEmpty) return galleryItems.first.url.trim();
    if (videoInfo?.poster != null && videoInfo!.poster!.trim().isNotEmpty) {
      return videoInfo!.poster!.trim();
    }
    return null;
  }

  Map<String, dynamic> toJson() => {
        'image': imageInfo?.toJson() ?? image,
        'video': videoInfo?.toJson() ?? video,
        'gallery': gallery,
        if (icon != null) 'icon': icon,
      };
}

/// Model representing engagement text content.
class EngagementText {
  final String title;
  final String subtitle;
  final String badge;
  final String cta;
  final String alt;

  const EngagementText({
    required this.title,
    required this.subtitle,
    this.badge = '',
    this.cta = '',
    this.alt = '',
  });

  factory EngagementText.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const EngagementText(title: '', subtitle: '');
    }
    return EngagementText(
      title: (json['title'] ?? '').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      badge: (json['badge'] ?? '').toString(),
      cta: (json['cta'] ?? '').toString(),
      alt: (json['alt'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'subtitle': subtitle,
        if (badge.isNotEmpty) 'badge': badge,
        if (cta.isNotEmpty) 'cta': cta,
        if (alt.isNotEmpty) 'alt': alt,
      };
}

/// Model representing the target action for an engagement item.
class EngagementAction {
  final String type; // "url" | "open_url" | "screen"
  final String? url;
  final String? screen;
  final String? buttonText;
  final Map<String, dynamic>? payload;

  const EngagementAction({
    required this.type,
    this.url,
    this.screen,
    this.buttonText,
    this.payload,
  });

  bool get isUrlAction {
    final normalized = type.trim().toLowerCase();
    return normalized == 'url' || normalized == 'open_url';
  }

  bool get isScreenAction {
    final normalized = type.trim().toLowerCase();
    return normalized == 'screen' || normalized == 'open_screen';
  }

  bool get hasTarget =>
      (url != null && url!.trim().isNotEmpty) ||
      (screen != null && screen!.trim().isNotEmpty);

  factory EngagementAction.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const EngagementAction(type: '');
    }
    final rawType = (json['type'] ?? '').toString().trim().toLowerCase();
    final rawUrl = json['url']?.toString();
    final rawScreen = (json['screen'] ?? json['target'])?.toString();
    final rawButtonText = (json['button_text'] ?? json['label'])?.toString();
    final rawPayload = json['payload'] is Map<String, dynamic>
        ? json['payload'] as Map<String, dynamic>
        : null;

    return EngagementAction(
      type: rawType,
      url: rawUrl,
      screen: rawScreen ??
          ((rawType == 'screen' || rawType == 'open_screen') ? rawUrl : null),
      buttonText: rawButtonText,
      payload: rawPayload,
    );
  }

  Map<String, dynamic> toJson() => {
        'type': type,
        'url': url,
        'screen': screen,
        if (buttonText != null) 'button_text': buttonText,
        if (payload != null) 'payload': payload,
      };
}

/// Schedule window for an engagement item.
class EngagementSchedule {
  final DateTime? startsAt;
  final DateTime? endsAt;

  const EngagementSchedule({this.startsAt, this.endsAt});

  factory EngagementSchedule.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const EngagementSchedule();
    return EngagementSchedule(
      startsAt: _parseDate(json['starts_at']),
      endsAt: _parseDate(json['ends_at']),
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is String && value.trim().isNotEmpty) {
      return DateTime.tryParse(value.trim());
    }
    return null;
  }

  bool isCurrentlyActive([DateTime? now]) {
    final current = (now ?? DateTime.now()).toUtc();
    if (startsAt != null && current.isBefore(startsAt!.toUtc())) {
      return false;
    }
    if (endsAt != null && current.isAfter(endsAt!.toUtc())) {
      return false;
    }
    return true;
  }

  Map<String, dynamic> toJson() => {
        'starts_at': startsAt?.toIso8601String(),
        'ends_at': endsAt?.toIso8601String(),
      };
}

/// Main model representing an Engagement item (Banner, Popup, Slider, etc.).
class EngagementItem {
  final String id;
  final String uuid;
  final String key;
  final String type; // "banner" | "popup" | "slider" | etc.
  final String placement;
  final String? placementName;
  final EngagementMedia media;
  final EngagementText text;
  final EngagementAction? action;
  final int displayOrder;
  final EngagementSchedule? schedule;
  final EngagementVideoBehavior? videoBehavior;

  const EngagementItem({
    required this.id,
    required this.uuid,
    required this.key,
    required this.type,
    required this.placement,
    this.placementName,
    required this.media,
    required this.text,
    this.action,
    this.displayOrder = 0,
    this.schedule,
    this.videoBehavior,
  });

  /// True for legacy seed placeholder records pointing to google.com.
  bool get isSeedDemoItem {
    final normalizedKey = key.trim().toLowerCase();
    final url = (action?.url ?? '').trim().toLowerCase();
    return (normalizedKey.startsWith('seed_') ||
            normalizedKey.startsWith('test_')) &&
        (url == 'https://google.com' ||
            url == 'http://google.com' ||
            url.isEmpty);
  }

  /// Resolves the best CTA label from text.cta, action.buttonText, or localized fallback.
  String resolvedCtaText({required bool isArabic}) {
    if (text.cta.trim().isNotEmpty) return text.cta.trim();
    if (action?.buttonText?.trim().isNotEmpty == true) {
      return action!.buttonText!.trim();
    }
    if (action?.isUrlAction == true) {
      return isArabic ? 'عرض الرابط' : 'Open Link';
    }
    return isArabic ? 'استكشف الآن' : 'Explore Now';
  }

  factory EngagementItem.fromJson(Map<String, dynamic> json) {
    return EngagementItem(
      id: (json['id'] ?? '').toString(),
      uuid: (json['uuid'] ?? '').toString(),
      key: (json['key'] ?? '').toString(),
      type: (json['type'] ?? 'banner').toString(),
      placement: (json['placement'] ?? '').toString(),
      placementName: json['placement_name']?.toString(),
      media: EngagementMedia.fromJson(json['media'] as Map<String, dynamic>?),
      text: EngagementText.fromJson(json['text'] as Map<String, dynamic>?),
      action: json['action'] is Map<String, dynamic>
          ? EngagementAction.fromJson(json['action'] as Map<String, dynamic>)
          : null,
      displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      schedule: json['schedule'] is Map<String, dynamic>
          ? EngagementSchedule.fromJson(
              json['schedule'] as Map<String, dynamic>)
          : null,
      videoBehavior: json['video_behavior'] is Map<String, dynamic>
          ? EngagementVideoBehavior.fromJson(
              json['video_behavior'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'uuid': uuid,
        'key': key,
        'type': type,
        'placement': placement,
        if (placementName != null) 'placement_name': placementName,
        'media': media.toJson(),
        'text': text.toJson(),
        if (action != null) 'action': action!.toJson(),
        'display_order': displayOrder,
        if (schedule != null) 'schedule': schedule!.toJson(),
        if (videoBehavior != null) 'video_behavior': videoBehavior!.toJson(),
      };
}

/// Response wrapper for both `byPlacement` (List data) and `all` (Map data) endpoints.
class EngagementResponse {
  final bool success;
  final int count;
  final List<EngagementItem> data;
  final Map<String, List<EngagementItem>> placements;

  const EngagementResponse({
    required this.success,
    required this.count,
    required this.data,
    this.placements = const {},
  });

  List<EngagementItem> itemsForPlacement(String placementKey) {
    return placements[placementKey] ??
        data.where((item) => item.placement == placementKey).toList();
  }

  factory EngagementResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final items = <EngagementItem>[];
    final grouped = <String, List<EngagementItem>>{};
    final hasStructuredData = rawData is List || rawData is Map;

    if (rawData is List<dynamic>) {
      for (final entry in rawData) {
        if (entry is Map<String, dynamic>) {
          final item = EngagementItem.fromJson(entry);
          items.add(item);
          grouped
              .putIfAbsent(item.placement, () => <EngagementItem>[])
              .add(item);
        }
      }
    } else if (rawData is Map<String, dynamic>) {
      rawData.forEach((placementKey, value) {
        if (value is Map<String, dynamic>) {
          final rawItems = value['items'] as List<dynamic>? ?? const [];
          final placementItems = <EngagementItem>[];
          for (final entry in rawItems) {
            if (entry is Map<String, dynamic>) {
              final normalizedEntry = Map<String, dynamic>.from(entry);
              normalizedEntry['placement'] ??= placementKey;
              final item = EngagementItem.fromJson(normalizedEntry);
              items.add(item);
              placementItems.add(item);
            }
          }
          placementItems
              .sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
          grouped[placementKey] = placementItems;
        }
      });
    }

    return EngagementResponse(
      success: json['success'] == true || hasStructuredData,
      count: (json['count'] as num?)?.toInt() ?? items.length,
      data: items,
      placements: grouped,
    );
  }
}
