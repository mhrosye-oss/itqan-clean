import 'dart:async';
import 'package:flutter/material.dart';
import 'package:itqan/core/extensions/context_extensions.dart';
import 'package:just_audio/just_audio.dart';

import '../../prayer/services/prayer_times_service.dart';

class NextPrayerBanner extends StatefulWidget {
  const NextPrayerBanner({
    super.key,
    required this.onOpenPrayerTimes,
    this.onOpenDrawer,
  });

  final VoidCallback onOpenPrayerTimes;
  final VoidCallback? onOpenDrawer;

  @override
  State<NextPrayerBanner> createState() => _NextPrayerBannerState();
}

class _NextPrayerBannerState extends State<NextPrayerBanner> {
  PrayerTime? _prayer;
  Timer? _timer;
  final AudioPlayer _adhanPlayer = AudioPlayer();
  Duration _remaining = const Duration(hours: 1, minutes: 24, seconds: 18);
  bool _isPlayingAdhan = false;

  @override
  void initState() {
    super.initState();
    _fetchNextPrayer();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _adhanPlayer.dispose();
    super.dispose();
  }

  Future<void> _toggleAdhanPlayback() async {
    if (_isPlayingAdhan) {
      await _adhanPlayer.stop();
      if (mounted) setState(() => _isPlayingAdhan = false);
      return;
    }

    try {
      await _adhanPlayer.setAsset('assets/audio/adhan.mp3');
      if (!mounted) return;
      setState(() => _isPlayingAdhan = true);
      await _adhanPlayer.play();
      if (mounted) setState(() => _isPlayingAdhan = false);
    } catch (error) {
      if (!mounted) return;
      setState(() => _isPlayingAdhan = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.prayerBannerAdhanError('$error')),
          backgroundColor: const Color(0xFF064E3B),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _fetchNextPrayer() async {
    try {
      final p = await PrayerTimesService.getNextPrayerPreview();
      if (mounted && p != null) {
        setState(() {
          _prayer = p;
          final diff = p.time.difference(DateTime.now());
          _remaining = diff.isNegative ? Duration.zero : diff;
        });
      }
    } catch (_) {}
  }

  void _tick() {
    if (!mounted) return;
    setState(() {
      if (_remaining.inSeconds > 0) {
        _remaining = _remaining - const Duration(seconds: 1);
      } else {
        _fetchNextPrayer();
      }
    });
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');

  String _localizedPrayerName(BuildContext context, PrayerTime? prayer) {
    final l10n = context.l10n;
    if (prayer == null) return l10n.prayerMaghrib;
    switch (prayer.name) {
      case PrayerName.fajr:
        return l10n.prayerFajr;
      case PrayerName.dhuhr:
        return l10n.prayerDhuhr;
      case PrayerName.asr:
        return l10n.prayerAsr;
      case PrayerName.maghrib:
        return l10n.prayerMaghrib;
      case PrayerName.isha:
        return l10n.prayerIsha;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hours = _twoDigits(_remaining.inHours);
    final minutes = _twoDigits(_remaining.inMinutes.remainder(60));
    final seconds = _twoDigits(_remaining.inSeconds.remainder(60));

    final prayerName = _localizedPrayerName(context, _prayer);
    final countdownStr = '$hours:$minutes:$seconds';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF064E3B), // deep forest green
            Color(0xFF043F30),
            Color(0xFF022C22),
          ],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF064E3B).withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background ambient light glow
          Positioned(
            top: -20,
            left: -20,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF10B981).withValues(alpha: 0.12),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top Row: Bell on left, Live badge + Prayer Name on right (RTL layout)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left actions: Drawer Toggle (Menu) & Notification Bell
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Menu / Drawer Toggle Button
                        Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: widget.onOpenDrawer,
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.20),
                                ),
                              ),
                              child: const Icon(
                                Icons.menu_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        // Notification Bell
                        Material(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: widget.onOpenPrayerTimes,
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.18),
                                ),
                              ),
                              child: const Icon(
                                Icons.notifications_none_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Prayer Name and Subtitle (Right in RTL)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Live badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withValues(alpha: 0.20),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFF10B981).withValues(alpha: 0.40),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF34D399),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.prayerBannerLive,
                                style: const TextStyle(
                                  fontFamily: 'Tajawal',
                                  color: Color(0xFF34D399),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          prayerName,
                          style: const TextStyle(
                            fontFamily: 'Tajawal',
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.prayerBannerRemaining(countdownStr),
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            color: Colors.white.withValues(alpha: 0.78),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Countdown Blocks
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildCountdownBox(value: seconds, label: l10n.unitSecond),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        ':',
                        style: TextStyle(
                          color: Color(0xFFFBBF24),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _buildCountdownBox(value: minutes, label: l10n.unitMinute),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        ':',
                        style: TextStyle(
                          color: Color(0xFFFBBF24),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _buildCountdownBox(value: hours, label: l10n.unitHour),
                  ],
                ),

                const SizedBox(height: 22),

                // Bottom Action Buttons
                Row(
                  children: [
                    // Timetable
                    Expanded(
                      flex: 4,
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: widget.onOpenPrayerTimes,
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.20),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.calendar_month_outlined,
                                    color: Colors.white, size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  l10n.prayerBannerTimetable,
                                  style: const TextStyle(
                                    fontFamily: 'Tajawal',
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Listen to Adhan
                    Expanded(
                      flex: 6,
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: _toggleAdhanPlayback,
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFF59E0B), // amber-500
                                  Color(0xFFD97706), // amber-600
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFF59E0B).withValues(alpha: 0.35),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _isPlayingAdhan
                                      ? Icons.stop_rounded
                                      : Icons.volume_up_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _isPlayingAdhan
                                      ? l10n.prayerBannerStopAdhan
                                      : l10n.prayerBannerListenAdhan,
                                  style: const TextStyle(
                                    fontFamily: 'Tajawal',
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountdownBox({required String value, required String label}) {
    return Container(
      width: 76,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.20),
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Tajawal',
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Tajawal',
              color: Colors.white.withValues(alpha: 0.70),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
