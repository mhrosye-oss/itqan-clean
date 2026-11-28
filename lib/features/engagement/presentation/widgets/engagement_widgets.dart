import 'dart:developer' as developer;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';
import '../../data/models/engagement_item.dart';
import '../../data/services/engagement_service.dart';

/// Marquee ticker widget for the `marquee` placement.
/// Collapses to SizedBox.shrink() when no non-seed items are active.
class EngagementMarqueeWidget extends StatefulWidget {
  final void Function(String route)? onNavigateRoute;
  final EdgeInsetsGeometry padding;

  const EngagementMarqueeWidget({
    super.key,
    this.onNavigateRoute,
    this.padding = const EdgeInsets.only(top: 12),
  });

  @override
  State<EngagementMarqueeWidget> createState() =>
      _EngagementMarqueeWidgetState();
}

class _EngagementMarqueeWidgetState extends State<EngagementMarqueeWidget> {
  List<EngagementItem> _items = [];
  String? _activeLocale;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar';
    if (_activeLocale != locale) {
      _activeLocale = locale;
      _load(locale);
    }
  }

  Future<void> _load(String locale) async {
    final items = await EngagementService.instance.fetchEngagementItems(
      'marquee',
      localeOverride: locale,
    );
    if (!mounted || _activeLocale != locale) return;
    setState(() => _items = items);
    if (items.isNotEmpty) {
      EngagementService.instance.trackView(items.first.uuid);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) return const SizedBox.shrink();
    final item = _items.first;
    final text = [item.text.badge, item.text.title, item.text.subtitle]
        .where((s) => s.trim().isNotEmpty)
        .join(' • ');
    if (text.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: widget.padding,
      child: InkWell(
        onTap: (item.action?.hasTarget ?? false)
            ? () => EngagementService.instance.executeAction(
                  context,
                  item.action,
                  onNavigateRoute: widget.onNavigateRoute,
                )
            : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: ItqanColors.emeraldDark.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: ItqanColors.emerald.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.campaign_rounded,
                size: 18,
                color: ItqanColors.emeraldDark,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Text(
                    text,
                    maxLines: 1,
                    style: const TextStyle(
                      color: ItqanColors.emeraldDark,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Notification bubble widget for the `notification_bubble` placement.
/// Collapses to SizedBox.shrink() when no non-seed items are active.
class EngagementNotificationBubbleWidget extends StatefulWidget {
  final void Function(String route)? onNavigateRoute;
  final EdgeInsetsGeometry padding;

  const EngagementNotificationBubbleWidget({
    super.key,
    this.onNavigateRoute,
    this.padding = const EdgeInsets.only(top: 12),
  });

  @override
  State<EngagementNotificationBubbleWidget> createState() =>
      _EngagementNotificationBubbleWidgetState();
}

class _EngagementNotificationBubbleWidgetState
    extends State<EngagementNotificationBubbleWidget> {
  EngagementItem? _item;
  bool _dismissed = false;
  String? _activeLocale;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar';
    if (_activeLocale != locale) {
      _activeLocale = locale;
      _load(locale);
    }
  }

  Future<void> _load(String locale) async {
    final items = await EngagementService.instance.fetchEngagementItems(
      'notification_bubble',
      localeOverride: locale,
    );
    if (!mounted || _activeLocale != locale) return;
    setState(() => _item = items.isNotEmpty ? items.first : null);
    if (items.isNotEmpty) {
      EngagementService.instance.trackView(items.first.uuid);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_dismissed || _item == null) return const SizedBox.shrink();
    final item = _item!;
    return Padding(
      padding: widget.padding,
      child: Material(
        color: ItqanColors.surface,
        elevation: 2,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: (item.action?.hasTarget ?? false)
              ? () => EngagementService.instance.executeAction(
                    context,
                    item.action,
                    onNavigateRoute: widget.onNavigateRoute,
                  )
              : null,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: ItqanColors.goldWarm.withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: [
                if (item.media.icon != null)
                  CachedNetworkImage(
                    imageUrl: item.media.icon!,
                    width: 28,
                    height: 28,
                    errorWidget: (_, __, ___) => const Icon(
                      Icons.notifications_active_rounded,
                      color: ItqanColors.goldWarm,
                    ),
                  )
                else
                  const Icon(
                    Icons.notifications_active_rounded,
                    color: ItqanColors.goldWarm,
                  ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (item.text.title.isNotEmpty)
                        Text(
                          item.text.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: ItqanColors.emeraldDark,
                          ),
                        ),
                      if (item.text.subtitle.isNotEmpty)
                        Text(
                          item.text.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: ItqanColors.inkSoft,
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () => setState(() => _dismissed = true),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Helper to show a toast item from the `toast` placement if active.
class EngagementToastHelper {
  static Future<void> showIfAvailable(
    BuildContext context, {
    void Function(String route)? onNavigateRoute,
  }) async {
    try {
      final locale = Localizations.maybeLocaleOf(context)?.languageCode ?? 'ar';
      final items = await EngagementService.instance.fetchEngagementItems(
        'toast',
        localeOverride: locale,
      );
      if (items.isEmpty || !context.mounted) return;
      final item = items.first;
      final message =
          item.text.title.isNotEmpty ? item.text.title : item.text.subtitle;
      if (message.isEmpty) return;

      EngagementService.instance.trackView(item.uuid);
      final isArabic = locale == 'ar';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: ItqanColors.emeraldDark,
          content: Text(message),
          action: (item.action?.hasTarget ?? false)
              ? SnackBarAction(
                  label: item.resolvedCtaText(isArabic: isArabic),
                  textColor: ItqanColors.goldBright,
                  onPressed: () => EngagementService.instance.executeAction(
                    context,
                    item.action,
                    onNavigateRoute: onNavigateRoute,
                  ),
                )
              : null,
        ),
      );
    } catch (error, stackTrace) {
      developer.log(
        'Could not show engagement toast',
        name: 'EngagementToastHelper',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
