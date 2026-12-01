import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/electrician_service_screen.dart';
import 'package:sahyak_customer/ui/screens/facility_amc_screen.dart';
import 'package:sahyak_customer/ui/screens/plumbing_service_screen.dart';
import 'package:sahyak_customer/ui/screens/solar_epc_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/solar_subsidy_screen.dart';

/// Contextual trade-desk entrypoints rendered inside CategoryServicesScreen.
class TradeDeskShortcut extends StatelessWidget {
  final String categoryId;

  const TradeDeskShortcut({super.key, required this.categoryId});

  ({String label, String subtitle, WidgetBuilder builder})? _deskFor(String id) {
    switch (id) {
      case 'electrician':
        return (
          label: 'Electrician & Panels Rate Desk',
          subtitle: 'MCB swaps, 3-phase load check & rewiring',
          builder: (_) => const ElectricianServiceScreen(),
        );
      case 'solar_epc':
        return (
          label: 'PM Surya Ghar Subsidy Calculator',
          subtitle: 'Check ₹78k DBT & turnkey EPC kits',
          builder: (_) => const SolarSubsidyScreen(),
        );
      case 'ac_service':
        return (
          label: 'Society & Commercial Chiller AMC',
          subtitle: 'Factory & RWA preventive contracts',
          builder: (_) => const FacilityAmcScreen(),
        );
      case 'cleaning':
        return (
          label: 'Plumbing & Overhead Tank Care',
          subtitle: 'Pressure pumps, leakages & tank wash',
          builder: (_) => const PlumbingServiceScreen(),
        );
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final desk = _deskFor(categoryId);
    if (desk == null) return const SizedBox.shrink();

    return Column(
      children: [
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: desk.builder)),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              children: [
                const Icon(Icons.bolt_outlined, color: AppTheme.primaryDark, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(desk.label, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                      Text(desk.subtitle, style: const TextStyle(fontSize: 11.5, color: AppTheme.textSecondary)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
              ],
            ),
          ),
        ),
        if (categoryId == 'solar_epc') ...[
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SolarEpcDetailScreen())),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.border),
              ),
              child: const Row(
                children: [
                  Icon(Icons.engineering_outlined, color: AppTheme.verifiedGreenDark, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Compare 2 kW – 10 kW Solar EPC Kits',
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
