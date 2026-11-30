import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Shared Guest / Logged-Out View matching Chayan-Karo screenshots verbatim:
/// Large amber outlined glyph + "Whoops, You are logged out!" + 2-line prompt + "Log In Now".
class LoggedOutPromptView extends StatelessWidget {
  final IconData icon;
  final String subtitle;
  final VoidCallback onLoginTap;

  const LoggedOutPromptView({
    super.key,
    required this.icon,
    required this.subtitle,
    required this.onLoginTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 72, color: AppTheme.primary),
            const SizedBox(height: 18),
            const Text(
              'Whoops, You are logged out!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.4,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: 176,
              height: 46,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  elevation: 0,
                ),
                onPressed: onLoginTap,
                child: const Text(
                  'Log In Now',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
