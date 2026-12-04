import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/data/remote/core_api_sync_client.dart';
import 'package:sahyak_customer/di/composition_root.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/domain/models/customer_address_spec.dart';
import 'package:sahyak_customer/state/customer_session_state.dart';

export 'package:sahyak_customer/state/customer_session_state.dart';

class CustomerSessionNotifier extends Notifier<CustomerSessionState> {
  @override
  CustomerSessionState build() {
    Future.microtask(_hydrateFromSqlite);
    final initialCart = kDefaultSeedCart;
    return CustomerSessionState(
      isLoggedIn: true,
      phoneNumber: '+91 98765 43210',
      customerName: 'Rajesh Patil',
      addressTag: 'HOME',
      locationLabel: 'Virar West, Mumbai - 401303',
      fullAddress: 'Flat A-402, Gokul Horizon CHS, Bolinj, Virar West · 401303',
      cartItems: initialCart,
      upcomingBookings: kDefaultSeedBookings,
      savedAddresses: kDefaultSavedAddresses,
    );
  }

  Future<void> _hydrateFromSqlite() async {
    final repo = ref.read(customerRepositoryProvider);
    final cart = await repo.loadCart();
    final bookings = await repo.loadBookings();
    final addresses = await repo.loadAddresses();
    final ratings = await repo.loadRatings();
    if (!ref.mounted) return;
    state = state.copyWith(
      cartItems: cart,
      upcomingBookings: bookings,
      savedAddresses: addresses,
      invoiceRatings: ratings,
    );
    await refreshFromCore();
  }

  void addService(ServiceItemSpec service) {
    final existingIdx = state.cartItems.indexWhere((e) => e.service.id == service.id);
    final updated = [...state.cartItems];
    if (existingIdx == -1) {
      updated.add(CartLineItem(service: service, quantity: 1));
    } else {
      updated[existingIdx] = updated[existingIdx].copyWith(quantity: updated[existingIdx].quantity + 1);
    }
    state = state.copyWith(cartItems: updated);
    ref.read(customerRepositoryProvider).saveCart(updated);
  }

  void decrementService(String serviceId) {
    final existingIdx = state.cartItems.indexWhere((e) => e.service.id == serviceId);
    if (existingIdx == -1) return;
    final current = state.cartItems[existingIdx];
    final updated = [...state.cartItems];
    if (current.quantity <= 1) {
      updated.removeAt(existingIdx);
    } else {
      updated[existingIdx] = current.copyWith(quantity: current.quantity - 1);
    }
    state = state.copyWith(cartItems: updated);
    ref.read(customerRepositoryProvider).saveCart(updated);
  }

  void updateLocation(String tag, String regionLabel, String fullAddress) {
    state = state.copyWith(
      addressTag: tag,
      locationLabel: regionLabel,
      fullAddress: fullAddress,
    );
  }

  void selectSavedAddress(SavedAddressSpec selected) {
    final updated = state.savedAddresses
        .map((a) => a.copyWith(isDefault: a.id == selected.id))
        .toList();
    state = state.copyWith(
      addressTag: selected.tag.toUpperCase(),
      locationLabel: selected.cityPincode,
      fullAddress: selected.fullLine,
      savedAddresses: updated,
    );
    ref.read(customerRepositoryProvider).saveAddresses(updated);
  }

  void addSavedAddress({
    required String street,
    required String area,
    required String landmark,
    required String pincode,
  }) {
    final addr = SavedAddressSpec(
      id: 'ADDR-${DateTime.now().millisecondsSinceEpoch % 100000}',
      tag: 'Other',
      street: street.isEmpty ? 'Flat B-201' : street,
      area: area.isEmpty ? landmark : '$area · $landmark',
      cityPincode: 'Pin · ${pincode.isEmpty ? '401303' : pincode}',
      phone: state.phoneNumber,
      isDefault: false,
    );
    final updated = [addr, ...state.savedAddresses];
    state = state.copyWith(savedAddresses: updated);
    ref.read(customerRepositoryProvider).saveAddresses(updated);
  }

  void login(String phone) => state = state.copyWith(isLoggedIn: true, phoneNumber: phone);
  void logout() => state = state.copyWith(isLoggedIn: false);

