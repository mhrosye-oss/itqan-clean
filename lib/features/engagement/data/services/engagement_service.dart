import 'dart:convert';
import 'dart:developer' as developer;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/services/auth_service.dart';
import '../models/engagement_item.dart';

/// Service responsible for fetching engagement items and tracking views.
class EngagementService {
  EngagementService._();
  static final EngagementService instance = EngagementService._();

  static const String _baseUrl =
      'https://blueviolet-viper-439935.hostingersite.com/api/v1/engagement';

  // Cache of UUIDs tracked in the current session to prevent redundant POST calls.
  final Set<String> _trackedUuids = <String>{};

  /// Constructs common headers with optional authentication token and locale.
  Future<Map<String, String>> _buildHeaders({
    String? localeOverride,
    bool includeAuth = true,
  }) async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Cache-Control': 'no-cache',
      'Pragma': 'no-cache',
    };
    if (localeOverride != null && localeOverride.trim().isNotEmpty) {
      headers['Accept-Language'] = localeOverride.trim();
    } else {
      try {
        final locale = await AuthService.getPreferredLocale();
        headers['Accept-Language'] = locale;
      } catch (_) {
        headers['Accept-Language'] = 'ar';
      }
    }
    if (includeAuth) {
      try {
        final token = await AuthService.getToken();
        if (token != null && token.trim().isNotEmpty) {
          headers['Authorization'] = 'Bearer ${token.trim()}';
        }
      } catch (e) {
        developer.log('Error reading auth token: $e',
            name: 'EngagementService');
      }
    }
    return headers;
  }

  /// Filters out expired/not-yet-active items and (by default) legacy seed demo items.
  List<EngagementItem> filterAndSortItems(
    List<EngagementItem> rawItems, {
    bool includeSeedDemo = false,
  }) {
    final filtered = rawItems.where((item) {
      if (!includeSeedDemo && item.isSeedDemoItem) return false;
      if (item.schedule != null && !item.schedule!.isCurrentlyActive()) {
        return false;
      }
      return true;
    }).toList();
    filtered.sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
    return filtered;
  }

  /// Fetches engagement items for a specific public placement key (works for guests & users).
  Future<List<EngagementItem>> fetchEngagementItems(
    String placementKey, {
    String? localeOverride,
    bool includeSeedDemo = false,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/$placementKey');
      final headers = await _buildHeaders(
        localeOverride: localeOverride,
        includeAuth: false,
      );

      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = json.decode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final engagementResponse = EngagementResponse.fromJson(decoded);
          if (engagementResponse.success) {
            return filterAndSortItems(
              engagementResponse.data,
              includeSeedDemo: includeSeedDemo,
            );
          }
        }
      } else {
        developer.log(
          'Failed to fetch engagement for $placementKey: status ${response.statusCode}',
          name: 'EngagementService',
        );
      }
    } catch (e, stack) {
      developer.log(
        'Exception fetching engagement for $placementKey: $e',
        name: 'EngagementService',
        error: e,
        stackTrace: stack,
      );
    }
    return <EngagementItem>[];
  }

  /// Fetches all active placements in one public request for guests and users.
  /// View tracking remains protected and is handled separately.
  Future<Map<String, List<EngagementItem>>> fetchAllEngagementItems({
    String? localeOverride,
    bool includeSeedDemo = false,
  }) async {
    try {
      final uri = Uri.parse('$_baseUrl/all');
      final headers = await _buildHeaders(
        localeOverride: localeOverride,
        includeAuth: false,
      );

      final response = await http
          .get(uri, headers: headers)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = json.decode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          final engagementResponse = EngagementResponse.fromJson(decoded);
          if (engagementResponse.success) {
            final result = <String, List<EngagementItem>>{};
            engagementResponse.placements.forEach((key, list) {
              final cleaned = filterAndSortItems(
                list,
                includeSeedDemo: includeSeedDemo,
              );
              if (cleaned.isNotEmpty) {
                result[key] = cleaned;
              }
            });
            return result;
          }
        }
      } else {
        developer.log(
          'Failed to fetch all engagement items: status ${response.statusCode}',
          name: 'EngagementService',
        );
      }
    } catch (e, stack) {
      developer.log(
        'Exception fetching all engagement items: $e',
        name: 'EngagementService',
        error: e,
        stackTrace: stack,
      );
    }
    return const <String, List<EngagementItem>>{};
  }

  /// Sends a track-view POST request ONLY for authenticated users when an item is actually displayed.
  /// Guests skip track-view cleanly without generating 401 errors.
  Future<bool> trackView(String uuid) async {
    if (uuid.trim().isEmpty) return false;
    if (_trackedUuids.contains(uuid)) {
      return true;
    }

    try {
      final token = await AuthService.getToken();
      if (token == null || token.trim().isEmpty) {
        // Endpoint requires AuthenticateAppUser; do not send unauthenticated POST for guests.
        return false;
      }

      _trackedUuids.add(uuid);

      final uri = Uri.parse('$_baseUrl/$uuid/track-view');
      final headers = await _buildHeaders();
      headers['Content-Type'] = 'application/json';

      final response = await http
          .post(uri, headers: headers)
          .timeout(const Duration(seconds: 8));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        developer.log('Successfully tracked view for $uuid',
            name: 'EngagementService');
        return true;
      } else {
        _trackedUuids.remove(uuid);
        developer.log(
          'Failed tracking view for $uuid (status ${response.statusCode})',
          name: 'EngagementService',
        );
      }
    } catch (e) {
      _trackedUuids.remove(uuid);
      developer.log('Error tracking view for $uuid: $e',
          name: 'EngagementService');
    }
    return false;
  }

  /// Executes the action configured on an engagement item.
  Future<void> executeAction(
    BuildContext context,
    EngagementAction? action, {
    void Function(String route)? onNavigateRoute,
  }) async {
    if (action == null) return;

    if (action.isUrlAction) {
      final rawUrl = action.url?.trim();
      if (rawUrl != null && rawUrl.isNotEmpty) {
        try {
          final uri = Uri.parse(rawUrl);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        } catch (e) {
          developer.log('Could not launch URL $rawUrl: $e',
              name: 'EngagementService');
        }
      }
    } else if (action.isScreenAction) {
      final screenTarget = (action.screen ?? action.url)?.trim();
      if (screenTarget != null && screenTarget.isNotEmpty) {
        if (onNavigateRoute != null) {
          final normalizedRoute = screenTarget.startsWith('/')
              ? screenTarget.substring(1)
              : screenTarget;
          onNavigateRoute(normalizedRoute);
        } else if (context.mounted) {
          try {
            Navigator.of(context).pushNamed(screenTarget);
          } catch (e) {
            developer.log('Could not navigate to $screenTarget: $e',
                name: 'EngagementService');
          }
        }
      }
    }
  }
}
