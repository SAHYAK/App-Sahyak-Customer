import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';

/// Shared Reschedule & Cancel Booking controls with free modification cutoff notice.
class BookingManageActions extends ConsumerWidget {
  final ActiveBookingSpec booking;
  final VoidCallback? onCancelledNavigateBack;

  const BookingManageActions({
    super.key,
    required this.booking,
    this.onCancelledNavigateBack,
  });

  static const List<String> _dates = [
    'Today, 04 Dec',
    'Tomorrow, 05 Dec',
    'Sat, 06 Dec',
    'Sun, 07 Dec',
  ];

  static const List<String> _windows = [
    '08:00 AM - 10:00 AM',
    '10:00 AM - 12:00 PM',
    '12:00 PM - 02:00 PM',
    '02:00 PM - 04:00 PM',
    '04:00 PM - 06:00 PM',
    '06:00 PM - 08:00 PM',
  ];

  bool get _isInTransit =>
      booking.status.toLowerCase().contains('arriving') ||
      booking.status.toLowerCase().contains('on the way');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.surfaceMuted,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            _isInTransit
                ? 'Specialist en route · Reschedule free anytime; ₹99 visit applies if cancelled after arrival'
                : 'Free reschedule or cancellation up to 60 min before arrival window',
            style: const TextStyle(fontSize: 10.5, color: AppTheme.textSecondary, fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 38),
                  visualDensity: VisualDensity.compact,
                  foregroundColor: AppTheme.textPrimary,
                  side: const BorderSide(color: AppTheme.border),
                ),
                onPressed: () => _openRescheduleSheet(context, ref),
                child: const Text('Reschedule', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 38),
                  visualDensity: VisualDensity.compact,
                  foregroundColor: AppTheme.errorRed,
                  side: const BorderSide(color: Color(0xFFFCA5A5)),
                ),
                onPressed: () => _confirmCancel(context, ref),
                child: const Text('Cancel Booking', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _openRescheduleSheet(BuildContext context, WidgetRef ref) {
    var chosenDate = _dates.contains(booking.scheduledDate) ? booking.scheduledDate : _dates[1];
    var chosenWin = _windows.contains(booking.preferredTime) ? booking.preferredTime : _windows[1];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Reschedule ${booking.bookingId}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              const Text('Select a new 2-hour arrival window (zero fee)', style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _dates
                    .map(
                      (d) => ChoiceChip(
                        label: Text(d, style: const TextStyle(fontSize: 12)),
                        selected: chosenDate == d,
                        onSelected: (_) {
                          SahyakFeel.tapSelect();
                          setModalState(() => chosenDate = d);
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _windows
                    .map(
                      (w) => ChoiceChip(
                        label: Text(w, style: const TextStyle(fontSize: 11.5)),
                        selected: chosenWin == w,
                        onSelected: (_) {
                          SahyakFeel.tapSelect();
                          setModalState(() => chosenWin = w);
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  SahyakFeel.serviceAdded();
                  ref.read(customerSessionProvider.notifier).rescheduleBooking(booking.bookingId, chosenDate, chosenWin);
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${booking.bookingId} moved to $chosenDate ($chosenWin)')),
                  );
                },
                child: const Text('Save New Arrival Window'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmCancel(BuildContext context, WidgetRef ref) {
    SahyakFeel.warn();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cancel Booking?'),
        content: Text(
          _isInTransit
              ? 'Your specialist is currently en route. Cancelling now incurs ₹0 platform fee until doorstep check-in, and your slot will be released.'
              : 'Cancel ${booking.bookingId} (${booking.serviceSummary})? Full refund applies for prepaid bookings.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Keep Booking')),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppTheme.errorRed),
            onPressed: () {
              SahyakFeel.serviceRemoved();
              ref.read(customerSessionProvider.notifier).cancelBooking(booking.bookingId);
              Navigator.pop(ctx);
              onCancelledNavigateBack?.call();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Booking ${booking.bookingId} cancelled')),
              );
            },
            child: const Text('Confirm Cancel'),
          ),
        ],
      ),
    );
  }
}
