import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/phone_otp_gateway_screen.dart';
import 'package:sahyak_customer/ui/screens/service_detail_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/logged_out_prompt_view.dart';

/// Sahyak Sathi (Preferred Past Professionals) Tab cloned from Chayan-Karo `Chayan Sathi`.
class SahyakSathiScreen extends ConsumerWidget {
  const SahyakSathiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(customerSessionProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryLight.withAlpha(110),
        title: const Text('Sahyak Sathi'),
        elevation: 0,
      ),
      body: !session.isLoggedIn
          ? LoggedOutPromptView(
              icon: Icons.groups_rounded,
              subtitle: 'Login to view and quickly book your preferred service professionals from previous services.',
              onLoginTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PhoneOtpGatewayScreen()),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: kDefaultPreferredSathis.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final pro = kDefaultPreferredSathis[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: Row(
                    children: [
                      AppImage(assetPath: pro.photoAsset, width: 54, height: 54, borderRadius: 27),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  pro.name,
                                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.verified_user_rounded, size: 14, color: AppTheme.verifiedGreen),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(pro.specialty, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                            const SizedBox(height: 4),
                            Text(
                              '(${pro.jobsCompleted}+ work) · ★ ${pro.rating} rating',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.textMuted),
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(84, 38),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          side: const BorderSide(color: AppTheme.primary),
                          foregroundColor: AppTheme.primaryDark,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ServiceDetailScreen()),
                        ),
                        child: const Text('Book Again', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
