import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'subhadinam_engine.dart';

class UserProfile {
  final String name;
  final NakshatraInfo nakshatra;
  UserProfile({required this.name, required this.nakshatra});
}

class PanchangamRepository {
  static const String _cacheKey = 'cached_panchangam_json';
  static const String _remoteUrl = 'https://raw.githubusercontent.com/YOUR_USERNAME/subhadinam-telugu-calendar/main/panchangam_2026_2030.json';

  Map<String, dynamic> _dataByDate = {};

  Future<void> initialize() async {
    try {
      final bundledStr = await rootBundle.loadString('assets/panchangam_2026_2030.json');
      _dataByDate = json.decode(bundledStr) as Map<String, dynamic>;
    } catch (_) {}

    final prefs = await SharedPreferences.getInstance();
    final cachedStr = prefs.getString(_cacheKey);
    if (cachedStr != null) {
      final cachedMap = json.decode(cachedStr) as Map<String, dynamic>;
      _dataByDate.addAll(cachedMap);
    }

    _syncFutureYearsInBackground(prefs);
  }

  Future<void> _syncFutureYearsInBackground(SharedPreferences prefs) async {
    try {
      final response = await http.get(Uri.parse(_remoteUrl)).timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        await prefs.setString(_cacheKey, response.body);
        final freshMap = json.decode(response.body) as Map<String, dynamic>;
        _dataByDate.addAll(freshMap);
      }
    } catch (_) {}
  }

  Map<String, dynamic> getDayPanchangam(DateTime date) {
    final key = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    if (_dataByDate.containsKey(key)) {
      return _dataByDate[key] as Map<String, dynamic>;
    }

    final referenceDate = DateTime(2026, 12, 1);
    final daysDiff = date.difference(referenceDate).inDays;
    final approxNakshatra = ((10 + (daysDiff * 27 / 27.32166).round()) % 27 + 27) % 27 + 1;
    final approxRashi = ((approxNakshatra - 1) * 12 ~/ 27) + 1;

    return {
      'tithi_te': 'పంచాంగం',
      'nakshatra_id': approxNakshatra,
      'moon_rashi_id': approxRashi,
      'rahu_kalam': _defaultRahuKalam(date.weekday),
      'abhijit': '11:48 AM - 12:36 PM',
      'festival_te': '',
      'is_holiday': date.weekday == DateTime.sunday,
      'good_for': ['travel'],
    };
  }

  String _defaultRahuKalam(int weekday) {
    const map = {
      DateTime.monday: '07:30 AM - 09:00 AM',
      DateTime.tuesday: '03:00 PM - 04:30 PM',
      DateTime.wednesday: '12:00 PM - 01:30 PM',
      DateTime.thursday: '01:30 PM - 03:00 PM',
      DateTime.friday: '10:30 AM - 12:00 PM',
      DateTime.saturday: '09:00 AM - 10:30 AM',
      DateTime.sunday: '04:30 PM - 06:00 PM',
    };
    return map[weekday] ?? '10:30 AM - 12:00 PM';
  }
}

class CalendarHomeScreen extends StatefulWidget {
  const CalendarHomeScreen({super.key});

  @override
  State<CalendarHomeScreen> createState() => _CalendarHomeScreenState();
}

class _CalendarHomeScreenState extends State<CalendarHomeScreen> {
  final PanchangamRepository _repo = PanchangamRepository();
  bool _isLoading = true;

  final List<UserProfile> _profiles = [
    UserProfile(name: 'Gautham', nakshatra: SubhaDinamEngine.detectFromName('Gautham')),
    UserProfile(name: 'Ananya', nakshatra: SubhaDinamEngine.detectFromName('Ananya')),
  ];
  int _selectedProfileIdx = 0;
  String _selectedFilter = 'all';
  DateTime _focusedMonth = DateTime(DateTime.now().year, DateTime.now().month);

  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  @override
  void initState() {
    super.initState();
    _initData();
    _loadBannerAd();
  }

