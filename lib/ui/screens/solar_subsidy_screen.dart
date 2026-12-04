import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// PM Surya Ghar Solar Subsidy Screen with rich photographic rooftop visuals.
/// Follows UI Anti-Chaos Protocol: clean data cards, zero fluff, 1 primary action.
class SolarSubsidyScreen extends ConsumerStatefulWidget {
  const SolarSubsidyScreen({super.key});

  @override
  ConsumerState<SolarSubsidyScreen> createState() => _SolarSubsidyScreenState();
}

class _SolarSubsidyScreenState extends ConsumerState<SolarSubsidyScreen> {
  double _rooftopArea = 350; // sq ft

  double get _solarCapacityKw => (_rooftopArea / 100).clamp(1.0, 10.0);
  int get _govtSubsidy {
    if (_solarCapacityKw < 2.0) return 30000;
    if (_solarCapacityKw < 3.0) return 60000;
    return 78000; // max subsidy
  }

  int get _grossCost => (_solarCapacityKw * 60000).toInt();
  int get _netCost => _grossCost - _govtSubsidy;
  int get _annualSavings => (_solarCapacityKw * 1440 * 8.5).toInt();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('PM Surya Ghar Subsidy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildVisualHeader(),
            const SizedBox(height: 14),
            _buildAreaSliderCard(),
            const SizedBox(height: 14),
            _buildMetricsGrid(),
            const SizedBox(height: 14),
            _buildCostBreakdownCard(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref.read(customerSessionProvider.notifier).placeTradeBooking(
                      summary: 'PM Surya Ghar ${_solarCapacityKw.toStringAsFixed(1)} kW Rooftop Survey (₹$_govtSubsidy Subsidy)',
                      estimatedInr: 0,
                      proLabel: 'Solar EPC Surveyor',
                    );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Site survey saved to Bookings. Engineer will call within 4 hours.'),
                    backgroundColor: AppTheme.verifiedGreenDark,
                  ),
                );
              },
              child: const Text('Request Site Survey'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildVisualHeader() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primarySoft,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.primaryBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppImage(
            assetPath: 'assets/images/solar_rooftop_hero.png',
            width: double.infinity,
            height: 140,
            borderRadius: AppTheme.cardRadius,
            hasBorder: false,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(Icons.solar_power_rounded, color: AppTheme.primaryDark, size: 22),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Direct DBT Bank Transfer', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.textPrimary)),
                      Text('Subsidy credited within 30 days of net-meter install', style: TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAreaSliderCard() {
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
          Row(
            children: [
              const Expanded(
                child: Text('Shadow-Free Rooftop Area', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
              ),
              const SizedBox(width: 8),
              Text('${_rooftopArea.toInt()} sq ft', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.primaryDark)),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppTheme.primary,
              thumbColor: AppTheme.primary,
              inactiveTrackColor: AppTheme.primaryBorder,
              trackHeight: 3,
            ),
            child: Slider(
              value: _rooftopArea,
              min: 150,
              max: 800,
              divisions: 13,
              onChanged: (val) => setState(() => _rooftopArea = val),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return Row(
      children: [
        Expanded(
          child: _buildMetricTile('System Size', '${_solarCapacityKw.toStringAsFixed(1)} kW', Icons.flash_on_rounded, AppTheme.textPrimary),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildMetricTile('Govt Subsidy', '₹$_govtSubsidy', Icons.account_balance_rounded, AppTheme.verifiedGreenDark),
        ),
      ],
    );
  }

  Widget _buildMetricTile(String label, String value, IconData icon, Color color) {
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
          Icon(icon, size: 18, color: color),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          const SizedBox(height: 2),
          Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: color)),
        ],
      ),
    );
  }

  Widget _buildCostBreakdownCard() {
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
          const Text('Investment & Returns', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          _buildRow('Gross Turnkey EPC Cost', '₹$_grossCost'),
          _buildRow('PM Surya Ghar Subsidy (DBT)', '- ₹$_govtSubsidy', isHighlight: true),
          const Divider(height: 12, color: AppTheme.border),
          _buildRow('Your Net Investment', '₹$_netCost', isBold: true),
          const SizedBox(height: 4),
          _buildRow('Estimated Annual Bill Savings', '₹$_annualSavings / yr'),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isHighlight = false, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.normal,
                color: isHighlight ? AppTheme.verifiedGreenDark : AppTheme.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
              color: isHighlight ? AppTheme.verifiedGreenDark : (isBold ? AppTheme.primaryDark : AppTheme.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
