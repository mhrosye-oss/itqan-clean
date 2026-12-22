import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../../core/theme/colors.dart';

class QuranRadioStation {
  final String id;
  final String name;
  final String subtitle;
  final String category;
  final String url;
  final IconData icon;

  const QuranRadioStation({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.category,
    required this.url,
    required this.icon,
  });
}

const List<QuranRadioStation> _kStations = [
  QuranRadioStation(
    id: 'tarateel',
    name: 'إذاعة تراتيل قصيرة',
    subtitle: 'تلاوات قرآنية خاشعة ومتنوعة',
    category: 'إذاعات عامة',
    url: 'https://backup.qurango.net/radio/tarateel',
    icon: Icons.radio_rounded,
  ),
  QuranRadioStation(
    id: 'cairo_general',
    name: 'الإذاعة العامة للقرآن الكريم',
    subtitle: 'بث مباشر على مدار الساعة',
    category: 'إذاعات عامة',
    url: 'https://backup.qurango.net/radio/mix',
    icon: Icons.podcasts_rounded,
  ),
  QuranRadioStation(
    id: 'abdulbasit',
    name: 'عبد الباسط عبد الصمد',
    subtitle: 'تلاوة مجودة',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/abdulbasit_abdulsamad_mojawwad',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'alafasy',
    name: 'مشاري راشد العفاسي',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/mishary_alafasi',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'maher',
    name: 'ماهر المعيقلي',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/maher',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'husary',
    name: 'محمود خليل الحصري',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/mahmoud_khalil_alhussary',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'minshawi',
    name: 'محمد صديق المنشاوي',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/mohammed_siddiq_alminshawi',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'aldosari',
    name: 'ياسر الدوسري',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/yasser_aldosari',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'alqatami',
    name: 'ناصر القطامي',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/nasser_alqatami',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'alghamdi',
    name: 'سعد الغامدي',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/saad_alghamdi',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'alshuraim',
    name: 'سعود الشريم',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/saud_alshuraim',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'alsudais',
    name: 'عبد الرحمن السديس',
    subtitle: 'المصحف المرتل',
    category: 'قراء',
    url: 'https://backup.qurango.net/radio/abdulrahman_alsudaes',
    icon: Icons.graphic_eq_rounded,
  ),
  QuranRadioStation(
    id: 'tafseer',
    name: 'إذاعة التفسير الميسر',
    subtitle: 'شرح وتفسير آيات القرآن الكريم',
    category: 'تفسير وأذكار',
    url: 'https://backup.qurango.net/radio/tafseer',
    icon: Icons.menu_book_rounded,
  ),
  QuranRadioStation(
    id: 'athkar_sabah',
    name: 'إذاعة أذكار الصباح',
    subtitle: 'أذكار وأدعية الصباح',
    category: 'تفسير وأذكار',
    url: 'https://backup.qurango.net/radio/athkar_alsabah',
    icon: Icons.wb_sunny_rounded,
  ),
  QuranRadioStation(
    id: 'athkar_masaa',
    name: 'إذاعة أذكار المساء',
    subtitle: 'أذكار وأدعية المساء',
    category: 'تفسير وأذكار',
    url: 'https://backup.qurango.net/radio/athkar_almasaa',
    icon: Icons.nights_stay_rounded,
  ),
];

