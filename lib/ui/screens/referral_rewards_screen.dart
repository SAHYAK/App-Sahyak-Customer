import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sahyak_customer/services/device_intent_bridge.dart';
import 'package:sahyak_customer/theme/app_theme.dart';

/// Refer & Earn Tab cloned from Chayan-Karo `Light_04_referral_rewards_tab.png`.
/// Features announcement alert bar, gradient invite card, referral code box, WhatsApp/Share buttons & How it Works.
class ReferralRewardsScreen extends StatelessWidget {
  const ReferralRewardsScreen({super.key});

  static const String _referralCode = 'SAHYAK2026';
  static const String _storeUrl =
      'https://play.google.com/store/apps/details?id=in.sahyak.sahyak_customer&referrer=$_referralCode';
  static const String _inviteMessage =
      'Book police-verified Plumbing, Electrician, Carpenter & Masonry specialists on Sahyak! Use code $_referralCode for ₹150 off your first booking: $_storeUrl';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        centerTitle: true,
        title: Text('Refer & Earn', style: AppTheme.display(size: 18, weight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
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
                  onPressed: () => DeviceIntentBridge.openWhatsAppWithFeedback(
                    context,
                    message: _inviteMessage,
                    fallbackNotice: 'Invite message copied for WhatsApp!',
                  ),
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
                  onPressed: () => DeviceIntentBridge.shareWithFallback(
                    context,
                    subject: 'Sahyak ₹150 Referral Invite',
                    text: _inviteMessage,
                    fallbackNotice: 'Referral link copied!',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Center(
            child: TextButton.icon(
              icon: const Icon(Icons.link_rounded, size: 18, color: AppTheme.textSecondary),
              label: const Text('Copy Play Store Link', style: TextStyle(fontSize: 13, color: AppTheme.textSecondary)),
              onPressed: () => _copyMessage(context, _storeUrl, 'Play Store link copied!'),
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
          _buildHowStep('2', 'They sign up with your code', 'Friends book Plumbing, Electrician, Carpenter, or Masonry services.'),
          const SizedBox(height: 12),
          _buildHowStep('3', 'Both get ₹150 discount', 'Enjoy ₹150 off automatically on your next booking after 1st service.'),
          const SizedBox(height: 24),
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
            'Invite Friends · Earn ₹150',
            style: TextStyle(fontSize: 20, height: 1.2, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          const SizedBox(height: 6),
          const Text(
            'Get ₹150 instant discount each on first completed service.',
            style: TextStyle(fontSize: 13, height: 1.35, color: Colors.white),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(160, 44),
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.primaryDark,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              elevation: 0,
            ),
            icon: const Icon(Icons.share_outlined, size: 18),
            label: const Text('Invite Friends', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
            onPressed: () => DeviceIntentBridge.shareWithFallback(
              context,
              subject: 'Sahyak ₹150 Referral Invite',
              text: _inviteMessage,
              fallbackNotice: 'Invite code $_referralCode copied!',
            ),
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
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(92, 42),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              side: const BorderSide(color: AppTheme.borderStrong),
              foregroundColor: AppTheme.textPrimary,
            ),
            icon: const Icon(Icons.copy_rounded, size: 16),
            label: const Text('Copy', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            onPressed: () => _copyMessage(context, _referralCode, 'Copied code $_referralCode!'),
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

  Future<void> _copyMessage(BuildContext context, String text, String msg) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