  void placeBooking({
    required String scheduledDate,
    required String preferredTime,
    required String paymentMethod,
    String problemPhotoAsset = '',
    String problemNote = '',
  }) {
    if (state.cartItems.isEmpty) return;
    final trades = state.cartItems.map((e) => e.service.categoryId).toSet().toList();
    final isMultiTrade = trades.length > 1;
    final summary = state.cartItems.map((e) => e.service.title).join(', ');
    final booking = ActiveBookingSpec(
      bookingId: 'BK-${DateTime.now().millisecondsSinceEpoch % 100000}',
      serviceSummary: summary,
      scheduledDate: scheduledDate,
      preferredTime: preferredTime,
      address: state.fullAddress,
      proName: isMultiTrade ? '${trades.length} Trade Specialists' : 'Ramesh Sharma',
      proMeta: isMultiTrade
          ? 'Split dispatch: ${trades.map((t) => t[0].toUpperCase() + t.substring(1)).join(' · ')}'
          : 'Task-matched · Police Verified',
      paymentMethod: paymentMethod,
      totalAmount: state.cartTotalAmount,
      itemCount: state.cartItemCount,
      startOtp: '8341',
      status: 'Confirmed · Crew Dispatching',
      problemPhotoAsset: problemPhotoAsset,
      problemNote: problemNote,
      assignedTrades: trades,
    );
    final repo = ref.read(customerRepositoryProvider);
    state = state.copyWith(
      upcomingBookings: [booking, ...state.upcomingBookings],
      cartItems: const [],
    );
    repo.saveBooking(booking);
    repo.saveCart(const []);
    _syncBookingToCore(booking);
  }

  ActiveBookingSpec placeTradeBooking({
    required String summary,
    required int estimatedInr,
    required String proLabel,
    String scheduledDate = 'Tomorrow, 05 Dec',
    String preferredTime = '10:00 AM - 12:00 PM',
    String paymentMethod = '',
    int itemCount = 1,
    String problemPhotoAsset = '',
    String problemNote = '',
  }) {
    final booking = ActiveBookingSpec(
      bookingId: 'BK-${DateTime.now().millisecondsSinceEpoch % 100000}',
      serviceSummary: summary,
      scheduledDate: scheduledDate,
      preferredTime: preferredTime,
      address: state.fullAddress,
      proName: proLabel,
      proMeta: 'Sahyak Certified · Police Verified',
      paymentMethod: paymentMethod.isNotEmpty
          ? paymentMethod
          : (estimatedInr == 0 ? '₹0 Free Site Inspection' : 'Pay after service (HQ UPI QR)'),
      totalAmount: estimatedInr,
      itemCount: itemCount,
      startOtp: '8341',
      status: 'Confirmed · Crew Assigned',
      problemPhotoAsset: problemPhotoAsset,
      problemNote: problemNote,
    );
    state = state.copyWith(upcomingBookings: [booking, ...state.upcomingBookings]);
    ref.read(customerRepositoryProvider).saveBooking(booking);
    _syncBookingToCore(booking);
    return booking;
  }

  void rescheduleBooking(String bookingId, String newDate, String newWindow) {
    ActiveBookingSpec? updatedBooking;
    final nextList = state.upcomingBookings.map((b) {
      if (b.bookingId != bookingId) return b;
      updatedBooking = b.copyWith(
        scheduledDate: newDate,
        preferredTime: newWindow,
        status: 'Rescheduled · $newDate',
      );
      return updatedBooking!;
    }).toList();
    state = state.copyWith(upcomingBookings: nextList);
    if (updatedBooking != null) {
      ref.read(customerRepositoryProvider).replaceBooking(bookingId, updatedBooking!);
    }
  }

  void cancelBooking(String bookingId) {
    ActiveBookingSpec? cancelled;
    final nextList = state.upcomingBookings.map((b) {
      if (b.bookingId != bookingId) return b;
      cancelled = b.copyWith(status: 'Cancelled by Customer');
      return cancelled!;
    }).toList();
    state = state.copyWith(upcomingBookings: nextList);
    if (cancelled != null) {
      ref.read(customerRepositoryProvider).replaceBooking(bookingId, cancelled!);
    }
  }