const List<String> _kCategories = [
  'الكل',
  'إذاعات عامة',
  'قراء',
  'تفسير وأذكار',
];

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  final AudioPlayer _player = AudioPlayer();
  final TextEditingController _searchController = TextEditingController();
  StreamSubscription<PlayerState>? _playerStateSub;

  int _currentIndex = 0;
  String _selectedCategory = 'الكل';
  String _searchQuery = '';
  bool _isPlaying = false;
  bool _isBuffering = false;
  String? _errorMessage;

  QuranRadioStation get _currentStation => _kStations[_currentIndex];

  List<QuranRadioStation> get _filteredStations {
    final q = _searchQuery.trim().toLowerCase();
    return _kStations.where((station) {
      final matchesCategory =
          _selectedCategory == 'الكل' || station.category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          station.name.toLowerCase().contains(q) ||
          station.subtitle.toLowerCase().contains(q) ||
          station.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _playerStateSub = _player.playerStateStream.listen((state) {
      if (!mounted) return;
      final isBuffering = state.processingState == ProcessingState.loading ||
          state.processingState == ProcessingState.buffering;
      setState(() {
        _isPlaying = state.playing;
        _isBuffering = isBuffering;
        if (state.playing) {
          _errorMessage = null;
        }
      });
    });
  }

  Future<void> _selectAndPlayStation(int stationIndex,
      {bool autoPlay = true}) async {
    if (stationIndex < 0 || stationIndex >= _kStations.length) return;

    final isSame = stationIndex == _currentIndex;
    if (isSame && _isPlaying && autoPlay) {
      await _player.pause();
      return;
    }

    setState(() {
      _currentIndex = stationIndex;
      _errorMessage = null;
      _isBuffering = autoPlay;
    });

    try {
      await _player.stop();
      await _player.setUrl(_kStations[stationIndex].url);
      if (autoPlay && mounted) {
        await _player.play();
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBuffering = false;
        _isPlaying = false;
        _errorMessage =
            'تعذر الاتصال بالبث المباشر. تحقق من اتصال الإنترنت وحاول مرة أخرى.';
      });
    }
  }

  Future<void> _togglePlayPause() async {
    if (_isPlaying) {
      await _player.pause();
      return;
    }

    if (_player.processingState == ProcessingState.idle ||
        _errorMessage != null) {
      await _selectAndPlayStation(_currentIndex, autoPlay: true);
      return;
    }

    setState(() {
      _errorMessage = null;
      _isBuffering = true;
    });
    try {
      await _player.play();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBuffering = false;
        _isPlaying = false;
        _errorMessage =
            'تعذر تشغيل الإذاعة الآن. يرجى المحاولة مرة أخرى.';
      });
    }
  }

  void _playNext() {
    final nextIndex = (_currentIndex + 1) % _kStations.length;
    _selectAndPlayStation(nextIndex);
  }

  void _playPrevious() {
    final prevIndex =
        (_currentIndex - 1 + _kStations.length) % _kStations.length;
    _selectAndPlayStation(prevIndex);
  }

  @override
  void dispose() {
    _playerStateSub?.cancel();
    _searchController.dispose();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stations = _filteredStations;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ItqanColors.cream,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'الإذاعة القرآنية',
            style: TextStyle(
              fontFamily: 'Tajawal',
              color: ItqanColors.ink,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
          iconTheme: const IconThemeData(color: ItqanColors.ink),
        ),
        body: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildNowPlayingCard(),
                    const SizedBox(height: 18),
                    _buildSearchBar(),
                    const SizedBox(height: 12),
                    _buildCategoryChips(),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text(
                          'المحطات المتاحة',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: ItqanColors.ink,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: ItqanColors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: ItqanColors.border),
                          ),
                          child: Text(
                            '${stations.length} محطة',
                            style: const TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: ItqanColors.inkSoft,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ]),
                ),
              ),
              if (stations.isEmpty)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        'لا توجد محطات مطابقة للبحث',
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 14,
                          color: ItqanColors.muted,
                        ),
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                  sliver: SliverList.separated(
                    itemCount: stations.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, idx) {
                      final station = stations[idx];
                      final originalIndex = _kStations.indexOf(station);
                      final isSelected = originalIndex == _currentIndex;
                      return _buildStationTile(
                        station: station,
                        isSelected: isSelected,
                        isPlaying: isSelected && _isPlaying,
                        isBuffering: isSelected && _isBuffering,
                        onTap: () => _selectAndPlayStation(originalIndex),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNowPlayingCard() {
    final station = _currentStation;
    final statusLabel = _isBuffering
        ? 'جاري الاتصال...'
        : _isPlaying
            ? 'بث مباشر الآن'
            : 'متوقف مؤقتاً';
    final statusColor = _isBuffering
        ? ItqanColors.goldBright
        : _isPlaying
            ? ItqanColors.correct
            : Colors.white70;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF064E3B),
            Color(0xFF04382A),
            Color(0xFF02261C),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF064E3B).withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      statusLabel,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: ItqanColors.goldBright.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  station.category,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    color: ItqanColors.goldBright,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.18),
              ),
            ),
            child: Icon(
              station.icon,
              color: ItqanColors.goldBright,
              size: 38,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            station.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Tajawal',
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            station.subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Tajawal',
              color: Colors.white.withValues(alpha: 0.78),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: ItqanColors.error.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: ItqanColors.error.withValues(alpha: 0.45),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.error_outline_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        color: Colors.white,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        _selectAndPlayStation(_currentIndex, autoPlay: true),
                    style: TextButton.styleFrom(
                      foregroundColor: ItqanColors.goldBright,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                    ),
                    child: const Text(
                      'إعادة',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCircleControl(
                icon: Icons.skip_next_rounded,
                tooltip: 'المحطة السابقة',
                onTap: _playPrevious,
              ),
              const SizedBox(width: 18),
              Material(
                color: ItqanColors.goldBright,
                shape: const CircleBorder(),
                elevation: 4,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: _togglePlayPause,
                  child: SizedBox(
                    width: 64,
                    height: 64,
                    child: Center(
                      child: _isBuffering
                          ? const SizedBox(
                              width: 26,
                              height: 26,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.8,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF04382A),
                                ),
                              ),
                            )
                          : Icon(
                              _isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              size: 36,
                              color: const Color(0xFF04382A),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 18),
              _buildCircleControl(
                icon: Icons.skip_previous_rounded,
                tooltip: 'المحطة التالية',
                onTap: _playNext,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircleControl({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white.withValues(alpha: 0.14),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: SizedBox(
            width: 46,
            height: 46,
            child: Icon(icon, color: Colors.white, size: 26),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: ItqanColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ItqanColors.border),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        style: const TextStyle(fontFamily: 'Tajawal', fontSize: 13.5),
        decoration: InputDecoration(
          hintText: 'ابحث عن قارئ أو إذاعة...',
          hintStyle: const TextStyle(
            fontFamily: 'Tajawal',
            color: ItqanColors.muted,
            fontSize: 13,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: ItqanColors.emerald,
            size: 20,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: ItqanColors.muted,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _kCategories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _kCategories[index];
          final selected = category == _selectedCategory;
          return ChoiceChip(
            label: Text(
              category,
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : ItqanColors.inkSoft,
              ),
            ),
            selected: selected,
            selectedColor: ItqanColors.emerald,
            backgroundColor: ItqanColors.surface,
            side: BorderSide(
              color: selected ? ItqanColors.emerald : ItqanColors.border,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            showCheckmark: false,
            onSelected: (_) => setState(() => _selectedCategory = category),
          );
        },
      ),
    );
  }

  Widget _buildStationTile({
    required QuranRadioStation station,
    required bool isSelected,
    required bool isPlaying,
    required bool isBuffering,
    required VoidCallback onTap,
  }) {
    return Material(
      color: isSelected
          ? ItqanColors.emerald.withValues(alpha: 0.06)
          : ItqanColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? ItqanColors.emerald : ItqanColors.border,
              width: isSelected ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: ItqanColors.ink.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected
                      ? ItqanColors.emerald
                      : ItqanColors.emerald.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  station.icon,
                  color: isSelected ? Colors.white : ItqanColors.emerald,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      station.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color:
                            isSelected ? ItqanColors.emerald : ItqanColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      station.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 11.5,
                        color: ItqanColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (isBuffering)
                const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    color: ItqanColors.emerald,
                  ),
                )
              else
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isPlaying
                        ? ItqanColors.emerald
                        : ItqanColors.surfaceSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: isPlaying ? Colors.white : ItqanColors.emerald,
                    size: 22,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
