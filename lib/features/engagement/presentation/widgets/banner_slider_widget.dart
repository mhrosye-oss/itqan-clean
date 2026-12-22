import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/colors.dart';
import '../../data/models/engagement_item.dart';
import '../../data/services/engagement_service.dart';

/// Interactive Carousel / Slider Widget for Engagement Banners.
/// Displays real-time banners fetched from the engagement API.
/// If count == 0, collapses completely with SizedBox.shrink().
class BannerSliderWidget extends StatefulWidget {
  final String placementKey;
  final bool responsiveHomeTop;
  final void Function(String route)? onNavigateRoute;
  final EdgeInsetsGeometry padding;

  const BannerSliderWidget({
    super.key,
    this.placementKey = 'home_top_mobile',
    this.responsiveHomeTop = false,
    this.onNavigateRoute,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  });

  @override
  State<BannerSliderWidget> createState() => _BannerSliderWidgetState();
}

class _BannerSliderWidgetState extends State<BannerSliderWidget> {
  final PageController _pageController = PageController();
  List<EngagementItem> _banners = [];
  bool _isLoading = true;
  int _currentIndex = 0;
  Timer? _autoPlayTimer;
  String? _activePlacementKey;
  String? _activeLocale;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final width = MediaQuery.sizeOf(context).width;
    final resolvedPlacement = widget.responsiveHomeTop
        ? (width >= 768 ? 'home_top_desktop' : 'home_top_mobile')
        : widget.placementKey;
    final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar';

