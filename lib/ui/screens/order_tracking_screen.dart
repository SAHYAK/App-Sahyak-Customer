import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/services/device_intent_bridge.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Live Order Tracking Screen synced with Booking ID, 4-digit Start OTP (`8341`), and GST breakdown.
class OrderTrackingScreen extends ConsumerWidget {
  final ActiveBookingSpec? booking;

  const OrderTrackingScreen({super.key, this.booking});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(customerSessionProvider);
    final active = booking ?? (session.upcomingBookings.isNotEmpty ? session.upcomingBookings.first : null);
    final otp = active?.startOtp ?? '8341';
    final proName = active?.proName ?? 'Ramesh Sharma';
    final proMeta = active?.proMeta ?? 'Master Plumber · 420+ jobs · 4.9★';
    final bookingId = active?.bookingId ?? 'BK-8842';
    final summary = active?.serviceSummary ?? 'Concealed Pipe Leak & Tap Swap';
    final total = active?.totalAmount ?? 1499;
    final baseAmount = (total * 100 / 118).round();
    final gstAmount = total - baseAmount;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text('Live Booking ${active?.bookingId ?? ''}'.trim()),
        actions: [
          IconButton(
            icon: SahyakIcons.liveStatusSync(size: 22),
            tooltip: 'Sync live status',
            onPressed: () => ref.read(customerSessionProvider.notifier).refreshFromCore(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEtaCard(active?.status ?? 'Arriving in 18 minutes', active?.address ?? session.fullAddress),
            const SizedBox(height: 14),
            _buildStartOtpCard(otp),
            const SizedBox(height: 14),
            _buildTechnicianCard(context, proName, proMeta, bookingId, otp, summary),
            const SizedBox(height: 14),
            _buildPhaseTimeline(proName.split(' ').first, otp),
            const SizedBox(height: 14),
            _buildInvoiceSummary(summary, baseAmount, gstAmount, total),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildEtaCard(String status, String address) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFFDE68A)),
            ),
            child: SahyakIcons.specialistEnRoute(size: 26),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(status, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppTheme.textPrimary)),
                const SizedBox(height: 2),
                Text(address, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, color: AppTheme.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartOtpCard(String otp) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primaryLight,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.primary, width: 1.5),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SahyakIcons.startOtpGate(size: 20),
              const SizedBox(width: 6),
              Text(
                'CUSTOMER START OTP',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, letterSpacing: 1.1, color: AppTheme.primaryDark.withAlpha(230)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: otp.split('').map((digit) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: 44,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.primaryDark, width: 1.5),
                ),
                child: Center(
                  child: Text(digit, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),
          const Text(
            'Share verbally at your door to start work.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.primaryDark),
          ),
        ],
      ),
    );
  }

  Widget _buildTechnicianCard(
    BuildContext context,
    String proName,
    String proMeta,
    String bookingId,
    String otp,
    String summary,
  ) {
    final firstName = proName.split(' ').first;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Stack(
                children: [
                  const AppImage(assetPath: 'assets/images/technician_profile.jpg', width: 46, height: 46, borderRadius: 23),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppTheme.verifiedGreen,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(proName, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
                    const SizedBox(height: 2),
                    Text(proMeta, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTheme.verifiedGreenBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFA7F3D0)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SahyakIcons.policeVerified(size: 15),
                    const SizedBox(width: 4),
                    const Text('Police Verified', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.verifiedGreenDark)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(44)),
                  onPressed: () => DeviceIntentBridge.dialPhoneWithFeedback(
                    context,
                    '+91 98204 86460',
                    proName,
                  ),
                  icon: const Icon(Icons.phone_rounded, size: 16),
                  label: Text('Call $firstName', style: const TextStyle(fontSize: 13)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(44)),
                  onPressed: () => DeviceIntentBridge.openWhatsAppWithFeedback(
                    context,
                    phoneDigits: '919820486460',
                    message: 'Hi $proName, checking status on Sahyak Booking $bookingId ($summary). Start OTP: $otp.',
                    fallbackNotice: 'WhatsApp unavailable. Copied message for $proName.',
                  ),
                  icon: SahyakIcons.whatsAppChat(size: 18),
                  label: const Text('WhatsApp', style: TextStyle(fontSize: 13)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhaseTimeline(String firstName, String otp) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Progress', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          _buildStepRow(true, 'Booking Confirmed', '09:15 AM'),
          _buildStepRow(true, 'Technician Assigned', '$firstName accepted'),
          _buildStepRow(true, 'On The Way', 'ETA 18 min', isCurrent: true),
          _buildStepRow(false, 'Customer OTP Verification', 'Code: $otp'),
          _buildStepRow(false, 'Service Execution', 'Pre/Post test'),
          _buildStepRow(false, 'Job Completion & Signoff', 'Digital GST invoice'),
        ],
      ),
    );
  }

  Widget _buildStepRow(bool isCompleted, String title, String tokenLine, {bool isCurrent = false}) {
    final color = isCompleted ? AppTheme.verifiedGreen : (isCurrent ? AppTheme.primary : AppTheme.border);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(
            isCompleted ? Icons.check_circle_rounded : (isCurrent ? Icons.radio_button_checked : Icons.radio_button_unchecked),
            size: 16,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
                fontSize: 12,
                color: isCompleted || isCurrent ? AppTheme.textPrimary : AppTheme.textMuted,
              ),
            ),
          ),
          Text(tokenLine, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
        ],
      ),
    );
  }

  Widget _buildInvoiceSummary(String summary, int baseAmount, int gstAmount, int total) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Invoice Breakdown', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: Text(summary, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary))),
              Text('₹$baseAmount', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.textPrimary)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('18% GST (CGST 9% + SGST 9%)', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
              Text('₹$gstAmount', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.textPrimary)),
            ],
          ),
          const Divider(height: 14, color: AppTheme.border),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total (Pay After Job · HQ UPI)', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.textPrimary)),
              Text('₹$total', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: AppTheme.primaryDark)),
            ],
          ),
        ],
      ),
    );
  }
}
