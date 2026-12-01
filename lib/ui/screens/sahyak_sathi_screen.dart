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
        backgroundColor: AppTheme.surface,
        title: Text('Sahyak Sathi', style: AppTheme.display(size: 18, weight: FontWeight.w800)),
      ),
      body: !session.isLoggedIn
          ? LoggedOutPromptView(
              icon: Icons.groups_rounded,
              subtitle: 'Book verified specialists from past jobs.',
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
                  decoration: AppTheme.cardDecoration(borderColor: AppTheme.border),
                  child: Row(
                    children: [
                      _buildProAvatar(pro, index),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    pro.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTheme.display(size: 14.5, weight: FontWeight.w800),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.verified_user_rounded, size: 14, color: AppTheme.verifiedGreen),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(pro.specialty, style: AppTheme.body(size: 12, color: AppTheme.textSecondary)),
                            const SizedBox(height: 4),
                            Text(
                              '(${pro.jobsCompleted}+ work) · ★ ${pro.rating} rating',
                              style: AppTheme.mono(size: 11, weight: FontWeight.w600, color: AppTheme.textMuted),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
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
                        child: Text('Book Again', style: AppTheme.display(size: 12, weight: FontWeight.w700, color: AppTheme.primaryDark)),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildProAvatar(dynamic pro, int index) {
    if (index == 0) {
      return Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.verifiedGreen, width: 1.5),
        ),
        child: AppImage(assetPath: pro.photoAsset as String, width: 50, height: 50, borderRadius: 25),
      );
    }
    final parts = (pro.name as String).split(' ');
    final initials = parts.length >= 2 ? '${parts[0][0]}${parts[1][0]}' : parts[0][0];
    final isElectrician = index == 2;
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isElectrician ? AppTheme.primarySoft : AppTheme.verifiedGreenBg,
        border: Border.all(
          color: isElectrician ? AppTheme.primaryLight : AppTheme.verifiedGreen.withAlpha(110),
          width: 1.5,
        ),
      ),
      child: Center(
        child: Text(
          initials,
          style: AppTheme.display(
            size: 16.5,
            weight: FontWeight.w800,
            color: isElectrician ? AppTheme.primaryDark : AppTheme.verifiedGreenDark,
          ),
        ),
      ),
    );
  }
}
