import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/state/customer_session_provider.dart';
import 'package:sahyak_customer/theme/app_theme.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';

/// Consolidated booking management trigger (`more_horiz` on list cards, single link on detail view).
/// Keeps cards distraction-free and moves Reschedule / Cancel + fee disclosure into one sheet.
class BookingManageActions extends ConsumerWidget {
  final ActiveBookingSpec booking;
  final VoidCallback? onCancelledNavigateBack;
  final bool iconOnly;

  const BookingManageActions({
    super.key,
    required this.booking,
    this.onCancelledNavigateBack,
    this.iconOnly = false,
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
    if (iconOnly) {
      return IconButton(
        constraints: const BoxConstraints(minWidth: 40, minHeight: 36),
        padding: EdgeInsets.zero,
        visualDensity: VisualDensity.compact,
        tooltip: 'Manage booking',
        icon: const Icon(Icons.more_horiz_rounded, color: AppTheme.textSecondary, size: 22),
        onPressed: () {
          SahyakFeel.tapSelect();
          _openManageSheet(context, ref);
        },
      );
    }

    return Center(
      child: TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: AppTheme.textSecondary,
          minimumSize: const Size(0, 44),
        ),
        icon: const Icon(Icons.tune_rounded, size: 18),
        label: const Text('Manage Booking', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
        onPressed: () {
          SahyakFeel.tapSelect();
          _openManageSheet(context, ref);
        },
      ),
    );
  }

  void _openManageSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Manage ${booking.bookingId}',
                style: AppTheme.display(size: 16, weight: FontWeight.w800),
              ),
              const SizedBox(height: 4),
              Text(
                _isInTransit
                    ? 'Free reschedule; ₹99 visit applies if cancelled after arrival'
                    : 'Free change up to 60 min before slot',
                style: AppTheme.body(size: 12, color: AppTheme.textMuted),
              ),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.schedule_rounded, color: AppTheme.primaryDark),
                title: const Text('Reschedule', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                onTap: () {
                  Navigator.pop(ctx);
                  _openRescheduleSheet(context, ref);
                },
              ),
              const Divider(height: 1, color: AppTheme.border),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.cancel_outlined, color: AppTheme.errorRed),
                title: const Text(
                  'Cancel Booking',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppTheme.errorRed),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _confirmCancel(context, ref);
                },
              ),
            ],
          ),
        ),
      ),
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
                child: const Text('Save Slot'),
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
              ? 'Specialist is en route. ₹0 fee before doorstep arrival; ₹99 visit applies after arrival.'
              : 'Cancel ${booking.bookingId}? Full refund applies for prepaid bookings.',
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
