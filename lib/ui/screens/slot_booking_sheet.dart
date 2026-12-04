import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/manage_addresses_screen.dart';
import 'package:sahyak_customer/ui/screens/order_tracking_screen.dart';
import 'package:sahyak_customer/ui/widgets/booking_confirmed_overlay.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';
import 'package:sahyak_customer/ui/widgets/problem_photo_picker_card.dart';
import 'package:sahyak_customer/ui/widgets/sahyak_icons.dart';

/// Slot Selection & Checkout Modal Bottom Sheet based on Urban Company.
/// Pure 100% Crisp Light Mode.
class SlotBookingSheet extends ConsumerStatefulWidget {
  final int totalPrice;
  final String? serviceSummary;
  final String proName;
  final int itemCount;

  const SlotBookingSheet({
    super.key,
    required this.totalPrice,
    this.serviceSummary,
    this.proName = 'Sanjay Verma',
    this.itemCount = 1,
  });

  @override
  ConsumerState<SlotBookingSheet> createState() => _SlotBookingSheetState();
}

class _SlotBookingSheetState extends ConsumerState<SlotBookingSheet> {
  int _selectedDateIndex = 0;
  String _selectedSlot = '10:00 AM - 12:00 PM';
  String _paymentMethod = 'post_service'; // 'online' or 'post_service'
  String? _selectedAddressOverride;
  String _problemPhotoAsset = '';
  String _problemNote = '';

