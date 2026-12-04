import 'package:flutter/material.dart';
import 'package:sahyak_customer/domain/catalog_data_categories_b.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/category_services_screen.dart';
import 'package:sahyak_customer/ui/screens/electrician_service_screen.dart';
import 'package:sahyak_customer/ui/screens/plumbing_service_screen.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Quick-launch strip exposing Sahyak's 4 Prime Trade desks directly from Home.
class ProTradeDesksStrip extends StatelessWidget {
  const ProTradeDesksStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final desks = [
      (
        title: 'Plumbing & Pumps',
        badge: 'Leak & Booster',
        icon: SahyakIcons.plumbing(size: 20),
        builder: () => const PlumbingServiceScreen(),
      ),
      (
        title: 'Electrician Pro',
        badge: 'MCB & Wiring',
        icon: SahyakIcons.electrician(size: 20),
        builder: () => const ElectricianServiceScreen(),
      ),
      (
        title: 'Carpenter & Locks',
        badge: 'Doors & Hinges',
        icon: SahyakIcons.carpenter(size: 20),
        builder: () => CategoryServicesScreen(category: kAllCategories[2]),
      ),
      (
        title: 'Masonry & Tiling',
        badge: 'Tiles & Seal',
        icon: SahyakIcons.masonry(size: 20),
        builder: () => CategoryServicesScreen(category: kAllCategories[3]),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Prime Trade Desks',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: desks.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, idx) {
              final d = desks[idx];
              return GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => d.builder())),
                child: Container(
                  width: 152,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          d.icon,
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              d.badge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppTheme.verifiedGreenDark),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        d.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.textPrimary),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
