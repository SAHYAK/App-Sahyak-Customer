import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';

/// Facility AMC & Commercial HVAC Screen for Societies & Enterprises.
/// Follows UI Anti-Chaos Protocol: clean data cards, zero fluff, 1 primary action.
class FacilityAmcScreen extends ConsumerWidget {
  const FacilityAmcScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Facility & Society AMC')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroBanner(),
            const SizedBox(height: 14),
            _buildTierCard(
              title: 'Society Water Booster & Hydro-Pneumatic AMC',
              subtitle: '12 Monthly Inspections · Pressure Tank Nitrogen Recharge · 2-Hour Emergency Breakdown SLA',
              price: '₹18,000 / year',
              badge: 'Most Popular for RWAs',
            ),
            const SizedBox(height: 12),
            _buildTierCard(
              title: 'Commercial HVAC Chiller & VRV AMC',
              subtitle: 'Quarterly Eddy Current Testing · Oil Acid Analysis · LOTO Safety CMMS Digital Signoff',
              price: 'From ₹65,000 / year',
              badge: 'Industrial Standard',
            ),
            const SizedBox(height: 12),
            _buildTierCard(
              title: 'LT Distribution & APFC Capacitor Panel AMC',
              subtitle: 'FLIR Thermal Imaging · Contact Resistance Megger Check · Harmonic Mitigation',
              price: '₹42,000 / year',
              badge: 'Fire Safety Compliant',
            ),
            const SizedBox(height: 16),
            _buildSafetyComplianceStrip(),
            const SizedBox(height: 20),
            Pressable(
              child: ElevatedButton(
                onPressed: () {
                  SahyakFeel.bookingSaved();
                  ref.read(customerSessionProvider.notifier).placeTradeBooking(
                        summary: 'Facility & Society Commercial AMC Inspection',
                        estimatedInr: 0,
                        proLabel: 'Commercial CMMS Lead',
                      );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('AMC inspection saved to Bookings. Commercial Engineer will visit tomorrow.'),
                      backgroundColor: AppTheme.verifiedGreenDark,
                    ),
                  );
                },
                child: const Text('Book Site Inspection'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroBanner() {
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
            assetPath: 'assets/images/facility_chiller.jpg',
            width: double.infinity,
            height: 150,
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
                      child: const Text('2-Hour Emergency SLA', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.verifiedGreenDark)),
                    ),
                    Text('ISO 9001 Compliant', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppTheme.primaryDark)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Society & Factory Preventive Maintenance', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                const SizedBox(height: 2),
                const Text('Quarterly Audits · LOTO CMMS · 2-Hr SLA', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTierCard({
    required String title,
    required String subtitle,
    required String price,
    required String badge,
  }) {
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
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(4)),
                  child: Text(badge, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppTheme.primaryDark)),
                ),
              ),
              const SizedBox(width: 8),
              Text(price, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.primaryDark)),
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
        ],
      ),
    );
  }

  Widget _buildSafetyComplianceStrip() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surfaceMuted,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Safety & Governance Protocol', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppTheme.textPrimary)),
          SizedBox(height: 4),
          Text('• Strict Lockout / Tagout (LOTO) energy isolation\n• FLIR infrared thermal inspection report for insurance audit\n• Digital supervisor signoff on every service visit', style: TextStyle(fontSize: 10, color: AppTheme.textSecondary, height: 1.4)),
        ],
      ),
    );
  }
}
