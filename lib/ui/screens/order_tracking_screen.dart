import 'package:flutter/material.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Live Order Tracking Screen with realistic technician photo & 4-digit start OTP card.
/// Follows UI Anti-Chaos Protocol: 1 primary action, honest disclosure, token lines.
class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Live Booking')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEtaCard(),
            const SizedBox(height: 14),
            _buildStartOtpCard(),
            const SizedBox(height: 14),
            _buildTechnicianCard(),
            const SizedBox(height: 14),
            _buildPhaseTimeline(),
            const SizedBox(height: 14),
            _buildInvoiceSummary(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildEtaCard() {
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
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppTheme.primaryLight, borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.directions_bike_rounded, color: AppTheme.primaryDark, size: 24),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Arriving in 18 minutes', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppTheme.textPrimary)),
                SizedBox(height: 2),
                Text('1.4 km away · Bolinj Road', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStartOtpCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF3C7), // Amber-100
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.primary, width: 1.5),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_rounded, color: AppTheme.primaryDark, size: 16),
              const SizedBox(width: 6),
              Text(
                'CUSTOMER START OTP',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  letterSpacing: 1.1,
                  color: AppTheme.primaryDark.withAlpha(230),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: ['8', '3', '4', '1'].map((digit) {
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
                  child: Text(
                    digit,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.textPrimary),
                  ),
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

  Widget _buildTechnicianCard() {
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
                  const AppImage(
                    assetPath: 'assets/images/technician_profile.jpg',
                    width: 46,
                    height: 46,
                    borderRadius: 23,
                  ),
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
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ramesh Sharma', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
                    SizedBox(height: 2),
                    Text('Master HVAC · 420 jobs · 4.9★', style: TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(4)),
                child: const Text('Police Verified', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppTheme.verifiedGreenDark)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(44)),
                  onPressed: () {},
                  icon: const Icon(Icons.phone_rounded, size: 16),
                  label: const Text('Call Ramesh', style: TextStyle(fontSize: 13)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(44)),
                  onPressed: () {},
                  icon: const Icon(Icons.chat_bubble_outline_rounded, size: 16),
                  label: const Text('WhatsApp', style: TextStyle(fontSize: 13)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhaseTimeline() {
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
          _buildStepRow(true, 'Technician Assigned', 'Ramesh accepted'),
          _buildStepRow(true, 'On The Way', 'ETA 18 min', isCurrent: true),
          _buildStepRow(false, 'Customer OTP Verification', 'Code: 8341'),
          _buildStepRow(false, 'Service Execution', 'Pre/Post test'),
          _buildStepRow(false, 'Completion & Warranty', '30-day coverage'),
        ],
      ),
    );
  }

  Widget _buildStepRow(bool isCompleted, String title, String tokenLine, {bool isCurrent = false}) {
    Color color = isCompleted ? AppTheme.verifiedGreen : (isCurrent ? AppTheme.primary : AppTheme.border);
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

  Widget _buildInvoiceSummary() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        border: Border.all(color: AppTheme.border),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Invoice', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppTheme.textPrimary)),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Split AC Jet Cleaning (1x)', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
              Text('₹499', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.textPrimary)),
            ],
          ),
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Taxes & Insurance Cover', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
              Text('₹49', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppTheme.textPrimary)),
            ],
          ),
          Divider(height: 14, color: AppTheme.border),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total (Pay After Job)', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppTheme.textPrimary)),
              Text('₹548', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: AppTheme.primaryDark)),
            ],
          ),
        ],
      ),
    );
  }
}
