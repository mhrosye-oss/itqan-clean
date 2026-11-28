import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:itqan/l10n/app_localizations.dart';
import '../../../core/theme/colors.dart';
import 'nearby_mosques_service.dart';

/// شاشة "مساجد قريبة"
/// تكتشف موقع المستخدم عبر GPS وتبحث عن أقرب المساجد الحقيقية عبر بيانات الخرائط الحية
class NearbyMosquesScreen extends StatefulWidget {
  const NearbyMosquesScreen({super.key});

  @override
  State<NearbyMosquesScreen> createState() => _NearbyMosquesScreenState();
}

class _NearbyMosquesScreenState extends State<NearbyMosquesScreen> {
  final NearbyMosquesService _mosquesService = NearbyMosquesService();

  bool _isLoading = true;
  bool _fetchInProgress = false;
  bool _mosqueRefreshInProgress = false;
  bool _showingStaleCache = false;
  String? _errorMessage;
  Position? _currentPosition;
  List<NearbyMosque> _mosques = [];
  double _selectedRadius = 3000; // 3 كم كقيمة افتراضية
  bool _onlyFriday = false;

  final List<double> _radiusOptions = [1000, 3000, 5000, 8000];

  @override
  void initState() {
    super.initState();
    _determinePositionAndFetch();
  }

