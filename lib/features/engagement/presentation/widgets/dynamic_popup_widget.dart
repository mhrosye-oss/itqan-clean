import 'dart:developer' as developer;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../../core/theme/colors.dart';
import '../../data/models/engagement_item.dart';
import '../../data/services/engagement_service.dart';

/// Dynamic Modal Popup Dialog for Engagement (`popup`, `welcome_popup`, `fullscreen_interstitial`).
/// Automatically shown once per item UUID based on SharedPreferences state.
class DynamicPopupWidget extends StatefulWidget {
  final EngagementItem item;
  final BuildContext parentContext;
  final void Function(String route)? onNavigateRoute;
  final bool fullscreen;

  const DynamicPopupWidget({
    super.key,
    required this.item,
    required this.parentContext,
    this.onNavigateRoute,
    this.fullscreen = false,
  });

  /// Checks `welcome_popup`, `popup`, `fullscreen_interstitial`, and `bottom_sheet`
  /// in priority order and displays at most one unseen modal per home screen entry.
  static Future<void> showAvailablePopups(
    BuildContext context, {
    void Function(String route)? onNavigateRoute,
  }) async {
    const placements = <String>[
      'welcome_popup',
      'popup',
      'fullscreen_interstitial',
      'bottom_sheet',
    ];

    for (final placementKey in placements) {
      if (!context.mounted) return;
      final shown = await showIfAvailable(
        context,
        placementKey: placementKey,
        onNavigateRoute: onNavigateRoute,
        fullscreen: placementKey == 'fullscreen_interstitial',
        asBottomSheet: placementKey == 'bottom_sheet',
      );
      if (shown) return;
    }
  }