    if (_activePlacementKey != resolvedPlacement || _activeLocale != locale) {
      _activePlacementKey = resolvedPlacement;
      _activeLocale = locale;
      _loadBanners(resolvedPlacement, locale);
    }
  }

  @override
  void didUpdateWidget(covariant BannerSliderWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.placementKey != widget.placementKey ||
        oldWidget.responsiveHomeTop != widget.responsiveHomeTop) {
      final width = MediaQuery.sizeOf(context).width;
      final resolvedPlacement = widget.responsiveHomeTop
          ? (width >= 768 ? 'home_top_desktop' : 'home_top_mobile')
          : widget.placementKey;
      final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar';
      _activePlacementKey = resolvedPlacement;
      _activeLocale = locale;
      _loadBanners(resolvedPlacement, locale);
    }
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadBanners(String placementKey, String locale) async {
    _autoPlayTimer?.cancel();
    // Do not call setState synchronously because this may be invoked from didChangeDependencies.
    _isLoading = true;
    _currentIndex = 0;

    var items = await EngagementService.instance.fetchEngagementItems(
      placementKey,
      localeOverride: locale,
    );

    // Some production edges can serve /all while a placement route is stale.
    // Keep the public placement request first, then recover without requiring
    // authentication so guests and signed-in users render the same banner.
    if (items.isEmpty) {
      final all = await EngagementService.instance.fetchAllEngagementItems(
        localeOverride: locale,
      );
      items = all[placementKey] ?? const <EngagementItem>[];
    }

    if (!mounted ||
        _activePlacementKey != placementKey ||
        _activeLocale != locale) {
      return;
    }

    setState(() {
      _banners = items;
      _isLoading = false;
    });

    if (_banners.isNotEmpty) {
      EngagementService.instance.trackView(_banners.first.uuid);
      if (_banners.length > 1) {
        _startAutoPlay();
      }
    }
  }

  void _startAutoPlay() {
    _autoPlayTimer?.cancel();
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (!mounted || _banners.length <= 1 || !_pageController.hasClients) {
        return;
      }
      final nextPage = (_currentIndex + 1) % _banners.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
    if (index >= 0 && index < _banners.length) {
      EngagementService.instance.trackView(_banners[index].uuid);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return _buildShimmerPlaceholder();
    }

    if (_banners.isEmpty) {
      return const SizedBox.shrink();
    }

    final screenWidth = MediaQuery.sizeOf(context).width;
    final bannerHeight = (screenWidth >= 768) ? 184.0 : 154.0;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final isArabic =
        (Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar') == 'ar';

    return Padding(
      padding: widget.padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: bannerHeight,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _banners.length,
              onPageChanged: _onPageChanged,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return _buildBannerCard(
                  _banners[index],
                  isRtl: isRtl,
                  isArabic: isArabic,
                );
              },
            ),
          ),
          if (_banners.length > 1) ...[
            const SizedBox(height: 8),
            _buildIndicatorDots(),
          ],
        ],
      ),
    );
  }

  Widget _buildShimmerPlaceholder() {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final bannerHeight = (screenWidth >= 768) ? 184.0 : 154.0;

    return Padding(
      padding: widget.padding,
      child: Shimmer.fromColors(
        baseColor: ItqanColors.surfaceSoft,
        highlightColor: ItqanColors.surface,
        child: Container(
          height: bannerHeight,
          decoration: BoxDecoration(
            color: ItqanColors.surfaceSoft,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget _buildBannerCard(
    EngagementItem item, {
    required bool isRtl,
    required bool isArabic,
  }) {
    final rawImageUrl = item.media.primaryImageUrl;
    final imageUrl = rawImageUrl == null || rawImageUrl.trim().isEmpty
        ? null
        : Uri.parse(rawImageUrl).replace(
            queryParameters: {
              ...Uri.parse(rawImageUrl).queryParameters,
              'engagement': item.uuid,
            },
          ).toString();
    final hasImage = imageUrl != null && imageUrl.isNotEmpty;
    final hasText = item.text.title.isNotEmpty ||
        item.text.subtitle.isNotEmpty ||
        item.text.badge.isNotEmpty;
    final hasAction = item.action?.hasTarget ?? false;

    return GestureDetector(
      onTap: hasAction
          ? () {
              EngagementService.instance.executeAction(
                context,
                item.action,
                onNavigateRoute: widget.onNavigateRoute,
              );
            }
          : null,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: ItqanColors.emeraldDark.withValues(alpha: 0.12),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Background (Image or Luxury Emerald Gradient)
              if (hasImage)
                CachedNetworkImage(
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
                      _buildFallbackGradientBackground(),
                )
              else
                _buildFallbackGradientBackground(),

              // 2. Contrast overlay only when text/action is rendered over an image
              if (hasText || hasAction)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin:
                          isRtl ? Alignment.centerRight : Alignment.centerLeft,
                      end: isRtl ? Alignment.centerLeft : Alignment.centerRight,
                      colors: [
                        ItqanColors.emeraldDark
                            .withValues(alpha: hasImage ? 0.85 : 0.2),
                        ItqanColors.emeraldDark
                            .withValues(alpha: hasImage ? 0.55 : 0.0),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),

              // 3. Text and Action Content
              if (hasText || hasAction)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (item.text.badge.isNotEmpty) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: ItqanColors.goldBright
                                      .withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: ItqanColors.goldBright
                                        .withValues(alpha: 0.6),
                                  ),
                                ),
                                child: Text(
                                  item.text.badge,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: ItqanColors.goldBright,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                            ],
                            if (item.text.title.isNotEmpty)
                              Text(
                                item.text.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.bold,
                                  height: 1.25,
                                ),
                              ),
                            if (item.text.subtitle.isNotEmpty) ...[
                              const SizedBox(height: 3),
                              Text(
                                item.text.subtitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.92),
                                  fontSize: 12,
                                  height: 1.3,
                                ),
                              ),
                            ],
                            if (hasAction) ...[
                              const SizedBox(height: 7),
                              _buildActionPill(
                                item.resolvedCtaText(isArabic: isArabic),
                                isRtl: isRtl,
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (!hasImage)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(start: 8),
                          child: item.media.icon != null
                              ? CachedNetworkImage(
                                  imageUrl: item.media.icon!,
                                  width: 40,
                                  height: 40,
                                  errorWidget: (_, __, ___) => Icon(
                                    Icons.auto_awesome_rounded,
                                    size: 40,
                                    color: ItqanColors.goldBright
                                        .withValues(alpha: 0.85),
                                  ),
                                )
                              : Icon(
                                  Icons.auto_awesome_rounded,
                                  size: 40,
                                  color: ItqanColors.goldBright
                                      .withValues(alpha: 0.85),
                                ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFallbackGradientBackground() {
    return Container(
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
    );
  }

  Widget _buildActionPill(String label, {required bool isRtl}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: ItqanColors.goldWarm,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            isRtl
                ? Icons.arrow_back_ios_new_rounded
                : Icons.arrow_forward_ios_rounded,
            size: 9,
            color: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildIndicatorDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_banners.length, (index) {
        final isActive = index == _currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          height: 6,
          width: isActive ? 18 : 6,
          decoration: BoxDecoration(
            color: isActive
                ? ItqanColors.goldWarm
                : ItqanColors.muted.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}
