import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Sahyak Coin & Wallet Screen launched from Home header Wallet+ icon.
class WalletCoinScreen extends ConsumerWidget {
  const WalletCoinScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(customerSessionProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryLight.withAlpha(110),
        title: const Text('Sahyak Wallet'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AVAILABLE SAHYAK COIN BALANCE',
                        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Colors.white70, letterSpacing: 0.6),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '₹${session.walletCoins}',
                        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      const Text('Redeemable on AC, Cleaning & Electrical bookings', style: TextStyle(fontSize: 11.5, color: Colors.white)),
                    ],
                  ),
                ),
                const Icon(Icons.account_balance_wallet_rounded, size: 46, color: Colors.white70),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text('Recent Coin Activity', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          _txRow('Referral Reward Credit', '24 Nov 2026', '+₹150', true),
          _txRow('Welcome Joining Bonus', '10 Nov 2026', '+₹100', true),
        ],
      ),
    );
  }

  Widget _txRow(String title, String date, String amount, bool isCredit) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Icon(Icons.monetization_on_outlined, color: isCredit ? AppTheme.verifiedGreenDark : AppTheme.primaryDark, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                Text(date, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: isCredit ? AppTheme.verifiedGreenDark : AppTheme.textPrimary),
          ),
        ],
      ),
    );
  }
}
