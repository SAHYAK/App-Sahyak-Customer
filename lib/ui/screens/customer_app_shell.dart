import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/bookings_screen.dart';
import 'package:sahyak_customer/ui/screens/home_screen.dart';
import 'package:sahyak_customer/ui/screens/profile_screen.dart';
import 'package:sahyak_customer/ui/screens/referral_rewards_screen.dart';
import 'package:sahyak_customer/ui/screens/sahyak_sathi_screen.dart';

/// 5-Tab Bottom Navigation Shell:
/// [Sahyak] -> [Bookings] -> [Sahyak Sathi] -> [Referral] -> [Profile]
class CustomerAppShell extends StatefulWidget {
  const CustomerAppShell({super.key});

  @override
  State<CustomerAppShell> createState() => _CustomerAppShellState();
}

class _CustomerAppShellState extends State<CustomerAppShell> {
  int _currentIndex = 0; // Launch directly on Home tab (far-left ergonomic anchor).

  final List<Widget> _screens = const [
    HomeScreen(),
    BookingsScreen(),
    SahyakSathiScreen(),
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
          boxShadow: [
            BoxShadow(color: Color(0x0A0F172A), blurRadius: 12, offset: Offset(0, -3)),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 66,
            child: Row(
              children: [
                _buildNavItem(0, Icons.home_outlined, Icons.home_rounded, 'Sahyak'),
                _buildNavItem(1, Icons.confirmation_number_outlined, Icons.confirmation_number_rounded, 'Bookings'),
                _buildNavItem(2, Icons.groups_outlined, Icons.groups_rounded, 'Sahyak Sathi'),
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
            AnimatedContainer(
              duration: const Duration(milliseconds: AppMotion.fastMs),
              curve: AppMotion.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryLight.withAlpha(110) : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isSelected ? selectedIcon : icon,
                color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
                size: 22,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
