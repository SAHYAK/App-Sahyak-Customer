import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/order_tracking_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';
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
  String _preferredTime = '7:13 PM';
  String _paymentMode = 'after'; // 'after' or 'online'

  final List<String> _timeSlots = const [
    '10:00 AM',
    '12:30 PM',
    '03:30 PM',
    '05:45 PM',
    '7:13 PM',
  ];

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
                _buildSelectedServicesSummary(session),
              ],
            ),
          ),
          _buildConfirmDock(context),
        ],
      ),
    );
  }

  Widget _buildLogisticsCard(
    BuildContext context,
    CustomerSessionState session,
  ) {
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
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Task-Based Dispatch', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: AppTheme.textPrimary)),
                    SizedBox(height: 2),
                    Text('Verified specialist auto-assigned for your service task', style: TextStyle(fontSize: 12.5, color: AppTheme.textSecondary)),
                  ],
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
          const Text('Request a Service Time', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
          const SizedBox(height: 8),
          const Text('Preferred Time', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.textSecondary)),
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
      onTap: () => setState(() => _paymentMode = value),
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
    final first = session.cartItems.first;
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
          Row(
            children: [
              AppImage(assetPath: first.service.imageAsset, width: 64, height: 64, borderRadius: 10),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(first.service.title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                        ),
                        Text('₹${session.cartTotalAmount}', style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: AppTheme.primaryDark)),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text('Quantity: ${first.quantity} x ₹${first.service.price}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    Text('★ ${first.service.rating} | ${first.service.durationLabel}', style: const TextStyle(fontSize: 11.5, color: AppTheme.textMuted)),
                  ],
                ),
              ),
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
        child: ElevatedButton(
          onPressed: () {
            ref.read(customerSessionProvider.notifier).placeBooking(
                  scheduledDate: widget.scheduledDateLabel,
                  preferredTime: _preferredTime,
                  paymentMethod: _paymentMode == 'after' ? 'Pay after service' : 'Pay Online',
                );
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const OrderTrackingScreen()),
              (route) => route.isFirst,
            );
          },
          child: const Text('Confirm Booking'),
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
          const Text('Select Preferred Time', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ..._timeSlots.map(
            (slot) => ListTile(
              title: Text(slot),
              trailing: _preferredTime == slot ? const Icon(Icons.check, color: AppTheme.primary) : null,
              onTap: () {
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