  final List<String> _dates = ['Today, 04 Dec', 'Tomorrow, 05 Dec', 'Sat, 06 Dec', 'Sun, 07 Dec'];
  final List<String> _morningSlots = ['08:00 AM - 10:00 AM', '10:00 AM - 12:00 PM'];
  final List<String> _afternoonSlots = ['12:00 PM - 02:00 PM', '02:00 PM - 04:00 PM'];
  final List<String> _eveningSlots = ['04:00 PM - 06:00 PM', '06:00 PM - 08:00 PM'];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          _buildDragHandle(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Select Date & Time Slot', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
                  const SizedBox(height: 12),
                  _buildDateCarousel(),
                  const SizedBox(height: 16),
                  _buildSlotCategory('Morning', _morningSlots, SahyakIcons.morningSlot(size: 16)),
                  const SizedBox(height: 12),
                  _buildSlotCategory('Afternoon', _afternoonSlots, SahyakIcons.afternoonSlot(size: 16)),
                  const SizedBox(height: 12),
                  _buildSlotCategory('Evening', _eveningSlots, SahyakIcons.eveningSlot(size: 16)),
                  const SizedBox(height: 20),
                  _buildAddressCard(),
                  const SizedBox(height: 16),
                  ProblemPhotoPickerCard(
                    selectedAsset: _problemPhotoAsset,
                    noteText: _problemNote,
                    onPhotoChanged: (v) => setState(() => _problemPhotoAsset = v),
                    onNoteChanged: (v) => setState(() => _problemNote = v),
                  ),
                  const SizedBox(height: 16),
                  _buildPaymentMethodSection(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          _buildBottomConfirmationBar(context),
        ],
      ),
    );
  }

  Widget _buildDragHandle() {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        width: 40,
        height: 4,
        decoration: BoxDecoration(color: AppTheme.border, borderRadius: BorderRadius.circular(2)),
      ),
    );
  }

  Widget _buildDateCarousel() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _dates.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = _selectedDateIndex == index;
          return Pressable(
            scale: 0.96,
            child: GestureDetector(
              onTap: () {
                SahyakFeel.tapSelect();
                setState(() => _selectedDateIndex = index);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: AppMotion.fastMs),
                curve: AppMotion.easeOut,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primaryLight : AppTheme.surfaceMuted,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: isSelected ? AppTheme.primary : AppTheme.border),
                ),
                child: Center(
                  child: Text(
                    _dates[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected ? AppTheme.primaryDark : AppTheme.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSlotCategory(String title, List<String> slots, Widget periodIcon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            periodIcon,
            const SizedBox(width: 6),
            Text(title, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: AppTheme.textSecondary)),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: slots.map((slot) {
            final isSelected = _selectedSlot == slot;
            return ChoiceChip(
              label: Text(slot),
              selected: isSelected,
              selectedColor: AppTheme.primaryLight,
              backgroundColor: AppTheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: isSelected ? AppTheme.primary : AppTheme.border),
              ),
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primaryDark : AppTheme.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 12,
              ),
              onSelected: (_) {
                SahyakFeel.tapSelect();
                setState(() => _selectedSlot = slot);
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAddressCard() {
    final activeAddress = _selectedAddressOverride ?? ref.watch(customerSessionProvider).fullAddress;
    return GestureDetector(
      onTap: () async {
        final newAddress = await Navigator.push<String>(
          context,
          MaterialPageRoute(builder: (_) => const ManageAddressesScreen(selectMode: true)),
        );
        if (newAddress != null) {
          setState(() => _selectedAddressOverride = newAddress);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.surfaceMuted,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          children: [
            SahyakIcons.homePin(size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Service Address', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.textPrimary)),
                  Text(activeAddress, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
                ],
              ),
            ),
            Text('Change', style: TextStyle(color: AppTheme.primaryDark, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Payment Preference', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppTheme.textPrimary)),
        const SizedBox(height: 8),
        _buildPaymentOption(
          id: 'post_service',
          leadingIcon: SahyakIcons.payAfterService(size: 22),
          title: 'Pay After Service (Zero Advance Risk)',
          subtitle: 'Pay directly via UPI QR after inspecting completed work',
        ),
        const SizedBox(height: 8),
        _buildPaymentOption(
          id: 'online',
          leadingIcon: SahyakIcons.payOnlineNow(size: 22),
          title: 'Pay Online via UPI (Save ₹50)',
          subtitle: 'Instant confirmation · 100% refundable up to 2 hrs before slot',
        ),
      ],
    );
  }

  Widget _buildPaymentOption({
    required String id,
    required Widget leadingIcon,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _paymentMethod == id;
    return Pressable(
      scale: 0.98,
      child: GestureDetector(
        onTap: () {
          SahyakFeel.tapSelect();
          setState(() => _paymentMethod = id);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: AppMotion.fastMs),
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryLight : AppTheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
            border: Border.all(color: isSelected ? AppTheme.primary : AppTheme.border, width: isSelected ? 1.5 : 1),
          ),
          child: Row(
            children: [
              Icon(
                isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                color: isSelected ? AppTheme.primaryDark : AppTheme.textMuted,
                size: 20,
              ),
              const SizedBox(width: 10),
              leadingIcon,
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isSelected ? AppTheme.primaryDark : AppTheme.textPrimary)),
                    const SizedBox(height: 2),
                    Text(subtitle, style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomConfirmationBar(BuildContext context) {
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
              final paymentLabel = _paymentMethod == 'online'
                  ? 'Pay Online via UPI'
                  : 'Pay after service (HQ UPI QR)';
              ActiveBookingSpec? created;
              if (widget.serviceSummary != null) {
                created = ref.read(customerSessionProvider.notifier).placeTradeBooking(
                      summary: widget.serviceSummary!,
                      estimatedInr: widget.totalPrice,
                      proLabel: widget.proName,
                      scheduledDate: _dates[_selectedDateIndex],
                      preferredTime: _selectedSlot,
                      paymentMethod: paymentLabel,
                      itemCount: widget.itemCount,
                      problemPhotoAsset: _problemPhotoAsset,
                      problemNote: _problemNote.trim(),
                    );
              }
              await showBookingConfirmedMoment(
                context,
                title: 'Booking Confirmed!',
                subtitle: '${_dates[_selectedDateIndex]} · $_selectedSlot',
              );
              if (!context.mounted) return;
              Navigator.pop(context); // Close bottom sheet
              Navigator.push(
                context,
                sahyakRoute(OrderTrackingScreen(booking: created)),
              );
            },
            child: Text('Confirm Booking · ₹${widget.totalPrice}'),
          ),
        ),
      ),
    );
  }
}
