import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/electrician_service_screen.dart';
import 'package:sahyak_customer/ui/screens/plumbing_service_screen.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Contextual trade-desk entrypoints rendered inside CategoryServicesScreen.
class TradeDeskShortcut extends StatelessWidget {
  final String categoryId;

  const TradeDeskShortcut({super.key, required this.categoryId});

  ({String label, String subtitle, WidgetBuilder builder})? _deskFor(String id) {
    switch (id) {
      case 'plumbing':
        return (
          label: 'Plumbing & Pressure Pumps Desk',
          subtitle: 'Leak pinpointing, taps, mixer & tank care',
          builder: (_) => const PlumbingServiceScreen(),
        );
      case 'electrician':
        return (
          label: 'Electrician & Panels Rate Desk',
          subtitle: 'MCB swaps, 3-phase load check & rewiring',
          builder: (_) => const ElectricianServiceScreen(),
        );
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final desk = _deskFor(categoryId);
    if (desk == null) return const SizedBox.shrink();

    return GestureDetector(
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
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: categoryId == 'plumbing' ? const Color(0xFFEFF6FF) : const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: categoryId == 'plumbing' ? const Color(0xFFBFDBFE) : const Color(0xFFFDE68A),
                ),
              ),
              child: Center(child: SahyakIcons.forTrade(categoryId, size: 22)),
            ),
            const SizedBox(width: 12),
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
    );
  }
}