  Future<void> _clearCacheAndRefresh() async {
    await NearbyMosquesService.clearAllCachedMosques();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'تم مسح بيانات المساجد المحفوظة. جارٍ إعادة البحث...',
          style: TextStyle(fontFamily: 'Tajawal'),
        ),
        backgroundColor: Color(0xFF064E3B),
        duration: Duration(seconds: 2),
      ),
    );
    setState(() {
      _mosques = [];
      _showingStaleCache = false;
      _errorMessage = null;
    });
    await _determinePositionAndFetch(forceRefresh: true);
  }

  Future<void> _determinePositionAndFetch({bool forceRefresh = false}) async {
    if (_fetchInProgress) return;
    _fetchInProgress = true;
    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
    }

    // مهلة شاملة للموقع والبحث عبر خوادم الخرائط الاحتياطية
    try {
      await _doFetchWithTimeout(forceRefresh: forceRefresh).timeout(
        const Duration(seconds: 120),
        onTimeout: () {
          if (mounted) {
            setState(() {
              _errorMessage =
                  'انتهت مهلة تحديد الموقع أو الاتصال بخوادم المساجد. تحقق من الإنترنت والموقع ثم أعد المحاولة.';
              _isLoading = false;
            });
          }
        },
      );
    } finally {
      _fetchInProgress = false;
    }
  }

  Future<void> _doFetchWithTimeout({required bool forceRefresh}) async {
    try {
      // 1. تحقق من تفعيل GPS
      final serviceEnabled = await Geolocator.isLocationServiceEnabled()
          .timeout(const Duration(seconds: 3), onTimeout: () => false);

      if (!serviceEnabled) {
        if (mounted) {
          setState(() {
            _errorMessage =
                'خدمة GPS مغلقة. فعّلها من إعدادات الجهاز ثم اضغط تحديث.';
            _isLoading = false;
          });
        }
        return;
      }

      // 2. تحقق من الأذونات
      LocationPermission permission = await Geolocator.checkPermission()
          .timeout(const Duration(seconds: 3), onTimeout: () => LocationPermission.denied);

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission()
            .timeout(const Duration(seconds: 5), onTimeout: () => LocationPermission.denied);
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (mounted) {
          setState(() {
            _errorMessage =
                'إذن الموقع مرفوض. اذهب إلى إعدادات التطبيق وامنح إذن الموقع.';
            _isLoading = false;
          });
        }
        return;
      }

      // 3. جرّب الموقع المحفوظ أولاً (فوري)
      Position? position;
      try {
        position = await Geolocator.getLastKnownPosition()
            .timeout(const Duration(seconds: 2), onTimeout: () => null);
      } catch (_) {
        position = null;
      }

      // 4. إن لم يكن هناك موقع محفوظ، اجلب الحالي
      position ??= await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
        ),
      ).timeout(const Duration(seconds: 7), onTimeout: () {
        throw Exception('GPS timeout');
      });

      if (!mounted) return;
      _currentPosition = position;
      await _fetchMosquesForPosition(position, forceRefresh: forceRefresh);
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage =
              'تعذر تحديد موقعك. تأكد من تفعيل GPS والسماح للتطبيق بالوصول للموقع.';
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _fetchMosquesForPosition(
    Position position, {
    bool forceRefresh = false,
  }) async {
    if (_mosqueRefreshInProgress) return;
    _mosqueRefreshInProgress = true;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    NearbyMosquesCacheEntry? cached;
    try {
      final cacheEntry = await _mosquesService.readCachedNearbyMosques(
        latitude: position.latitude,
        longitude: position.longitude,
        requiredRadiusMeters: _selectedRadius < 3000 ? 3000 : _selectedRadius,
      );
      cached = cacheEntry;
      if (cacheEntry != null && mounted) {
        setState(() {
          _mosques = cacheEntry.mosques;
          _selectedRadius = cacheEntry.searchedRadiusMeters;
          _showingStaleCache = cacheEntry.isStale;
          _isLoading = false;
        });
        if (!cacheEntry.isStale && !forceRefresh) return;
      }

      final list = await _mosquesService.fetchNearbyMosques(
        latitude: position.latitude,
        longitude: position.longitude,
        radiusMeters: _selectedRadius,
        forceRefresh: forceRefresh,
      );

      if (mounted) {
        setState(() {
          _mosques = list;
          _selectedRadius = _mosquesService.lastSearchRadiusMeters;
          _showingStaleCache = false;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          final fallbackCache = cached;
          if (fallbackCache != null) {
            _mosques = fallbackCache.mosques;
            _selectedRadius = fallbackCache.searchedRadiusMeters;
            _showingStaleCache = true;
            _errorMessage = 'تعذر تحديث المساجد؛ نعرض آخر بيانات محفوظة وقد تكون قديمة. '
                '${e is NearbyMosquesException ? e.userMessage : ''}';
          } else {
            _errorMessage = e is NearbyMosquesException
                ? e.userMessage
                : 'تعذر تحميل بيانات المساجد. تحقق من الإنترنت ثم أعد المحاولة.';
          }
          _isLoading = false;
        });
      }
    } finally {
      _mosqueRefreshInProgress = false;
    }
  }

  List<NearbyMosque> get _filteredMosques {
    if (!_onlyFriday) return _mosques;
    return _mosques.where((m) => m.isFridayMosque).toList();
  }

  String _formatRadiusLabel(double meters) {
    if (meters < 1000) return '${meters.round()} م';
    return '${(meters / 1000).round()} كم';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ItqanColors.cream,
      appBar: AppBar(
        backgroundColor: const Color(0xFF064E3B),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mosque_rounded, size: 22, color: Color(0xFFFBBF24)),
            SizedBox(width: 8),
            Flexible(
              child: Text(
                'مساجد قريبة',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_rounded),
            tooltip: 'مسح بيانات المساجد المحفوظة',
            onPressed: _clearCacheAndRefresh,
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'تحديث البحث',
            onPressed: () => _determinePositionAndFetch(forceRefresh: true),
          ),
        ],
      ),
      body: ExcludeSemantics(
        child: _isLoading
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(color: Color(0xFF064E3B)),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!.nearbyMosquesLoading,
                    style: const TextStyle(
                      fontFamily: 'Tajawal',
                      color: ItqanColors.ink,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              color: const Color(0xFF064E3B),
              onRefresh: () =>
                  _determinePositionAndFetch(forceRefresh: true),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                children: [
                  // بطاقة حالة الموقع الجغرافي
                  _buildLocationCard(),

                  if (_showingStaleCache) ...[
                    const SizedBox(height: 10),
                    _buildStaleCacheBanner(),
                  ],

                  const SizedBox(height: 14),

                  // شريط فلاتر النطاق والجمعة
                  _buildFilterSection(),

                  const SizedBox(height: 16),

                  // تنبيه الخطأ أو خيار الخرائط البديل
                  if (_errorMessage != null) _buildErrorCard(),

                  // لا نعرض أن المنطقة خالية إذا كان جلب البيانات قد فشل.
                  if (_filteredMosques.isEmpty &&
                      !_isLoading &&
                      _errorMessage == null)
                    _buildEmptyState()
                  else if (_filteredMosques.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.nearbyMosquesDiscovered(_filteredMosques.length),
                          style: const TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: ItqanColors.ink,
                          ),
                        ),
                        Text(
                          AppLocalizations.of(context)!.nearbyMosquesClosestFirst,
                          style: const TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 12,
                            color: Color(0xFF064E3B),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ..._filteredMosques.map(_buildMosqueCard),
                  ],
                ],
              ),
            ),
      ),
    );
  }

  Widget _buildStaleCacheBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: const Row(
        children: [
          Icon(Icons.history_rounded, color: Color(0xFF92400E), size: 19),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'نعرض آخر بيانات محفوظة؛ قد تكون قديمة بسبب تعذر الاتصال.',
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 12,
                color: Color(0xFF78350F),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF064E3B), Color(0xFF0A5C46)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF064E3B).withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.my_location_rounded,
              color: Color(0xFFFBBF24),
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'موقعك الجغرافي المباشر',
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _currentPosition != null
                      ? 'خط العرض: ${_currentPosition!.latitude.toStringAsFixed(4)} • خط الطول: ${_currentPosition!.longitude.toStringAsFixed(4)}'
                      : 'تم تفعيل GPS للبحث في منطقتك الحالية',
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          if (_currentPosition != null)
            IconButton(
              icon: const Icon(Icons.map_rounded, color: Colors.white),
              tooltip: 'فتح منطقتي في خرائط Google',
              onPressed: () {
                NearbyMosquesService.openNearbySearchInMaps(
                  latitude: _currentPosition!.latitude,
                  longitude: _currentPosition!.longitude,
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildFilterSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          const Text(
            'نطاق البحث: ',
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: ItqanColors.ink,
            ),
          ),
          const SizedBox(width: 6),
          ..._radiusOptions.map((radius) {
            final isSelected = _selectedRadius == radius;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    if (_currentPosition != null &&
                        !_mosqueRefreshInProgress &&
                        _selectedRadius != radius) {
                      setState(() => _selectedRadius = radius);
                      _fetchMosquesForPosition(_currentPosition!);
                    }
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF064E3B) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF064E3B)
                            : Colors.grey.shade300,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isSelected) ...[
                          const Icon(Icons.check_rounded, size: 14, color: Colors.white),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          _formatRadiusLabel(radius),
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : const Color(0xFF064E3B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(width: 8),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                setState(() => _onlyFriday = !_onlyFriday);
              },
              borderRadius: BorderRadius.circular(16),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: _onlyFriday ? const Color(0xFF059669) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _onlyFriday
                        ? const Color(0xFF059669)
                        : Colors.grey.shade300,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_onlyFriday) ...[
                      const Icon(Icons.check_rounded, size: 14, color: Colors.white),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      'جوامع الجمعة فقط',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: _onlyFriday ? Colors.white : const Color(0xFF059669),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline_rounded, color: Colors.amber),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          if (_currentPosition != null) ...[
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                NearbyMosquesService.openNearbySearchInMaps(
                  latitude: _currentPosition!.latitude,
                  longitude: _currentPosition!.longitude,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF064E3B),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.open_in_new_rounded, size: 16),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'فتح خرائط Google لمعاينة المساجد فوراً',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      margin: const EdgeInsets.only(top: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF064E3B).withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.mosque_outlined,
              size: 48,
              color: Color(0xFF064E3B),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'لم يتم العثور على مساجد ضمن نطاق ${_formatRadiusLabel(_selectedRadius)}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: ItqanColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'جرّب زيادة نطاق البحث أو فتح تطبيق الخرائط مباشرة للبحث في منطقتك.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 13,
              color: ItqanColors.inkSoft,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              OutlinedButton(
                onPressed: () {
                  setState(() => _selectedRadius = 8000);
                  if (_currentPosition != null) {
                    _fetchMosquesForPosition(_currentPosition!);
                  }
                },
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.zoom_out_map_rounded, size: 16),
                    SizedBox(width: 8),
                    Text(
                      'توسيع النطاق إلى 8 كم',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              if (_currentPosition != null)
                FilledButton(
                  onPressed: () {
                    NearbyMosquesService.openNearbySearchInMaps(
                      latitude: _currentPosition!.latitude,
                      longitude: _currentPosition!.longitude,
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF064E3B),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.map_rounded, size: 16),
                      SizedBox(width: 8),
                      Text(
                        'خرائط Google',
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMosqueCard(NearbyMosque m) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF064E3B).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  m.isFridayMosque
                      ? Icons.mosque_rounded
                      : Icons.place_rounded,
                  color: const Color(0xFF064E3B),
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      m.name,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: ItqanColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.near_me_rounded,
                          size: 13,
                          color: Color(0xFF059669),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${m.distanceFormatted} • ${m.timeToWalk}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF059669),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  m.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: m.isFavorite ? Colors.red : Colors.grey.shade400,
                ),
                onPressed: () {
                  setState(() {
                    m.isFavorite = !m.isFavorite;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            m.address,
            style: const TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 13,
              color: ItqanColors.inkSoft,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: m.facilities.map((fac) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  fac,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 11,
                    color: Color(0xFF475569),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 10),
          // زر الاتجاهات المباشر في خرائط جوجل
          SizedBox(
            width: double.infinity,
            child: FilledButton.tonal(
              onPressed: () {
                NearbyMosquesService.openDirections(
                  latitude: m.latitude,
                  longitude: m.longitude,
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF064E3B).withValues(alpha: 0.09),
                foregroundColor: const Color(0xFF064E3B),
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.directions_rounded, size: 18),
                  SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'الاتجاهات والتنقل في خرائط Google',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
