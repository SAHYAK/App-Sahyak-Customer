import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Refer & Earn Tab cloned from Chayan-Karo `Light_04_referral_rewards_tab.png`.
/// Features announcement alert bar, gradient invite card, referral code box, WhatsApp/Share buttons & How it Works.
class ReferralRewardsScreen extends StatelessWidget {
  const ReferralRewardsScreen({super.key});

  static const String _referralCode = 'SAHYAK2026';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryLight.withAlpha(110),
        centerTitle: true,
        title: const Text('Refer & Earn'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildLaunchBanner(),
          const SizedBox(height: 14),
          _buildInviteHeroCard(context),
          const SizedBox(height: 14),
          _buildReferralCodeCard(context),
          const SizedBox(height: 18),
          const Text(
            'Refer via',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(46),
                    foregroundColor: AppTheme.verifiedGreenDark,
                    side: const BorderSide(color: AppTheme.verifiedGreen),
                    backgroundColor: AppTheme.surface,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.chat_rounded, size: 18),
                  label: const Text('WhatsApp', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                  onPressed: () => _copyMessage(context, 'Invite link ready for WhatsApp!'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(46),
                    foregroundColor: AppTheme.primaryDark,
                    side: const BorderSide(color: AppTheme.primary),
                    backgroundColor: AppTheme.surface,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.share_rounded, size: 18),
                  label: const Text('Share Link', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                  onPressed: () => _copyMessage(context, 'Referral link copied!'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton.icon(
              icon: const Icon(Icons.link_rounded, size: 18, color: AppTheme.textSecondary),
              label: const Text('Copy Play Store Link', style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
              onPressed: () => _copyMessage(context, 'Play Store link copied!'),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'How it Works',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 12),
          _buildHowStep('1', 'Invite your friends & get rewarded', 'Share your code or link on WhatsApp or any app.'),
          const SizedBox(height: 12),
          _buildHowStep('2', 'They sign up with your code', 'Friends book AC repair, solar survey, or home services.'),
          const SizedBox(height: 12),
          _buildHowStep('3', 'Both earn Sahyak Coins', 'Get ₹150 credit added to Sahyak Wallet after 1st service.'),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildLaunchBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.primaryLight.withAlpha(110),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primary.withAlpha(120)),
      ),
      child: const Row(
        children: [
          Icon(Icons.campaign_outlined, color: AppTheme.primaryDark, size: 22),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Referral rewards are launching soon! Start sharing your permanent code today.',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppTheme.primaryDark),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInviteHeroCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primary, AppTheme.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Invite your friends to try\nSahyak services',
            style: TextStyle(fontSize: 20, height: 1.2, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text(
            'Invite your friends to try Sahyak services. AC repair, cleaning, electrician, beauty and more, at their doorstep.',
            style: TextStyle(fontSize: 13, height: 1.35, color: Colors.white),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(160, 42),
              backgroundColor: Colors.white.withAlpha(220),
              foregroundColor: AppTheme.primaryDark,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              elevation: 0,
            ),
            icon: const Icon(Icons.share_outlined, size: 18),
            label: const Text('Invite friends', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
            onPressed: () => _copyMessage(context, 'Invite code $_referralCode copied!'),
          ),
        ],
      ),
    );
  }

  Widget _buildReferralCodeCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.primaryLight.withAlpha(70),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR REFERRAL CODE',
                  style: TextStyle(fontSize: 11, letterSpacing: 0.8, fontWeight: FontWeight.w700, color: AppTheme.textSecondary),
                ),
                SizedBox(height: 4),
                Text(
                  _referralCode,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                ),
              ],
            ),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.surfaceMuted,
              foregroundColor: AppTheme.textPrimary,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            icon: const Icon(Icons.copy_rounded, size: 16),
            label: const Text('Copy', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            onPressed: () {
              Clipboard.setData(const ClipboardData(text: _referralCode));
              _copyMessage(context, 'Copied code $_referralCode!');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHowStep(String step, String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: AppTheme.primary,
          child: Text(step, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
            ],
          ),
        ),
      ],
    );
  }

  void _copyMessage(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
