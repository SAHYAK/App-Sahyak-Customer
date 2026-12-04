import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/services/device_intent_bridge.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/help_topics_screen.dart';
import 'package:sahyak_customer/ui/screens/invoice_detail_screen.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/phone_otp_gateway_screen.dart';
import 'package:sahyak_customer/ui/screens/support_warranty_screen.dart';
import 'package:sahyak_customer/ui/widgets/logged_out_prompt_view.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// User Profile Hub matching Chayan-Karo `Light_01_user_profile_hub.png` (guest state)
/// and clean profile hub with Account settings, GST Invoices & Help Center links when signed in.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  static const String _storeUrl =
      'https://play.google.com/store/apps/details?id=in.sahyak.sahyak_customer';
  static const String _shareMessage =
      'Book police-verified Plumbing, Electrician, Carpenter & Masonry specialists on Sahyak! Download the app: $_storeUrl';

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
              iconWidget: SahyakIcons.profileTab(active: true, size: 68),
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
                  SahyakIcons.homePin(size: 22),
                  'Manage Addresses',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageAddressesScreen())),
                ),
                _menuTile(
                  SahyakIcons.rateCard(size: 22),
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
                  const Icon(Icons.help_outline_rounded, color: AppTheme.primary, size: 22),
                  'Help Center & Safety',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpTopicsScreen())),
                ),
                _menuTile(
                  SahyakIcons.warranty30d(size: 22),
                  'Claim 30-Day Warranty',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportWarrantyScreen())),
                ),
                const SizedBox(height: 4),
                _buildShareAppCard(context),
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

  Widget _buildShareAppCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppTheme.cardDecoration(borderColor: AppTheme.border),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.share_rounded, size: 18, color: AppTheme.primaryDark),
              const SizedBox(width: 8),
              Text('Share Sahyak App', style: AppTheme.display(size: 14.5, weight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Help neighbours & family book verified Plumbing, Electrician, Carpenter & Masonry trades.',
            style: AppTheme.body(size: 11.5, color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    foregroundColor: AppTheme.verifiedGreenDark,
                    side: const BorderSide(color: AppTheme.verifiedGreen),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.chat_rounded, size: 16),
                  label: const Text('WhatsApp', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                  onPressed: () => DeviceIntentBridge.openWhatsAppWithFeedback(
                    context,
                    message: _shareMessage,
                    fallbackNotice: 'App share message copied for WhatsApp!',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.send_rounded, size: 16),
                  label: const Text('Share Link', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                  onPressed: () => DeviceIntentBridge.shareWithFallback(
                    context,
                    subject: 'Sahyak — Verified Home Trade App',
                    text: _shareMessage,
                    fallbackNotice: 'App download link copied!',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Center(
            child: TextButton.icon(
              icon: const Icon(Icons.link_rounded, size: 16, color: AppTheme.textSecondary),
              label: const Text('Copy Play Store Link', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
              onPressed: () async {
                await Clipboard.setData(const ClipboardData(text: _storeUrl));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Play Store link copied!')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuTile(Widget leadingIcon, String title, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: leadingIcon,
        title: Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
        trailing: const Icon(Icons.chevron_right_rounded, color: AppTheme.textMuted, size: 20),
        onTap: onTap,
      ),
    );
  }
}
