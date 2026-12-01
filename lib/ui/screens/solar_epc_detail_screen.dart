import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Rooftop Solar EPC Service Detail & Milestone Screen.
/// Follows UI Anti-Chaos Protocol: clean data cards, zero fluff, 1 primary action.
class SolarEpcDetailScreen extends ConsumerStatefulWidget {
  const SolarEpcDetailScreen({super.key});

  @override
  ConsumerState<SolarEpcDetailScreen> createState() => _SolarEpcDetailScreenState();
}

class _SolarEpcDetailScreenState extends ConsumerState<SolarEpcDetailScreen> {
  String _selectedCapacity = '3 kW On-Grid';

  final List<String> _capacities = ['2 kW (Small Home)', '3 kW (Standard)', '5 kW (Bungalow)', '10 kW (Society)'];

  int get _netPrice {
    switch (_selectedCapacity) {
      case '2 kW (Small Home)':
        return 70000; // 1.3L - 60k
      case '3 kW (Standard)':
        return 112000; // 1.9L - 78k
      case '5 kW (Bungalow)':
        return 212000; // 2.9L - 78k
      default:
        return 450000;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Rooftop Solar EPC')),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroImageCard(),
                const SizedBox(height: 14),
                _buildCapacitySelector(),
                const SizedBox(height: 14),
                _buildSpecsCard(),
                const SizedBox(height: 14),
                _buildMilestoneRoadmap(),
                const SizedBox(height: 14),
                _buildGovtSubsidyPill(),
                const SizedBox(height: 20),
              ],
            ),
          ),
          _buildFloatingSurveyDock(context),
        ],
      ),
    );
  }

  Widget _buildHeroImageCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppImage(
            assetPath: 'assets/images/solar_rooftop_hero.png',
            width: double.infinity,
            height: 160,
            borderRadius: AppTheme.cardRadius,
            hasBorder: false,
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                      child: const Text('PM Surya Ghar Eligible', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppTheme.verifiedGreenDark)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(4)),
                      child: const Text('25-Yr Performance Guarantee', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: AppTheme.primaryDark)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Turnkey On-Grid Rooftop Solar', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                const SizedBox(height: 4),
                const Text('Tier-1 DCR Mono PERC · Smart Inverter · Net-Metering Handover', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCapacitySelector() {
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
          const Text('Recommended System Size', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _capacities.map((cap) {
              final isSelected = _selectedCapacity == cap;
              return ChoiceChip(
                label: Text(cap),
                selected: isSelected,
                selectedColor: AppTheme.primaryLight,
                backgroundColor: AppTheme.surfaceMuted,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                labelStyle: TextStyle(
                  color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 11,
                ),
                onSelected: (_) => setState(() => _selectedCapacity = cap),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecsCard() {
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
          const Text('System Specifications', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          _buildSpecRow('Solar PV Modules', '550W Tier-1 Bifacial / Mono PERC'),
          _buildSpecRow('Solar Inverter', 'IP65 Grid-Tie Inverter with WiFi'),
          _buildSpecRow('Mounting Structure', 'Hot-Dip Galvanized GI (Wind tested 150 km/h)'),
          _buildSpecRow('Earthing & Lightning', 'Dual Chemical Earthing + ESE Arrester'),
          _buildSpecRow('Liaison & Approvals', 'Complete DISCOM Net-Metering Handover'),
        ],
      ),
    );
  }

  Widget _buildSpecRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_rounded, size: 14, color: AppTheme.verifiedGreen),
          const SizedBox(width: 6),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppTheme.textPrimary)),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary))),
        ],
      ),
    );
  }

  Widget _buildMilestoneRoadmap() {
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
          const Text('5-Stage Installation Roadmap', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          _buildMilestoneStep('1', 'Site Feasibility & 3D Shadow Analysis', 'Within 24 hours of booking'),
          _buildMilestoneStep('2', 'DISCOM Portal Registration & Sanction', 'Day 2 · Sanction letter received'),
          _buildMilestoneStep('3', 'Mounting Structure & Panel Installation', 'Day 3 · Tier-1 modules mounted'),
          _buildMilestoneStep('4', 'Electrical Cabling & Inverter Sync', 'Day 4 · Safety Megger testing'),
          _buildMilestoneStep('5', 'Net-Meter Handover & DBT Subsidy Credit', 'Day 5 · DISCOM inspection & DBT credit'),
        ],
      ),
    );
  }

  Widget _buildMilestoneStep(String num, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        children: [
          CircleAvatar(
            radius: 9,
            backgroundColor: AppTheme.primaryLight,
            child: Text(num, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.primaryDark)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11, color: AppTheme.textPrimary)),
                Text(subtitle, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGovtSubsidyPill() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: const Row(
        children: [
          Icon(Icons.account_balance_rounded, color: AppTheme.primaryDark, size: 20),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Direct DBT Bank Transfer', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.textPrimary)),
                Text('Govt subsidy up to ₹78,000 credited directly to your Aadhaar-linked bank account.', style: TextStyle(fontSize: 10, color: AppTheme.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingSurveyDock(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          border: const Border(top: BorderSide(color: AppTheme.border)),
          boxShadow: [
            BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 8, offset: const Offset(0, -2)),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('₹$_netPrice', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: AppTheme.textPrimary)),
                    const Text('Net cost after subsidy', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10, color: AppTheme.verifiedGreenDark, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(150, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                ),
                onPressed: () {
                  ref.read(customerSessionProvider.notifier).placeTradeBooking(
                        summary: 'Rooftop Solar EPC · $_selectedCapacity',
                        estimatedInr: 0,
                        proLabel: 'Solar EPC Surveyor',
                      );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Free Rooftop Survey saved to Bookings. Engineer will call in 2 hours.'),
                      backgroundColor: AppTheme.verifiedGreenDark,
                    ),
                  );
                },
                child: const Text('Book Free Survey'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