  void completeAndMarkPaid(String bookingId) {
    ActiveBookingSpec? done;
    final nextList = state.upcomingBookings.map((b) {
      if (b.bookingId != bookingId) return b;
      done = b.copyWith(
        status: 'Completed',
        paymentMethod: 'Paid via Official Sahyak HQ UPI',
        isPaid: true,
      );
      return done!;
    }).toList();
    state = state.copyWith(upcomingBookings: nextList);
    if (done != null) {
      ref.read(customerRepositoryProvider).replaceBooking(bookingId, done!);
    }
  }

  Future<void> _syncBookingToCore(ActiveBookingSpec localBooking) async {
    const client = CoreApiSyncClient();
    final created = await client.pushBooking(
      localBooking,
      customerName: state.customerName,
    );
    if (!ref.mounted || created == null) return;
    final updated = localBooking.copyWith(
      bookingId: created.bookingId,
      startOtp: created.startOtp,
      status: created.status == 'COMPLETED'
          ? 'Completed'
          : (created.status == 'IN_PROGRESS' ? 'In Progress' : 'Dispatched · Core Synced'),
    );
    state = state.copyWith(
      coreOnline: true,
      upcomingBookings: state.upcomingBookings
          .map((b) => b.bookingId == localBooking.bookingId ? updated : b)
          .toList(),
    );
    await ref.read(customerRepositoryProvider).replaceBooking(localBooking.bookingId, updated);
  }

  void rateInvoice(String invoiceNumber, int stars) {
    final next = {...state.invoiceRatings, invoiceNumber: stars};
    state = state.copyWith(invoiceRatings: next);
    ref.read(customerRepositoryProvider).saveRating(invoiceNumber, stars);
  }

  Future<void> refreshFromCore() async {
    const client = CoreApiSyncClient();
    final online = await client.checkHealth();
    final rows = await client.fetchCoreBookings();
    if (!ref.mounted) return;
    if (!online && rows.isEmpty) {
      state = state.copyWith(coreOnline: false);
      return;
    }
    final byId = {for (final r in rows) (r['id'] as String? ?? ''): r};
    final updatedExisting = state.upcomingBookings.map((b) {
      final match = byId[b.bookingId];
      if (match == null) return b;
      final st = match['status'] as String? ?? '';
      final otp = match['startOtp'] as String?;
      return b.copyWith(
        startOtp: (otp != null && otp.isNotEmpty) ? otp : b.startOtp,
        status: st == 'COMPLETED' ? 'Completed' : (st == 'IN_PROGRESS' ? 'In Progress' : b.status),
      );
    }).toList();
    final existingIds = updatedExisting.map((b) => b.bookingId).toSet();
    final importedWeb = rows
        .where((r) => !existingIds.contains(r['id'] as String? ?? '') && r['sourceChannel'] == 'WEB_STOREFRONT')
        .map(
          (r) => ActiveBookingSpec(
            bookingId: r['id'] as String? ?? 'BK-CORE',
            serviceSummary: r['serviceTitle'] as String? ?? 'Storefront Service',
            scheduledDate: 'Today',
            preferredTime: r['slotLabel'] as String? ?? 'Priority Slot',
            address: r['address'] as String? ?? state.fullAddress,
            proName: 'Ramesh Sharma',
            proMeta: 'Synced via Storefront · Core (:4000)',
            paymentMethod: 'Pay after service (HQ UPI QR)',
            totalAmount: (r['amountInr'] as num?)?.toInt() ?? 699,
            itemCount: 1,
            startOtp: r['startOtp'] as String? ?? '8341',
            status: (r['status'] as String?) == 'COMPLETED'
                ? 'Completed'
                : ((r['status'] as String?) == 'IN_PROGRESS' ? 'In Progress' : 'Dispatched · Web Sync'),
          ),
        )
        .toList();
    state = state.copyWith(
      coreOnline: online,
      upcomingBookings: [...importedWeb, ...updatedExisting],
    );
  }
}

final customerSessionProvider = NotifierProvider<CustomerSessionNotifier, CustomerSessionState>(
  CustomerSessionNotifier.new,
);
