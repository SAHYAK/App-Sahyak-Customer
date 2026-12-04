import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Phone OTP Gateway cloned from Chayan-Karo `Light_02_phone_otp_gateway.png`.
/// Features Skip pill, crisp brand badge, +91 10-digit input, OTP disclaimer & T&C footer.
class PhoneOtpGatewayScreen extends ConsumerStatefulWidget {
  const PhoneOtpGatewayScreen({super.key});

  @override
  ConsumerState<PhoneOtpGatewayScreen> createState() => _PhoneOtpGatewayScreenState();
}

class _PhoneOtpGatewayScreenState extends ConsumerState<PhoneOtpGatewayScreen> {
  final TextEditingController _phoneCtrl = TextEditingController();
  bool _otpSent = false;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final canSubmit = _phoneCtrl.text.trim().length >= 10;

    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceMuted,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Skip  >',
                      style: TextStyle(
                        color: AppTheme.primaryDark,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primary.withAlpha(60),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Center(child: SahyakIcons.brandMark(size: 56)),
              ),
              const SizedBox(height: 12),
              const Text(
                'sahyak',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.0,
                  color: AppTheme.primary,
                ),
              ),
              const SizedBox(height: 28),
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.textMuted),
                ),
                child: Row(
                  children: [
                    const Text(
                      '+91',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                      width: 1,
                      height: 24,
                      color: AppTheme.border,
                    ),
                    Expanded(
                      child: TextField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          counterText: '',
                          border: InputBorder.none,
                          hintText: 'Enter your 10-digit number',
                          hintStyle: TextStyle(fontSize: 14, color: AppTheme.textMuted),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SahyakIcons.privateSmsOtp(size: 16),
                  const SizedBox(width: 6),
                  const Flexible(
                    child: Text(
                      'Your mobile stays private · OTP sent via SMS.',
                      style: TextStyle(fontSize: 12, color: AppTheme.textMuted),
                    ),
                  ),
                ],
              ),
              if (_otpSent) ...[
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryLight.withAlpha(110),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.primary),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.mark_chat_read_outlined, color: AppTheme.primaryDark),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Auto-verified OTP 8341 · Welcome back!',
                          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppTheme.primaryDark),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          ref.read(customerSessionProvider.notifier).login('+91 ${_phoneCtrl.text}');
                          Navigator.pop(context);
                        },
                        child: const Text('Enter App'),
                      ),
                    ],
                  ),
                ),
              ],
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: canSubmit ? AppTheme.primary : AppTheme.border,
                    foregroundColor: canSubmit ? Colors.white : AppTheme.textMuted,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: canSubmit
                      ? () {
                          setState(() => _otpSent = true);
                          ref.read(customerSessionProvider.notifier).login('+91 ${_phoneCtrl.text}');
                          Navigator.pop(context);
                        }
                      : null,
                  child: const Text(
                    'Get Verification OTP',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'By Continuing, You agree to our T&C and Privacy Policy',
                style: TextStyle(fontSize: 11.5, color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
