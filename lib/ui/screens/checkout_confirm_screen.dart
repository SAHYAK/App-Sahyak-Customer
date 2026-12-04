import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/order_tracking_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
import 'package:sahyak_customer/ui/widgets/booking_confirmed_overlay.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/problem_photo_picker_card.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Final Checkout & Preferred Time Screen:
/// Address + Scheduled + Task-Based Dispatch summary, Preferred Time selector, Payment options & Confirm Booking.
class CheckoutConfirmScreen extends ConsumerStatefulWidget {
  final String scheduledDateLabel;

  const CheckoutConfirmScreen({
    super.key,
    required this.scheduledDateLabel,
  });

  @override
  ConsumerState<CheckoutConfirmScreen> createState() => _CheckoutConfirmScreenState();
}

class _CheckoutConfirmScreenState extends ConsumerState<CheckoutConfirmScreen> {
  String _preferredTime = '04:00 PM - 06:00 PM';
  String _paymentMode = 'after'; // 'after' or 'online'
  String _problemPhotoAsset = '';
  String _problemNote = '';

  final List<String> _arrivalWindows = const [
    '08:00 AM - 10:00 AM', '10:00 AM - 12:00 PM', '12:00 PM - 02:00 PM',
    '02:00 PM - 04:00 PM', '04:00 PM - 06:00 PM', '06:00 PM - 08:00 PM',
  ];

