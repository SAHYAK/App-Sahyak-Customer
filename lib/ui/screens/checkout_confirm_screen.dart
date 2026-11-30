import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/order_tracking_screen.dart';
import 'package:sahyak_customer/ui/widgets/app_image.dart';

/// Final Checkout & Preferred Time Screen cloned verbatim from Chayan-Karo `store_screen_05.png`:
/// Address + Scheduled + Chayan/Sahyak Sathi editable rows, Preferred Time selector, Payment radio options & Confirm Booking.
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
  int _selectedSathiIdx = 1; // Rajesh Kumar (156+ work) default matching store_screen_05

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
    final selectedSathi = kDefaultPreferredSathis[_selectedSathiIdx];

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryLight.withAlpha(110),
        title: const Text('Checkout'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildLogisticsCard(context, session, selectedSathi),
                const SizedBox(height: 14),
                _buildPreferredTimeCard(context),
                const SizedBox(height: 14),
                _buildPaymentMethodCard(),
                const SizedBox(height: 14),
                _buildSelectedServicesSummary(session),
              ],
            ),
          ),
          _buildConfirmDock(context, selectedSathi),
        ],
      ),
    );
  }

  Widget _buildLogisticsCard(
    BuildContext context,
    CustomerSessionState session,
    PreferredSathiSpec sathi,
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
            icon: Icons.location_on_outlined,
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
            icon: Icons.access_time_rounded,
            title: 'Scheduled',
            subtitle: widget.scheduledDateLabel,
            onEdit: () => Navigator.pop(context),
          ),
          const Divider(height: 20, color: AppTheme.border),
          _editableInfoRow(
            icon: Icons.groups_outlined,
            title: 'Sahyak Sathi',
            subtitle: '${sathi.name}, (${sathi.jobsCompleted}+ work), ${sathi.rating} rating',
            onEdit: () => _pickPreferredSathi(context),
          ),
        ],
      ),
    );
  }

  Widget _editableInfoRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onEdit,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppTheme.textSecondary),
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
          constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
          padding: EdgeInsets.zero,
          icon: const Icon(Icons.edit_outlined, size: 18, color: AppTheme.primary),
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
                  const Icon(Icons.schedule_rounded, size: 18, color: AppTheme.textPrimary),
                  const SizedBox(width: 10),
                  Text(_preferredTime, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  const Spacer(),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: AppTheme.textMuted),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'The provider will confirm availability for your suggested time.',
            style: TextStyle(fontSize: 11.5, color: AppTheme.textMuted),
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
          const SizedBox(width: 10),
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

  Widget _buildConfirmDock(BuildContext context, PreferredSathiSpec sathi) {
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
                  sathiName: sathi.name,
                  sathiMeta: '${sathi.specialty} · ${sathi.jobsCompleted}+ work',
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

  void _pickPreferredSathi(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      builder: (ctx) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Select Sahyak Sathi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ...List.generate(kDefaultPreferredSathis.length, (i) {
            final pro = kDefaultPreferredSathis[i];
            return ListTile(
              title: Text(pro.name, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('${pro.specialty} · ${pro.jobsCompleted}+ jobs · ★ ${pro.rating}'),
              trailing: _selectedSathiIdx == i ? const Icon(Icons.check_circle, color: AppTheme.primary) : null,
              onTap: () {
                setState(() => _selectedSathiIdx = i);
                Navigator.pop(ctx);
              },
            );
          }),
        ],
      ),
    );
  }
}
