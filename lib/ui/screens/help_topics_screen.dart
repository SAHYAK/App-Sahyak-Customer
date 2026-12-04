import 'package:flutter/material.dart';
import 'package:sahyak_customer/services/device_intent_bridge.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/support_warranty_screen.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Help & Safety Accordion Center cloned from Chayan-Karo `store_screen_06.png` & `store_screen_07.png`.
class HelpTopicsScreen extends StatefulWidget {
  const HelpTopicsScreen({super.key});

  @override
  State<HelpTopicsScreen> createState() => _HelpTopicsScreenState();
}

class _HelpTopicsScreenState extends State<HelpTopicsScreen> {
  int _expandedIndex = 3; // "Sahyak Safety" expanded by default like Chayan-Karo store_screen_06

  final List<Map<String, String>> _topics = const [
    {
      'title': 'Account',
      'body': 'Manage your verified +91 phone number, saved service addresses, and notification preferences anytime from the Profile tab.',
    },
    {
      'title': 'Getting started with Sahyak',
      'body': 'Pick a trade category, add transparent fixed-rate items to cart, choose a preferred date & time window, and share your 4-digit Start OTP when the partner arrives.',
    },
    {
      'title': 'Payment Options',
      'body': 'Pay after service completion via UPI QR or cash, or pay online upfront with an instant GST invoice.',
    },
    {
      'title': 'Sahyak Safety',
      'body': 'Police-verified specialists, 4-digit Start OTP, and ₹10,000 service protection cover.',
    },
    {
      'title': 'Claim Warranty',
      'body': 'All standard plumbing, electrical, carpentry & masonry jobs include a 30-day free rework guarantee with ₹10,000 service protection.',
    },
  ];

  Widget _topicIcon(int idx) {
    switch (idx) {
      case 0:
        return SahyakIcons.accountTopic(size: 24);
      case 1:
        return SahyakIcons.gettingStarted(size: 24);
      case 2:
        return SahyakIcons.paymentWallet(size: 24);
      case 3:
        return SahyakIcons.shSafe(size: 22);
      case 4:
      default:
        return SahyakIcons.freeReworkShield(size: 22);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        centerTitle: true,
        title: Text('Help', style: AppTheme.display(size: 18, weight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'All Topics',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 16),
          ...List.generate(_topics.length, (idx) {
            final item = _topics[idx];
            final isOpen = _expandedIndex == idx;
            return Container(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppTheme.border)),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  initiallyExpanded: isOpen,
                  tilePadding: const EdgeInsets.symmetric(vertical: 4),
                  leading: _topicIcon(idx),
                  title: Text(
                    item['title']!,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textPrimary),
                  ),
                  onExpansionChanged: (open) {
                    setState(() => _expandedIndex = open ? idx : -1);
                  },
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14, left: 4, right: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['body']!,
                            style: const TextStyle(fontSize: 13, height: 1.45, color: AppTheme.textSecondary),
                          ),
                          if (idx == 4) ...[
                            const SizedBox(height: 10),
                            OutlinedButton(
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const SupportWarrantyScreen()),
                              ),
                              child: const Text('Claim Warranty'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 24),
          _buildNeedHelpCard(context),
        ],
      ),
    );
  }

  Widget _buildNeedHelpCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Need Any Help?', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
          const SizedBox(height: 12),
          const Text('Safety Needs?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textPrimary)),
          const Text('Call our safety helpline for urgent help', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
          const SizedBox(height: 8),
          _phonePill(
            context,
            '+91 1800-209-4242',
            'Safety Helpline',
            pillColor: AppTheme.verifiedGreen,
            icon: SahyakIcons.safetyHelpline(inverted: true, size: 18),
          ),
          const SizedBox(height: 14),
          const Text('Issue Related To Booking Partner?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textPrimary)),
          const Text('Tell us via dispatch support desk', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
          const SizedBox(height: 8),
          _phonePill(
            context,
            '+91 98204-86460',
            'Dispatch Support Desk',
            pillColor: const Color(0xFF0F172A),
            icon: SahyakIcons.dispatchDesk(onDark: true, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _phonePill(
    BuildContext context,
    String num,
    String label, {
    required Color pillColor,
    required Widget icon,
  }) {
    return Material(
      color: pillColor,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => DeviceIntentBridge.dialPhoneWithFeedback(context, num, label),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              icon,
              const SizedBox(width: 8),
              Text(
                num,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
