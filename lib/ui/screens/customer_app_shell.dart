import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/bookings_screen.dart';
import 'package:sahyak_customer/ui/screens/home_screen.dart';
import 'package:sahyak_customer/ui/screens/profile_screen.dart';
import 'package:sahyak_customer/ui/screens/referral_rewards_screen.dart';
import 'package:sahyak_customer/ui/screens/sahyak_sathi_screen.dart';

/// 5-Tab Bottom Navigation Shell cloned directly from Chayan-Karo:
/// [Sahyak Sathi] [Bookings] [Sahyak Center Logo] [Referral] [Profile]
class CustomerAppShell extends StatefulWidget {
  const CustomerAppShell({super.key});

  @override
  State<CustomerAppShell> createState() => _CustomerAppShellState();
}

class _CustomerAppShellState extends State<CustomerAppShell> {
  int _currentIndex = 2; // Center Home tab active by default, matching Chayan-Karo

  final List<Widget> _screens = const [
    SahyakSathiScreen(),
    BookingsScreen(),
    HomeScreen(),
    ReferralRewardsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppTheme.surface,
          border: Border(top: BorderSide(color: AppTheme.border, width: 1)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                _buildNavItem(0, Icons.groups_outlined, Icons.groups_rounded, 'Sahyak Sathi'),
                _buildNavItem(1, Icons.confirmation_number_outlined, Icons.confirmation_number_rounded, 'Bookings'),
                _buildCenterBrandNavItem(2),
                _buildNavItem(3, Icons.person_add_alt_1_outlined, Icons.person_add_alt_1_rounded, 'Referral'),
                _buildNavItem(4, Icons.account_circle_outlined, Icons.account_circle_rounded, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, IconData selectedIcon, String label) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _currentIndex = index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: isSelected ? AppTheme.primary : AppTheme.textPrimary,
              size: 23,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? AppTheme.primary : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterBrandNavItem(int index) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _currentIndex = index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primary : AppTheme.textMuted.withAlpha(60),
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Icon(Icons.handyman_rounded, color: Colors.white, size: 17),
            ),
            const SizedBox(height: 3),
            Text(
              'Sahyak',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                color: isSelected ? AppTheme.primary : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