  Future<void> _initData() async {
    await _repo.initialize();
    if (mounted) setState(() => _isLoading = false);
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-3940256099942544/6300978111',
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => setState(() => _isBannerLoaded = true),
        onAdFailedToLoad: (ad, _) => ad.dispose(),
      ),
    )..load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  void _changeMonth(int offset) {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + offset, 1);
    });
  }

  int get _daysInMonth => DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0).day;
  int get _firstWeekdayOffset => DateTime(_focusedMonth.year, _focusedMonth.month, 1).weekday % 7;

  String get _teluguMonthTitle {
    const monthsTe = [
      '', 'జనవరి', 'ఫిబ్రవరి', 'మార్చి', 'ఏప్రిల్', 'మే', 'జూన్',
      'జూలై', 'ఆగస్టు', 'సెప్టెంబర్', 'అక్టోబర్', 'నవంబర్', 'డిసెంబర్'
    ];
    return '${monthsTe[_focusedMonth.month]} ${_focusedMonth.year}';
  }

  void _showAddProfileDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('కొత్త పేరు జోడించండి (Add Profile)'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter Name (e.g., Ravi / రవి)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8B1E1E)),
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                final name = controller.text.trim();
                setState(() {
                  _profiles.add(UserProfile(
                    name: name,
                    nakshatra: SubhaDinamEngine.detectFromName(name),
                  ));
                  _selectedProfileIdx = _profiles.length - 1;
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _openDayDetails(DateTime date, Map<String, dynamic> pData, DayEvaluation eval) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final Color statusColor = eval.status == DayStatus.good
            ? Colors.green.shade700
            : (eval.status == DayStatus.avoid ? Colors.red.shade700 : Colors.orange.shade800);

        final festivalTe = (pData['festival_te'] ?? '') as String;

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${date.day}-${date.month}-${date.year} • ${pData['tithi_te']}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${eval.scorePercentage}% అనుకూలం',
                      style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'తారాబలం: ${eval.taraNameTe} (${eval.taraNameEn})'
                '${eval.isChandrashtama ? " • ⚠️ చంద్రష్టమ" : ""}',
                style: TextStyle(fontSize: 15, color: statusColor, fontWeight: FontWeight.w600),
              ),
              if (festivalTe.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('🎉 $festivalTe', style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
              const Divider(height: 24),
              _timingRow('🟢 అభిజిత్ ముహూర్తం (Subha):', pData['abhijit'] ?? '11:48 AM - 12:36 PM'),
              const SizedBox(height: 8),
              _timingRow('🔴 రాహు కాలం (Avoid):', pData['rahu_kalam'] ?? ''),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.share, color: Colors.white),
                  label: const Text(
                    'WhatsApp లో షేర్ చేయండి',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _timingRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final activeProfile = _profiles[_selectedProfileIdx];
    const weekDays = ['ఆది', 'సోమ', 'మంగళ', 'బుధ', 'గురు', 'శుక్ర', 'శని'];

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF8B1E1E),
        title: const Text(
          'SubhaDinam • శుభదినం',
          style: TextStyle(color: Color(0xFFFFD54F), fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_alt_1, color: Colors.white),
            onPressed: _showAddProfileDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            color: const Color(0xFFF7EBD3),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _profiles.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (ctx, idx) {
                final p = _profiles[idx];
                final isSelected = idx == _selectedProfileIdx;
                return ChoiceChip(
                  label: Text('${p.name} (${p.nakshatra.nameTe})'),
                  selected: isSelected,
                  selectedColor: const Color(0xFF8B1E1E),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _selectedProfileIdx = idx),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(8, 10, 12, 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: () => _changeMonth(-1),
                    ),
                    Text(_teluguMonthTitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () => _changeMonth(1),
                    ),
                  ],
                ),
                DropdownButton<String>(
                  value: _selectedFilter,
                  items: const [
                    DropdownMenuItem(value: 'all', child: Text('అన్ని రోజులు')),
                    DropdownMenuItem(value: 'vehicle', child: Text('వాహన / గృహ')),
                    DropdownMenuItem(value: 'travel', child: Text('ప్రయాణం')),
                    DropdownMenuItem(value: 'gold', child: Text('బంగారం')),
                  ],
                  onChanged: (val) => setState(() => _selectedFilter = val ?? 'all'),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: weekDays.map((w) {
                final isSun = w == 'ఆది';
                return Expanded(
                  child: Center(
                    child: Text(
                      w,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isSun ? Colors.red.shade700 : Colors.brown.shade800,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 0.78,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
              ),
              itemCount: _daysInMonth + _firstWeekdayOffset,
              itemBuilder: (ctx, index) {
                if (index < _firstWeekdayOffset) return const SizedBox.shrink();
                final dayNum = index - _firstWeekdayOffset + 1;
                final currentDate = DateTime(_focusedMonth.year, _focusedMonth.month, dayNum);
                final pData = _repo.getDayPanchangam(currentDate);

                final eval = SubhaDinamEngine.evaluateDay(
                  userNakshatraIndex: activeProfile.nakshatra.index,
                  userRashiIndex: activeProfile.nakshatra.rashiIndex,
                  dayNakshatraIndex: pData['nakshatra_id'] as int,
                  dayMoonRashiIndex: pData['moon_rashi_id'] as int,
                );

                final goodForList = List<String>.from(pData['good_for'] ?? []);
                final bool matchesFilter = _selectedFilter == 'all' || goodForList.contains(_selectedFilter);
                final bool isHoliday = (pData['is_holiday'] ?? false) as bool;

                Color cellBg;
                if (!matchesFilter) {
                  cellBg = Colors.grey.shade200;
                } else if (eval.status == DayStatus.good) {
                  cellBg = const Color(0xFFC8E6C9);
                } else if (eval.status == DayStatus.avoid) {
                  cellBg = const Color(0xFFFFCDD2);
                } else {
                  cellBg = const Color(0xFFFFECB3);
                }

                return GestureDetector(
                  onTap: () => _openDayDetails(currentDate, pData, eval),
                  child: Container(
                    decoration: BoxDecoration(
                      color: cellBg,
                      borderRadius: BorderRadius.circular(8),
                      border: isHoliday
                          ? Border.all(color: Colors.red.shade700, width: 1.5)
                          : Border.all(color: Colors.black12),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$dayNum',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isHoliday ? Colors.red.shade800 : Colors.black87,
                          ),
                        ),
                        Text(
                          (pData['tithi_te'] ?? '') as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 9, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          if (_isBannerLoaded && _bannerAd != null)
            SizedBox(
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
        ],
      ),
    );
  }
}
