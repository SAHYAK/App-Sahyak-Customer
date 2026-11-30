import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/service_detail_screen.dart';

/// Hyperlocal Discovery Home Screen based on Urban Company Bento Grid + Thumbtack Estimator.
/// Pure 100% Crisp Light Mode.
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
      appBar: _buildHyperlocalAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchAndGuaranteeBar(),
            const SizedBox(height: 16),
            _buildSolarSubsidyCalculatorCard(),
            const SizedBox(height: 20),
            _buildSectionHeader(
              title: _isHindi ? 'सेवाएं चुनें' : 'Skilled Trade Services',
              subtitle: _isHindi ? 'निश्चित दरें, बिना छिपे शुल्क' : 'Fixed rate-cards, zero surge pricing',
            ),
            const SizedBox(height: 12),
            _buildServiceBentoGrid(context),
            const SizedBox(height: 20),
            _buildTrustAssuranceStrip(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildHyperlocalAppBar() {
    return AppBar(
      title: Row(
        children: [
          const Icon(Icons.location_on_rounded, color: AppTheme.primary, size: 20),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _isHindi ? 'विरार पश्चिम, मुंबई' : 'Virar West, Mumbai',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                    const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                  ],
                ),
                const Text(
                  '401303 · Gokul Township',
                  style: TextStyle(fontSize: 12, color: AppTheme.textMuted, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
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
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              children: [
                Text(
                  _isHindi ? 'अ (Hindi)' : 'EN (English)',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.primaryDark),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchAndGuaranteeBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: const Row(
        children: [
          Icon(Icons.search_rounded, color: AppTheme.textMuted),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Search "AC jet service", "Solar subsidy", "Plumber"...',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 13),
            ),
          ),
          Icon(Icons.mic_none_rounded, color: AppTheme.primary),
        ],
      ),
    );
  }

  Widget _buildSolarSubsidyCalculatorCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB), // Amber-50
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: const Color(0xFFFDE68A)), // Amber-200
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.solar_power_rounded, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PM Surya Ghar: Muft Bijli Yojana',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppTheme.textPrimary),
                    ),
                    Text(
                      'Direct Central Govt Subsidy up to ₹78,000',
                      style: TextStyle(fontSize: 12, color: AppTheme.primaryDark, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.verifiedGreenBg,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppTheme.verifiedGreen),
                ),
                child: const Text('Govt Verified', style: TextStyle(color: AppTheme.verifiedGreenDark, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Monthly Electricity Bill: ₹${_monthlyElectricBill.toInt()}',
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: AppTheme.textSecondary),
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppTheme.primary,
              thumbColor: AppTheme.primary,
              inactiveTrackColor: const Color(0xFFFDE68A),
              trackHeight: 4,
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
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricCol('Subsidy', '₹$_estimatedSubsidy', AppTheme.verifiedGreenDark),
                _buildMetricCol('Recommended', '${_estimatedSolarKw.toStringAsFixed(1)} kW', AppTheme.textPrimary),
                _buildMetricCol('Monthly Save', '₹${(_monthlyElectricBill * 0.85).toInt()}', AppTheme.primaryDark),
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
        Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: valueColor)),
      ],
    );
  }

  Widget _buildSectionHeader({required String title, required String subtitle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
        const SizedBox(height: 2),
        Text(subtitle, style: const TextStyle(fontSize: 13, color: AppTheme.textMuted)),
      ],
    );
  }

  Widget _buildServiceBentoGrid(BuildContext context) {
    return Column(
      children: [
        // Top Seasonal Hero Tile (Split AC Jet Wash)
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ServiceDetailScreen()),
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              border: Border.all(color: AppTheme.primary.withAlpha(80), width: 1.5),
              boxShadow: [
                BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 8, offset: const Offset(0, 2)),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(4)),
                        child: const Text('MOST POPULAR · SUMMER ESSENTIAL', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.primaryDark)),
                      ),
                      const SizedBox(height: 6),
                      const Text('Split AC Deep Jet Cleaning', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                      const SizedBox(height: 4),
                      const Text('200 PSI pressure wash · Anti-bacterial flush · ₹499', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.ac_unit_rounded, color: AppTheme.primaryDark, size: 28),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // 2x2 Bento Grid
        Row(
          children: [
            Expanded(child: _buildBentoCard('Rooftop Solar EPC', 'Tier-1 panels, 5-yr AMC', Icons.solar_power_outlined, 'From ₹1.2L')),
            const SizedBox(width: 12),
            Expanded(child: _buildBentoCard('Electrician & Panels', 'Short circuit, MCB, Wiring', Icons.bolt_rounded, 'From ₹299')),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildBentoCard('Plumbing & Pumps', 'Leakage, taps, pressure pump', Icons.water_drop_outlined, 'From ₹249')),
            const SizedBox(width: 12),
            Expanded(child: _buildBentoCard('Facility AMC', 'Society, Commercial Chillers', Icons.domain_rounded, 'Custom Quote')),
          ],
        ),
      ],
    );
  }

  Widget _buildBentoCard(String title, String subtitle, IconData icon, String price) {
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
          Icon(icon, color: AppTheme.primary, size: 24),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 8),
          Text(price, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.primaryDark)),
        ],
      ),
    );
  }

  Widget _buildTrustAssuranceStrip() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('The Sahyak Promise', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          _buildTrustItem(Icons.verified_user_rounded, 'Police & Identity Verified Technicians', 'Zero unverified independent freelancers.'),
          const SizedBox(height: 8),
          _buildTrustItem(Icons.replay_rounded, '30-Day Free Rework Guarantee', 'If you are unsatisfied, we fix it at zero extra charge.'),
          const SizedBox(height: 8),
          _buildTrustItem(Icons.lock_rounded, '4-Digit Customer Start OTP', 'Crew cannot start job or charge without your verbal OTP check-in.'),
        ],
      ),
    );
  }

  Widget _buildTrustItem(IconData icon, String title, String desc) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppTheme.verifiedGreen, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.textPrimary)),
              Text(desc, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
            ],
          ),
        ),
      ],
    );
  }
}
