import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/screens/bookings_screen.dart';
import 'package:sahyak_customer/ui/screens/home_screen.dart';
import 'package:sahyak_customer/ui/screens/profile_screen.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// 3-Tab Bottom Navigation Shell:
/// [Sahyak] -> [Bookings] -> [Profile]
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
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 140),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: _screens[_currentIndex],
        ),
      ),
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
                _buildNavItem(0, (active) => SahyakIcons.sahyakTab(active: active, size: 22), 'Sahyak'),
                _buildNavItem(1, (active) => SahyakIcons.bookingsTab(active: active, size: 22), 'Bookings'),
                _buildNavItem(2, (active) => SahyakIcons.profileTab(active: active, size: 22), 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, Widget Function(bool active) iconBuilder, String label) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: Pressable(
        scale: 0.94,
        child: InkWell(
          onTap: () {
            if (_currentIndex == index) return;
            SahyakFeel.tapSelect();
            setState(() => _currentIndex = index);
          },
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
              child: iconBuilder(isSelected),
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
      ),
    );
  }
}
