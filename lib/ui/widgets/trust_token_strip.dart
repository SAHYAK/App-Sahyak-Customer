import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Trust Token Strip showing verified credentials and guarantees.
/// Compact token line complying with UI Anti-Chaos Protocol.
class TrustTokenStrip extends StatelessWidget {
  const TrustTokenStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _TrustToken(icon: Icons.verified_user_rounded, label: 'Police Verified'),
          _TrustToken(icon: Icons.receipt_long_rounded, label: 'GST Invoice'),
          _TrustToken(icon: Icons.pin_rounded, label: 'Customer OTP'),
        ],
      ),
    );
  }
}

class _TrustToken extends StatelessWidget {
  final IconData icon;
  final String label;
  const _TrustToken({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppTheme.verifiedGreen, size: 16),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
      ],
    );
  }
}