  /// Checks if a popup should be displayed for [placementKey] and opens it.
  /// Returns true if a dialog/sheet was actually presented.
  static Future<bool> showIfAvailable(
    BuildContext context, {
    String placementKey = 'welcome_popup',
    void Function(String route)? onNavigateRoute,
    bool fullscreen = false,
    bool asBottomSheet = false,
  }) async {
    try {
      final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar';
      final items = await EngagementService.instance.fetchEngagementItems(
        placementKey,
        localeOverride: locale,
      );
      if (items.isEmpty) return false;

      final prefs = await SharedPreferences.getInstance();
      EngagementItem? targetItem;
      for (final candidate in items) {
        final storageKey = 'shown_engagement_popup_${candidate.uuid}';
        final alreadyShown = prefs.getBool(storageKey) ?? false;
        if (!alreadyShown) {
          targetItem = candidate;
          break;
        }
      }

      if (targetItem == null || !context.mounted) return false;

      await prefs.setBool('shown_engagement_popup_${targetItem.uuid}', true);

      // Track view for authenticated users after confirming actual display.
      EngagementService.instance.trackView(targetItem.uuid);

      if (!context.mounted) return false;

      if (asBottomSheet) {
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
            child: DynamicPopupWidget(
              item: targetItem!,
              parentContext: context,
              onNavigateRoute: onNavigateRoute,
            ),
          ),
        );
      } else {
        await showDialog<void>(
          context: context,
          barrierDismissible: true,
          barrierColor: Colors.black.withValues(alpha: 0.65),
          builder: (_) => DynamicPopupWidget(
            item: targetItem!,
            parentContext: context,
            onNavigateRoute: onNavigateRoute,
            fullscreen: fullscreen,
          ),
        );
      }
      return true;
    } catch (error, stackTrace) {
      developer.log(
        'Could not show engagement popup for $placementKey',
        name: 'DynamicPopupWidget',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  @override
  State<DynamicPopupWidget> createState() => _DynamicPopupWidgetState();
}

class _DynamicPopupWidgetState extends State<DynamicPopupWidget> {
  YoutubePlayerController? _youtubeController;

  @override
  void initState() {
    super.initState();
    final video = widget.item.media.videoInfo;
    final behavior = widget.item.videoBehavior;
    if (video != null &&
        video.source == 'youtube' &&
        video.youtubeId != null &&
        video.youtubeId!.isNotEmpty) {
      _youtubeController = YoutubePlayerController.fromVideoId(
        videoId: video.youtubeId!,
        autoPlay: behavior?.autoplay ?? false,
        params: YoutubePlayerParams(
          mute: behavior?.muted ?? true,
          loop: behavior?.loop ?? false,
          showControls: behavior?.controls ?? true,
          showFullscreenButton: true,
        ),
      );
    }
  }

  @override
  void dispose() {
    _youtubeController?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final imageUrl = item.media.primaryImageUrl;
    final hasImage = imageUrl != null && imageUrl.isNotEmpty;
    final hasVideo = item.media.videoInfo != null &&
        item.media.videoInfo!.url.trim().isNotEmpty;
    final hasAction = item.action?.hasTarget ?? false;
    final isArabic =
        (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';
    final screenSize = MediaQuery.sizeOf(context);
    final dialogWidth = widget.fullscreen
        ? screenSize.width * 0.94
        : (screenSize.width > 500 ? 420.0 : screenSize.width * 0.88);

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: dialogWidth,
          constraints: BoxConstraints(
            maxHeight: screenSize.height * (widget.fullscreen ? 0.88 : 0.8),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: ItqanColors.surface,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_youtubeController != null)
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: YoutubePlayer(controller: _youtubeController!),
                        )
                      else if (hasVideo)
                        _buildExternalVideoHeader(
                          item.media.videoInfo!,
                          posterUrl: imageUrl,
                          isArabic: isArabic,
                        )
                      else if (hasImage)
                        SizedBox(
                          height: widget.fullscreen ? 240 : 190,
                          width: double.infinity,
                          child: CachedNetworkImage(
                            imageUrl: imageUrl,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: ItqanColors.emeraldDark,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      ItqanColors.goldBright),
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) =>
                                _buildDefaultHeader(item.media.icon),
                          ),
                        )
                      else
                        _buildDefaultHeader(item.media.icon),
                      if (item.media.galleryItems.length > 1)
                        SizedBox(
                          height: 64,
                          child: ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                            scrollDirection: Axis.horizontal,
                            itemCount: item.media.galleryItems.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 8),
                            itemBuilder: (_, idx) => ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: item.media.galleryItems[idx].url,
                                width: 64,
                                height: 54,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (item.text.badge.isNotEmpty) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: ItqanColors.goldWarm
                                      .withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  item.text.badge,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: ItqanColors.goldWarm,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                            if (item.text.title.isNotEmpty)
                              Text(
                                item.text.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: ItqanColors.emeraldDark,
                                  height: 1.3,
                                ),
                              ),
                            if (item.text.subtitle.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              Text(
                                item.text.subtitle,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: ItqanColors.inkSoft,
                                  height: 1.45,
                                ),
                              ),
                            ],
                            if (item.media.videoInfo?.transcript != null &&
                                item.media.videoInfo!.transcript!
                                    .trim()
                                    .isNotEmpty) ...[
                              const SizedBox(height: 10),
                              Text(
                                item.media.videoInfo!.transcript!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ItqanColors.inkSoft
                                      .withValues(alpha: 0.8),
                                ),
                              ),
                            ],
                            const SizedBox(height: 20),
                            if (hasAction)
                              SizedBox(
                                width: double.infinity,
                                height: 46,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: ItqanColors.goldWarm,
                                    foregroundColor: Colors.white,
                                    elevation: 2,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    EngagementService.instance.executeAction(
                                      widget.parentContext,
                                      item.action,
                                      onNavigateRoute: widget.onNavigateRoute,
                                    );
                                  },
                                  child: Text(
                                    item.resolvedCtaText(isArabic: isArabic),
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                PositionedDirectional(
                  top: 8,
                  end: 8,
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExternalVideoHeader(
    EngagementVideo video, {
    String? posterUrl,
    required bool isArabic,
  }) {
    return InkWell(
      onTap: () async {
        final uri = Uri.tryParse(video.url.trim());
        if (uri != null && await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
      child: SizedBox(
        height: 190,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (posterUrl != null && posterUrl.isNotEmpty)
              CachedNetworkImage(imageUrl: posterUrl, fit: BoxFit.cover)
            else
              _buildDefaultHeader(null),
            Container(color: Colors.black.withValues(alpha: 0.35)),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: ItqanColors.goldWarm,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isArabic ? 'تشغيل الفيديو' : 'Play Video',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefaultHeader(String? iconUrl) {
    return Container(
      height: 100,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ItqanColors.emeraldDark,
            ItqanColors.emerald,
          ],
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: iconUrl != null && iconUrl.isNotEmpty
              ? CachedNetworkImage(
                  imageUrl: iconUrl,
                  width: 40,
                  height: 40,
                  errorWidget: (_, __, ___) => const Icon(
                    Icons.celebration_rounded,
                    size: 40,
                    color: ItqanColors.goldBright,
                  ),
                )
              : const Icon(
                  Icons.celebration_rounded,
                  size: 40,
                  color: ItqanColors.goldBright,
                ),
        ),
      ),
    );
  }
}
