import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/electrician_service_screen.dart';
import 'package:sahyak_customer/ui/screens/plumbing_service_screen.dart';
import 'package:sahyak_customer/ui/screens/service_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/solar_epc_detail_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Instant Service Search Screen.
/// Follows UI Anti-Chaos Protocol: clean results, scannable tokens, direct actions.
class SearchServicesScreen extends StatefulWidget {
  const SearchServicesScreen({super.key});

  @override
  State<SearchServicesScreen> createState() => _SearchServicesScreenState();
}

class _SearchServicesScreenState extends State<SearchServicesScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  final List<Map<String, dynamic>> _allServices = [
    {
      'title': 'Split AC Deep Jet Cleaning',
      'tokenLine': '200 PSI Pressure · Indoor & Outdoor',
      'price': '₹499',
      'image': 'assets/images/ac_service_hero.jpg',
      'rating': '4.86',
      'screen': const ServiceDetailScreen(),
    },
    {
      'title': 'Rooftop Solar EPC',
      'tokenLine': 'Tier-1 Mono PERC · PM Surya Ghar',
      'price': 'From ₹1.2L',
      'image': 'assets/images/solar_rooftop_hero.png',
      'rating': '4.95',
      'screen': const SolarEpcDetailScreen(),
    },
    {
      'title': 'MCB Replacement & Distribution',
      'tokenLine': 'Short circuit repair · Genuine MCB',
      'price': '₹299',
      'image': 'assets/images/electrician_service.jpg',
      'rating': '4.88',
      'screen': const ElectricianServiceScreen(),
    },
    {
      'title': 'Pressure Pump Installation & Service',
      'tokenLine': 'Impeller & pressure switch calibration',
      'price': '₹599',
      'image': 'assets/images/plumbing_service.jpg',
      'rating': '4.82',
      'screen': const PlumbingServiceScreen(),
    },
    {
      'title': 'Appliance Diagnostics & Repair',
      'tokenLine': 'Refrigerator, Washing Machine, Microwave',
      'price': '₹199',
      'image': 'assets/images/appliance_repair.jpg',
      'rating': '4.78',
      'screen': const ServiceDetailScreen(),
    },
  ];

  final List<String> _trendingTags = ['AC Jet Wash', 'Solar Subsidy', 'MCB Trip', 'Pressure Pump', 'Tap Leak'];

  List<Map<String, dynamic>> get _filteredServices {
    if (_query.trim().isEmpty) return _allServices;
    return _allServices.where((s) {
      final title = (s['title'] as String).toLowerCase();
      final token = (s['tokenLine'] as String).toLowerCase();
      return title.contains(_query.toLowerCase()) || token.contains(_query.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: AppTheme.surfaceMuted,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              children: [
                const Icon(Icons.search_rounded, color: AppTheme.textMuted, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    autofocus: true,
                    style: const TextStyle(fontSize: 13, color: AppTheme.textPrimary),
                    decoration: const InputDecoration(
                      hintText: 'Search "AC wash", "Solar", "MCB"...',
                      hintStyle: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                    onChanged: (val) => setState(() => _query = val),
                  ),
                ),
                if (_query.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      _controller.clear();
                      setState(() => _query = '');
                    },
                    child: const Icon(Icons.close_rounded, size: 16, color: AppTheme.textMuted),
                  ),
              ],
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_query.isEmpty) ...[
            const Text('Trending Searches', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.textMuted)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _trendingTags.map((tag) {
                return GestureDetector(
                  onTap: () {
                    _controller.text = tag;
                    setState(() => _query = tag);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Text(tag, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.textSecondary)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
          ],
          Text(
            _query.isEmpty ? 'All Services (${_filteredServices.length})' : 'Results for "$_query" (${_filteredServices.length})',
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 10),
          ..._filteredServices.map((svc) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => svc['screen'] as Widget),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Row(
                  children: [
                    AppImage(
                      assetPath: svc['image'] as String,
                      width: 58,
                      height: 58,
                      borderRadius: 8,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  svc['title'] as String,
                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                                decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                                child: Text('★ ${svc['rating']}', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.verifiedGreenDark)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            svc['tokenLine'] as String,
                            style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            svc['price'] as String,
                            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.primaryDark),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
