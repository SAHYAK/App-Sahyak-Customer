import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/service_detail_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Hyperlocal Discovery Home Screen with Urban Company-grade photographic visuals.
/// Follows UI Anti-Chaos Protocol: token lines, zero subtext virus, 1 primary action.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _monthlyElectricBill = 3500;
  bool _isHindi = false;

  int get _estimatedSubsidy => 78000;
  double get _estimatedSolarKw => (_monthlyElectricBill / 1200).clamp(2.0, 5.0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: _buildPristineAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 14),
            _buildSeasonalHeroBanner(context),
            const SizedBox(height: 14),
            _buildSolarSubsidyCard(),
            const SizedBox(height: 18),
            _buildSectionTitle(_isHindi ? 'लोकप्रिय सेवाएं' : 'Trending Trades'),
            const SizedBox(height: 10),
            _buildServiceBentoGrid(),
            const SizedBox(height: 18),
            _buildTrustTokenStrip(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildPristineAppBar() {
    return AppBar(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.location_on_rounded, color: AppTheme.primary, size: 18),
          const SizedBox(width: 6),
          Text(
            _isHindi ? 'विरार पश्चिम (401303)' : 'Virar West (401303)',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
        ],
      ),
      actions: [
        GestureDetector(
          onTap: () => setState(() => _isHindi = !_isHindi),
          child: Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.surfaceMuted,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.border),
            ),
            child: Text(
              _isHindi ? 'English' : 'हिंदी',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.primaryDark),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: const Row(
        children: [
          Icon(Icons.search_rounded, color: AppTheme.textMuted, size: 20),
          SizedBox(width: 8),
          Expanded(
            child: Text('Search services or subsidy', style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
          ),
          Icon(Icons.mic_none_rounded, color: AppTheme.primary, size: 20),
        ],
      ),
    );
  }

  Widget _buildSeasonalHeroBanner(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ServiceDetailScreen()),
      ),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(color: AppTheme.primary.withAlpha(90), width: 1.5),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(6), blurRadius: 6, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(4)),
                    child: const Text('SUMMER HERO', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.primaryDark)),
                  ),
                  const SizedBox(height: 6),
                  const Text('Split AC Deep Jet Cleaning', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                  const SizedBox(height: 4),
                  const Text('200 PSI Jet · Coil Jacket · 45 mins', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('₹499', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppTheme.textPrimary)),
                      const SizedBox(width: 6),
                      const Text('₹699', style: TextStyle(fontSize: 12, color: AppTheme.textMuted, decoration: TextDecoration.lineThrough)),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                        child: const Text('28% OFF', style: TextStyle(color: AppTheme.verifiedGreenDark, fontSize: 9, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const AppImage(
              assetPath: 'assets/images/ac_service_hero.jpg',
              width: 88,
              height: 88,
              borderRadius: 12,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSolarSubsidyCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppImage(
                assetPath: 'assets/images/solar_rooftop_hero.png',
                width: 38,
                height: 38,
                borderRadius: 8,
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('PM Surya Ghar Subsidy', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
                    Text('Govt Subsidy up to ₹78,000', style: TextStyle(fontSize: 11, color: AppTheme.primaryDark, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppTheme.verifiedGreenBg,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppTheme.verifiedGreen),
                ),
                child: const Text('Govt Verified', style: TextStyle(color: AppTheme.verifiedGreenDark, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Monthly Electric Bill', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.textSecondary)),
              Text('₹${_monthlyElectricBill.toInt()}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.primaryDark)),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppTheme.primary,
              thumbColor: AppTheme.primary,
              inactiveTrackColor: const Color(0xFFFDE68A),
              trackHeight: 3,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            ),
            child: Slider(
              value: _monthlyElectricBill,
              min: 1500,
              max: 10000,
              divisions: 17,
              onChanged: (val) => setState(() => _monthlyElectricBill = val),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricCol('Subsidy', '₹$_estimatedSubsidy', AppTheme.verifiedGreenDark),
                _buildMetricCol('System Size', '${_estimatedSolarKw.toStringAsFixed(1)} kW', AppTheme.textPrimary),
                _buildMetricCol('Estimated Save', '₹${(_monthlyElectricBill * 0.85).toInt()}/mo', AppTheme.primaryDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCol(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: valueColor)),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
    );
  }

  Widget _buildServiceBentoGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildPhotographicCard(
                'Rooftop Solar EPC',
                'Tier-1 Mono · 5-Yr AMC',
                'assets/images/solar_rooftop_hero.png',
                'From ₹1.2L',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildPhotographicCard(
                'Electrician & Panels',
                'MCB · Wiring · Switchgear',
                'assets/images/electrician_service.jpg',
                'From ₹299',
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildPhotographicCard(
                'Plumbing & Pumps',
                'Pressure Pumps · Fittings',
                'assets/images/plumbing_service.jpg',
                'From ₹249',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildPhotographicCard(
                'Facility AMC',
                'Commercial Chillers · Society',
                'assets/images/facility_chiller.jpg',
                'Custom Quote',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPhotographicCard(String title, String tokenLine, String imagePath, String price) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppImage(assetPath: imagePath, width: double.infinity, height: 72, borderRadius: 8),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 2),
          Text(tokenLine, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 6),
          Text(price, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12, color: AppTheme.primaryDark)),
        ],
      ),
    );
  }

  Widget _buildTrustTokenStrip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _TrustToken(icon: Icons.verified_user_rounded, label: 'Police Verified'),
          _TrustToken(icon: Icons.replay_rounded, label: '30-Day Guarantee'),
          _TrustToken(icon: Icons.pin_rounded, label: 'Customer OTP'),
        ],
      ),
    );
  }
}

class _TrustToken extends StatelessWidget {
  final IconData icon;
  final String label;
  const _TrustToken({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppTheme.verifiedGreen, size: 16),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
      ],
    );
  }
}