  static String _tradeTitle(String categoryId) => switch (categoryId) {
        'electrician' => 'Electrician',
        'carpenter' => 'Carpenter',
        'masonry' => 'Masonry',
        _ => 'Plumbing',
      };

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(customerSessionProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        title: Text('Checkout', style: AppTheme.display(size: 18, weight: FontWeight.w800)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildLogisticsCard(context, session),
                const SizedBox(height: 14),
                _buildPreferredTimeCard(context),
                const SizedBox(height: 14),
                _buildPaymentMethodCard(),
                const SizedBox(height: 14),
                ProblemPhotoPickerCard(
                  selectedAsset: _problemPhotoAsset,
                  noteText: _problemNote,
                  onPhotoChanged: (v) => setState(() => _problemPhotoAsset = v),
                  onNoteChanged: (v) => setState(() => _problemNote = v),
                ),
                const SizedBox(height: 14),
                _buildSelectedServicesSummary(session),
              ],
            ),
          ),
          _buildConfirmDock(context),
        ],
      ),
    );
  }

  Widget _buildLogisticsCard(BuildContext context, CustomerSessionState session) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        children: [
          _editableInfoRow(
            iconWidget: SahyakIcons.homePin(size: 20),
            title: session.addressTag,
            subtitle: session.fullAddress,
            onEdit: () async {
              final addr = await Navigator.push<String>(
                context,
                MaterialPageRoute(builder: (_) => const ManageAddressesScreen(selectMode: true)),
              );
              if (addr != null) {
                ref.read(customerSessionProvider.notifier).updateLocation('HOME', session.locationLabel, addr);
              }
            },
          ),
          const Divider(height: 20, color: AppTheme.border),
          _editableInfoRow(
            iconWidget: SahyakIcons.arrivalWindow(size: 20),
            title: 'Scheduled',
            subtitle: widget.scheduledDateLabel,
            onEdit: () => Navigator.pop(context),
          ),
          const Divider(height: 20, color: AppTheme.border),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SahyakIcons.autoDispatch(size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Builder(
                  builder: (_) {
                    final trades = session.cartItems.map((e) => e.service.categoryId).toSet().toList();
                    final tradeList = trades.map(_tradeTitle).join(' · ');
                    final headline = trades.length > 1
                        ? '${trades.length} trade specialists assigned'
                        : 'Task-Based Dispatch';
                    final subtitle = trades.length > 1
                        ? 'Split by trade for certified work: $tradeList'
                        : 'Verified ${trades.isEmpty ? 'trade' : tradeList.toLowerCase()} specialist auto-assigned for your task';
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        headline,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: AppTheme.textPrimary),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(fontSize: 12.5, color: AppTheme.textSecondary),
                      ),
                    ],
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _editableInfoRow({
    required Widget iconWidget,
    required String title,
    required String subtitle,
    required VoidCallback onEdit,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        iconWidget,
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: AppTheme.textPrimary)),
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(fontSize: 12.5, color: AppTheme.textSecondary)),
            ],
          ),
        ),
        IconButton(
          constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
          padding: EdgeInsets.zero,
          icon: SahyakIcons.editCheckout(size: 24),
          onPressed: onEdit,
        ),
      ],
    );
  }

  Widget _buildPreferredTimeCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Arrival Window (2-hr Slot)', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
          const SizedBox(height: 6),
          const Text('Standardized arrival window ensures zero missed promises', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _pickTimeSlot(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.textMuted),
              ),
              child: Row(
                children: [
                  SahyakIcons.arrivalWindow(size: 20),
                  const SizedBox(width: 10),
                  Text(_preferredTime, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  const Spacer(),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: AppTheme.textMuted),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Payment Method', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
          const SizedBox(height: 10),
          _paymentOption('after', 'Pay after service', '(via online or cash mode)'),
          const SizedBox(height: 8),
          _paymentOption('online', 'Pay Online Now', ''),
        ],
      ),
    );
  }

  Widget _paymentOption(String value, String label, String hint) {
    final isSelected = _paymentMode == value;
    return GestureDetector(
      onTap: () {
        SahyakFeel.tapSelect();
        setState(() => _paymentMode = value);
      },
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: isSelected ? AppTheme.primaryDark : AppTheme.textMuted,
            size: 20,
          ),
          const SizedBox(width: 8),
          value == 'after' ? SahyakIcons.payAfterService(size: 20) : SahyakIcons.payOnlineNow(size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: '$label ',
                style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppTheme.textPrimary),
                children: [
                  if (hint.isNotEmpty)
                    TextSpan(text: hint, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.normal, color: AppTheme.textMuted)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedServicesSummary(CustomerSessionState session) {
    if (session.cartItems.isEmpty) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceMuted,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Selected Services (${session.cartItemCount} items)', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ...session.cartItems.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  AppImage(assetPath: item.service.imageAsset, width: 52, height: 52, borderRadius: 8),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.service.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 2),
                        Text('${_tradeTitle(item.service.categoryId)} · ${item.quantity} × ₹${item.service.price} (${item.service.durationLabel})', style: const TextStyle(fontSize: 11.5, color: AppTheme.textSecondary)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('₹${item.lineTotal}', style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                ],
              ),
            );
          }),
          const Divider(height: 12, color: AppTheme.border),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Payable (All Services)', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
              Text('₹${session.cartTotalAmount}', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w900, color: AppTheme.primaryDark)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmDock(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: SafeArea(
        top: false,
        child: Pressable(
          child: ElevatedButton(
            onPressed: () async {
              ref.read(customerSessionProvider.notifier).placeBooking(
                    scheduledDate: widget.scheduledDateLabel,
                    preferredTime: _preferredTime,
                    paymentMethod: _paymentMode == 'after' ? 'Pay after service (HQ UPI QR)' : 'Pay Online',
                    problemPhotoAsset: _problemPhotoAsset,
                    problemNote: _problemNote.trim(),
                  );
              await showBookingConfirmedMoment(
                context,
                title: 'Booking Confirmed!',
                subtitle: '${widget.scheduledDateLabel} · $_preferredTime',
              );
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(context, sahyakRoute(const OrderTrackingScreen()), (r) => r.isFirst);
            },
            child: const Text('Confirm Booking'),
          ),
        ),
      ),
    );
  }

  void _pickTimeSlot(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      builder: (ctx) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Select 2-Hour Arrival Window', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ..._arrivalWindows.map(
            (slot) => ListTile(
              title: Text(slot),
              trailing: _preferredTime == slot ? Icon(Icons.check, color: AppTheme.primary) : null,
              onTap: () {
                SahyakFeel.tapSelect();
                setState(() => _preferredTime = slot);
                Navigator.pop(ctx);
              },
            ),
          ),
        ],
      ),
    );
  }
}
