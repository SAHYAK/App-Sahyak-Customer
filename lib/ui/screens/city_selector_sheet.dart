import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// City & Pincode Selector Sheet.
/// Follows UI Anti-Chaos Protocol: clean choices, zero fluff, direct action.
class CitySelectorSheet extends StatelessWidget {
  final String currentCity;
  final void Function(String city, String pincode) onCitySelected;

  const CitySelectorSheet({
    super.key,
    required this.currentCity,
    required this.onCitySelected,
  });

  static Future<void> show(
    BuildContext context, {
    required String currentCity,
    required void Function(String city, String pincode) onCitySelected,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => CitySelectorSheet(
        currentCity: currentCity,
        onCitySelected: onCitySelected,
      ),
    );
  }

  static const List<Map<String, String>> cities = [
    {
      'name': 'Virar West, Mumbai',
      'pincode': '401303',
      'state': 'Maharashtra',
      'status': 'Partner Hub Active',
    },
    {
      'name': 'Agra Central',
      'pincode': '282001',
      'state': 'Uttar Pradesh',
      'status': 'Partner Hub Active',
    },
    {
      'name': 'Vapi Industrial Belt',
      'pincode': '396195',
      'state': 'Gujarat',
      'status': 'Partner Hub Active',
    },
    {
      'name': 'Nandurbar City',
      'pincode': '425412',
      'state': 'Maharashtra',
      'status': 'Partner Hub Active',
    },
    {
      'name': 'Lucknow Gomti Nagar',
      'pincode': '226016',
      'state': 'Uttar Pradesh',
      'status': 'Partner Hub Active',
    },
    {
      'name': 'Ahmedabad Shivalik',
      'pincode': '380015',
      'state': 'Gujarat',
      'status': 'Partner Hub Active',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(color: AppTheme.border, borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const Text('Select Your City', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppTheme.textPrimary)),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.62,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: cities.map((c) {
              final isSelected = currentCity.contains(c['pincode']!);
              return Pressable(
                scale: 0.975,
                child: GestureDetector(
                  onTap: () {
                    SahyakFeel.locationLocked();
                    onCitySelected(c['name']!, c['pincode']!);
                    Navigator.pop(context);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: AppMotion.fastMs),
                    curve: AppMotion.easeOut,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.primaryLight : AppTheme.surfaceMuted,
                      borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                      border: Border.all(color: isSelected ? AppTheme.primary : AppTheme.border),
                    ),
                  child: Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: AppTheme.primarySoft,
                          borderRadius: BorderRadius.circular(9),
                          border: Border.all(color: AppTheme.primaryBorder),
                        ),
                        child: Center(child: SahyakIcons.partnerCity(size: 24)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c['name']!, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: isSelected ? AppTheme.primaryDark : AppTheme.textPrimary)),
                            Text('${c['pincode']} · ${c['state']} · ${c['status']}', style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                          ],
                        ),
                      ),
                      if (isSelected) Icon(Icons.check_circle_rounded, color: AppTheme.primaryDark, size: 18),
                    ],
                  ),
                ),
                ),
              );
            }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
