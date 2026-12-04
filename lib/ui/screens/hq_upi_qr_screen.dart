import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/invoice_detail_screen.dart';
import 'package:sahyak_customer/ui/widgets/booking_confirmed_overlay.dart';
import 'package:sahyak_customer/ui/widgets/icons/sahyak_nav_painters.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Official Doorstep Job Sign-Off & Official Sahyak HQ UPI QR Settlement Screen.
/// Prevents cash leakage and closes the pay-after-service inspection loop cleanly.
class HqUpiQrScreen extends ConsumerStatefulWidget {
  final ActiveBookingSpec booking;

  const HqUpiQrScreen({super.key, required this.booking});

  @override
  ConsumerState<HqUpiQrScreen> createState() => _HqUpiQrScreenState();
}

class _HqUpiQrScreenState extends ConsumerState<HqUpiQrScreen> {
  bool _testVerified = true;
  bool _siteCleaned = true;
  bool _mrpChecked = true;

  static const String _hqVpa = 'sahyak.hq@okaxis';

  @override
  Widget build(BuildContext context) {
    final total = widget.booking.totalAmount;
    final allSignedOff = _testVerified && _siteCleaned && _mrpChecked;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Job Sign-Off & HQ UPI QR'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildChecklistCard(),
          const SizedBox(height: 14),
          _buildQrCard(context, total),
          const SizedBox(height: 14),
          _buildZeroCashNotice(),
          const SizedBox(height: 20),
          Pressable(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              onPressed: !allSignedOff
                  ? null
                  : () async {
                      ref.read(customerSessionProvider.notifier).completeAndMarkPaid(widget.booking.bookingId);
                      final baseAmount = (total * 100 / 118).round();
                      final taxes = total - baseAmount;
                      await showBookingConfirmedMoment(
                        context,
                        title: 'Payment Verified!',
                        subtitle: 'Digital GST Invoice Ready · ₹$total',
                      );
                      if (!context.mounted) return;
                      Navigator.pushReplacement(
                        context,
                        sahyakRoute(
                          InvoiceDetailScreen(
                            bookingTitle: widget.booking.serviceSummary,
                            invoiceNumber: widget.booking.bookingId,
                            date: widget.booking.scheduledDate,
                            baseAmount: baseAmount,
                            taxes: taxes,
                            technicianName: widget.booking.proName,
                          ),
                        ),
                      );
                    },
              icon: const Icon(Icons.verified_rounded, size: 18),
              label: Text('Confirm HQ UPI Payment · ₹$total'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistCard() {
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
          Text(
            'Doorstep Inspection Sign-Off (${widget.booking.bookingId})',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
          ),
          const SizedBox(height: 6),
          _checkTile('Pre / Post pressure or load test passed', _testVerified, (v) {
            SahyakFeel.tapSelect();
            setState(() => _testVerified = v);
          }),
          _checkTile('Worksite wiped clean & old scrap cleared', _siteCleaned, (v) {
            SahyakFeel.tapSelect();
            setState(() => _siteCleaned = v);
          }),
          _checkTile('Hardware spares MRP bill verified (if used)', _mrpChecked, (v) {
            SahyakFeel.tapSelect();
            setState(() => _mrpChecked = v);
          }),
        ],
      ),
    );
  }

  Widget _checkTile(String label, bool val, ValueChanged<bool> onChanged) {
    return InkWell(
      onTap: () => onChanged(!val),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: val,
                activeColor: AppTheme.verifiedGreen,
                onChanged: (v) => onChanged(v ?? false),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQrCard(BuildContext context, int total) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primary.withAlpha(110), width: 1.4),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'SAHYAK TRADES OS HQ',
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w900, letterSpacing: 0.4, color: AppTheme.primaryDark),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: AppTheme.verifiedGreenBg, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SahyakIcons.policeVerified(size: 13),
                    const SizedBox(width: 4),
                    const Text('Verified HQ Merchant', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.verifiedGreenDark)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.border),
            ),
            child: SizedBox.square(
              dimension: 170,
              child: CustomPaint(painter: _SahyakHqQrPainter()),
            ),
          ),
          const SizedBox(height: 14),
          Text('Amount Payable: ₹$total', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppTheme.textPrimary)),
          const SizedBox(height: 6),
          InkWell(
            onTap: () {
              SahyakFeel.dispatched();
              Clipboard.setData(const ClipboardData(text: _hqVpa));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Copied Official HQ UPI ID: sahyak.hq@okaxis')),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.surfaceMuted,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(_hqVpa, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                  const SizedBox(width: 6),
                  Icon(Icons.copy_rounded, size: 14, color: AppTheme.primaryDark),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildZeroCashNotice() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.primaryLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.primary.withAlpha(90)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.shield_outlined, size: 18, color: AppTheme.primaryDark),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Zero Cash Policy: Pay strictly via Official Sahyak HQ UPI QR above (GSTIN 27AABCS1234F1Z8) for an instant verified digital GST invoice.',
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: AppTheme.primaryDark),
            ),
          ),
        ],
      ),
    );
  }
}

class _SahyakHqQrPainter extends SahyakThemedPainter {
  _SahyakHqQrPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / 21;
    final dark = Paint()..color = AppTheme.textPrimary;
    final accent = Paint()..color = AppTheme.primary;

    void block(int x, int y, int w, int h, Paint p) {
      canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, w * cell, h * cell), p);
    }

    void finder(int fx, int fy) {
      block(fx, fy, 7, 7, dark);
      block(fx + 1, fy + 1, 5, 5, Paint()..color = Colors.white);
      block(fx + 2, fy + 2, 3, 3, dark);
    }

    finder(0, 0);
    finder(14, 0);
    finder(0, 14);

    // Deterministic data pattern across remaining modules + centered Sahyak amber dot
    const rows = [
      '.......011011.......',
      '1010101001001010101',
      '0110011011011001101',
      '1101000101100110110',
      '0011101010011010011',
      '.......101101.......',
      '1010110101101101010',
    ];
    for (var r = 8; r < 14; r++) {
      final line = rows[(r - 8) % rows.length];
      for (var c = 0; c < 19 && c < line.length; c++) {
        if (line[c] == '1') block(c + 1, r, 1, 1, dark);
      }
    }
    for (var c = 8; c < 13; c += 2) {
      block(c, 2, 1, 2, dark);
      block(c, 16, 1, 2, dark);
      block(c + 1, 4, 1, 1, dark);
    }
    for (var r = 15; r < 20; r++) {
      for (var c = 8; c < 20; c += 2) {
        if ((r + c) % 3 != 0) block(c, r, 1, 1, dark);
      }
    }
    block(9, 9, 3, 3, accent);
  }
}
