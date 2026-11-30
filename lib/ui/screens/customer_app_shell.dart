import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/bookings_screen.dart';
import 'package:sahyak_customer/ui/screens/home_screen.dart';
import 'package:sahyak_customer/ui/screens/invoice_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/solar_subsidy_screen.dart';
import 'package:sahyak_customer/ui/screens/support_warranty_screen.dart';

/// Navigation Shell for Sahyak Customer App.
/// Pure 100% Crisp Light Mode with Material 3 bottom navigation.
class CustomerAppShell extends StatefulWidget {
  const CustomerAppShell({super.key});

  @override
  State<CustomerAppShell> createState() => _CustomerAppShellState();
}

class _CustomerAppShellState extends State<CustomerAppShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    BookingsScreen(),
    SolarSubsidyScreen(),
    _AccountTab(),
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
        child: NavigationBar(
          selectedIndex: _currentIndex,
          backgroundColor: AppTheme.surface,
          indicatorColor: AppTheme.primaryLight,
          elevation: 0,
          onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore_rounded, color: AppTheme.primaryDark),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long_rounded, color: AppTheme.primaryDark),
              label: 'Bookings',
            ),
            NavigationDestination(
              icon: Icon(Icons.solar_power_outlined),
              selectedIcon: Icon(Icons.solar_power_rounded, color: AppTheme.primaryDark),
              label: 'Solar',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded, color: AppTheme.primaryDark),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountTab extends StatelessWidget {
  const _AccountTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              border: Border.all(color: AppTheme.border),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.primaryLight,
                  radius: 22,
                  child: Icon(Icons.person_rounded, color: AppTheme.primaryDark, size: 24),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Rajesh Patil', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppTheme.textPrimary)),
                    SizedBox(height: 2),
                    Text('+91 98765 43210 · Virar West', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _buildItem(
            context,
            Icons.receipt_rounded,
            'Recent Invoices & GST Bills',
            () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const InvoiceDetailScreen(
                  bookingTitle: 'Split AC Deep Jet Cleaning (1x)',
                  invoiceNumber: 'INV-2026-89021',
                  date: '28 Nov 2026',
                  baseAmount: 499,
                  taxes: 49,
                  technicianName: 'Ramesh Sharma',
                  isWarrantyActive: true,
                ),
              ),
            ),
          ),
          _buildItem(
            context,
            Icons.location_on_outlined,
            'Saved Addresses',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ManageAddressesScreen()),
            ),
          ),
          _buildItem(
            context,
            Icons.verified_user_outlined,
            'Customer Support & 30-Day Warranty',
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SupportWarrantyScreen()),
            ),
          ),
          _buildItem(
            context,
            Icons.translate_rounded,
            'App Language (English / हिंदी)',
            () => _showLanguageSheet(context),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primary, size: 20),
        title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted, size: 18),
        onTap: onTap,
      ),
    );
  }

  void _showLanguageSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Select Language', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.check_circle_rounded, color: AppTheme.primary),
                title: const Text('English', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                onTap: () => Navigator.pop(ctx),
              ),
              ListTile(
                leading: const Icon(Icons.radio_button_unchecked, color: AppTheme.textMuted),
                title: const Text('हिंदी (Hindi)', style: TextStyle(fontSize: 14)),
                onTap: () => Navigator.pop(ctx),
              ),
            ],
          ),
        );
      },
    );
  }
}
