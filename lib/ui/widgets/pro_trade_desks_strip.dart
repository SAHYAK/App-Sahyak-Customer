import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/electrician_service_screen.dart';
import 'package:sahyak_customer/ui/screens/facility_amc_screen.dart';
import 'package:sahyak_customer/ui/screens/plumbing_service_screen.dart';
import 'package:sahyak_customer/ui/screens/solar_epc_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/solar_subsidy_screen.dart';

/// Quick-launch strip exposing all specialized Sahyak Pro & Trade screens cleanly from Home.
class ProTradeDesksStrip extends StatelessWidget {
  const ProTradeDesksStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final desks = [
      (
        title: 'PM Surya Subsidy',
        badge: '₹78k DBT',
        icon: Icons.solar_power_outlined,
        builder: () => const SolarSubsidyScreen(),
      ),
      (
        title: 'Solar EPC Kit',
        badge: '2-10 kW',
        icon: Icons.bolt_outlined,
        builder: () => const SolarEpcDetailScreen(),
      ),
      (
        title: 'Electrician Pro',
        badge: 'MCB & 3-Ph',
        icon: Icons.electrical_services_outlined,
        builder: () => const ElectricianServiceScreen(),
      ),
      (
        title: 'Plumbing & Pumps',
        badge: 'Leak & Booster',
        icon: Icons.water_drop_outlined,
        builder: () => const PlumbingServiceScreen(),
      ),
      (
        title: 'Factory & RWA AMC',
        badge: 'Chiller / HT',
        icon: Icons.precision_manufacturing_outlined,
        builder: () => const FacilityAmcScreen(),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Specialized Trade & Solar Desks',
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
                  width: 136,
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
                          Icon(d.icon, size: 18, color: AppTheme.primaryDark),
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
