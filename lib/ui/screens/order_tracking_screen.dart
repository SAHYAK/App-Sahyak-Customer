import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/services/device_intent_bridge.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/hq_upi_qr_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/booking_manage_actions.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Live Order Tracking Screen synced with Booking ID, 4-digit Start OTP (`8341`), and GST breakdown.
class OrderTrackingScreen extends ConsumerWidget {
  final ActiveBookingSpec? booking;

  const OrderTrackingScreen({super.key, this.booking});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(customerSessionProvider);
    final fallback = booking ?? (session.upcomingBookings.isNotEmpty ? session.upcomingBookings.first : null);
    final active = fallback == null
        ? null
        : session.upcomingBookings.firstWhere((b) => b.bookingId == fallback.bookingId, orElse: () => fallback);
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
            onPressed: () {
              SahyakFeel.tapSelect();
              ref.read(customerSessionProvider.notifier).refreshFromCore();
            },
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
            if (active != null && (active.problemPhotoAsset.isNotEmpty || active.problemNote.isNotEmpty)) ...[
              const SizedBox(height: 14),
              _buildAttachedIssueCard(active),
            ],
            const SizedBox(height: 14),
            _buildInvoiceSummary(summary, baseAmount, gstAmount, total),
            if (active != null) ...[
              const SizedBox(height: 14),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                onPressed: () {
                  SahyakFeel.locationLocked();
                  Navigator.push(context, sahyakRoute(HqUpiQrScreen(booking: active)));
                },
                icon: const Icon(Icons.qr_code_2_rounded, size: 20),
                label: const Text('Job Sign-Off & Official HQ UPI QR'),
              ),
              const SizedBox(height: 12),
              BookingManageActions(
                booking: active,
                onCancelledNavigateBack: () => Navigator.pop(context),
              ),
            ],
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
              color: AppTheme.primarySoft,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTheme.primaryBorder),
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
          Text(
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
                  const AppImage(assetPath: 'assets/images/pro_ramesh_sharma.jpg', width: 46, height: 46, borderRadius: 23),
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
    final steps = [
      (true, 'Booking Confirmed', '09:15 AM', false),
      (true, 'Technician Assigned', '$firstName accepted', false),
      (true, 'On The Way', 'ETA 18 min', true),
      (false, 'Customer OTP Verification', 'Code: $otp', false),
      (false, 'Service Execution', 'Pre/Post test', false),
      (false, 'Job Completion & Signoff', 'Digital GST invoice', false),
    ];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Progress', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          ...steps.map((s) {
            final (done, title, meta, current) = s;
            final color = done ? AppTheme.verifiedGreen : (current ? AppTheme.primary : AppTheme.border);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Icon(done ? Icons.check_circle_rounded : (current ? Icons.radio_button_checked : Icons.radio_button_unchecked), size: 16, color: color),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(fontWeight: current ? FontWeight.bold : FontWeight.w500, fontSize: 12, color: done || current ? AppTheme.textPrimary : AppTheme.textMuted),
                    ),
                  ),
                  Text(meta, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                ],
              ),
            );
          }),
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
              Text('₹$total', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: AppTheme.primaryDark)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAttachedIssueCard(ActiveBookingSpec active) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          if (active.problemPhotoAsset.isNotEmpty) ...[
            AppImage(assetPath: active.problemPhotoAsset, width: 52, height: 52, borderRadius: 8),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Customer Issue Photo & Note', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(
                  active.problemNote.isNotEmpty ? active.problemNote : 'Issue photo shared with specialist for parts prep',
                  style: const TextStyle(fontSize: 11.5, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
