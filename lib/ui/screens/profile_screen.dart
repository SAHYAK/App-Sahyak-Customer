import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/help_topics_screen.dart';
import 'package:sahyak_customer/ui/screens/invoice_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/phone_otp_gateway_screen.dart';
import 'package:sahyak_customer/ui/screens/support_warranty_screen.dart';
import 'package:sahyak_customer/ui/screens/wallet_coin_screen.dart';
import 'package:sahyak_customer/ui/widgets/logged_out_prompt_view.dart';

/// User Profile Hub matching Chayan-Karo `Light_01_user_profile_hub.png` (guest state)
/// and clean profile hub with Account settings, Help Center & Wallet links when signed in.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(customerSessionProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        centerTitle: true,
        title: Text('Profile', style: AppTheme.display(size: 18, weight: FontWeight.w800)),
      ),
      body: !session.isLoggedIn
          ? LoggedOutPromptView(
              icon: Icons.account_circle_outlined,
              subtitle: 'Manage profile, addresses, and bookings.',
              onLoginTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PhoneOtpGatewayScreen()),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: AppTheme.cardDecoration(borderColor: AppTheme.borderStrong),
                  child: Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: AppTheme.primarySoft,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppTheme.primary, width: 1.5),
                        ),
                        child: Center(
                          child: Text(
                            session.customerName
                                .split(' ')
                                .where((w) => w.isNotEmpty)
                                .take(2)
                                .map((w) => w[0].toUpperCase())
                                .join(),
                            style: AppTheme.display(size: 18, weight: FontWeight.w800, color: AppTheme.primaryDark),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              session.customerName,
                              style: AppTheme.display(size: 16.5, weight: FontWeight.w800),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${session.phoneNumber} · ${session.locationLabel}',
                              style: AppTheme.body(size: 12, color: AppTheme.textMuted),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _menuTile(
                  Icons.location_on_outlined,
                  'Manage Addresses',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageAddressesScreen())),
                ),
                _menuTile(
                  Icons.account_balance_wallet_outlined,
                  'Payment & Sahyak Coin (₹${session.walletCoins})',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WalletCoinScreen())),
                ),
                _menuTile(
                  Icons.receipt_long_outlined,
                  'My GST Invoices',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const InvoiceDetailScreen(
                        bookingTitle: 'Concealed Pipe Leak & Tap Swap',
                        invoiceNumber: 'INV-2026-89021',
                        date: '04 Dec 2026',
                        baseAmount: 634,
                        taxes: 114,
                        technicianName: 'Ramesh Sharma',
                        isWarrantyActive: true,
                      ),
                    ),
                  ),
                ),
                _menuTile(
                  Icons.help_outline_rounded,
                  'Help Center & Safety',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpTopicsScreen())),
                ),
                _menuTile(
                  Icons.verified_user_outlined,
                  'Claim 30-Day Warranty',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportWarrantyScreen())),
                ),
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(46),
                    foregroundColor: AppTheme.errorRed,
                    side: const BorderSide(color: AppTheme.errorRed),
                  ),
                  icon: const Icon(Icons.logout_rounded, size: 18),
                  label: const Text('Log Out'),
                  onPressed: () => ref.read(customerSessionProvider.notifier).logout(),
                ),
              ],
            ),
    );
  }

  Widget _menuTile(IconData icon, String title, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primary, size: 22),
        title: Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
        trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted, size: 20),
        onTap: onTap,
      ),
    );
  }
}
