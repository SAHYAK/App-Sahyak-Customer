import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';

class CustomerSessionState {
  final bool isLoggedIn;
  final String phoneNumber;
  final String customerName;
  final String addressTag;
  final String locationLabel;
  final String fullAddress;
  final int walletCoins;
  final List<CartLineItem> cartItems;
  final List<ActiveBookingSpec> upcomingBookings;

  const CustomerSessionState({
    required this.isLoggedIn,
    required this.phoneNumber,
    required this.customerName,
    required this.addressTag,
    required this.locationLabel,
    required this.fullAddress,
    required this.walletCoins,
    required this.cartItems,
    required this.upcomingBookings,
  });

  int get cartItemCount => cartItems.fold(0, (sum, e) => sum + e.quantity);
  int get cartTotalAmount => cartItems.fold(0, (sum, e) => sum + e.lineTotal);

  int quantityOf(String serviceId) {
    for (final item in cartItems) {
      if (item.service.id == serviceId) return item.quantity;
    }
    return 0;
  }

  CustomerSessionState copyWith({
    bool? isLoggedIn,
    String? phoneNumber,
    String? customerName,
    String? addressTag,
    String? locationLabel,
    String? fullAddress,
    int? walletCoins,
    List<CartLineItem>? cartItems,
    List<ActiveBookingSpec>? upcomingBookings,
  }) {
    return CustomerSessionState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      customerName: customerName ?? this.customerName,
      addressTag: addressTag ?? this.addressTag,
      locationLabel: locationLabel ?? this.locationLabel,
      fullAddress: fullAddress ?? this.fullAddress,
      walletCoins: walletCoins ?? this.walletCoins,
      cartItems: cartItems ?? this.cartItems,
      upcomingBookings: upcomingBookings ?? this.upcomingBookings,
    );
  }
}

class CustomerSessionNotifier extends Notifier<CustomerSessionState> {
  @override
  CustomerSessionState build() {
    // Seed 3 realistic items initially matching Chayan-Karo's cart badge & bar experience.
    final initialCart = [
      CartLineItem(service: kAllServices[3], quantity: 1), // Split AC Deep Jet Cleaning ₹499
      CartLineItem(service: kAllServices[1], quantity: 1), // AC Check Up ₹99
      CartLineItem(service: kAllServices[0], quantity: 1), // Aroma Fruit Cleanup+ Pedicure ₹749
    ];
    return CustomerSessionState(
      isLoggedIn: true,
      phoneNumber: '+91 98765 43210',
      customerName: 'Rajesh Patil',
      addressTag: 'HOME',
      locationLabel: 'Uttar Pradesh - 226001',
      fullAddress: '26k, Indira Nagar, Lucknow, Uttar Pradesh, 226016',
      walletCoins: 250,
      cartItems: initialCart,
      upcomingBookings: const [
        ActiveBookingSpec(
          bookingId: 'BK-90482',
          serviceSummary: 'Split AC Deep Jet Cleaning',
          scheduledDate: 'Today, 30 Nov',
          preferredTime: '10:00 AM - 12:00 PM',
          address: '26k, Indira Nagar, Lucknow, Uttar Pradesh, 226016',
          proName: 'Ramesh Sharma',
          proMeta: 'Master HVAC · 420+ work · 4.9 rating',
          paymentMethod: 'Pay after service',
          totalAmount: 499,
          itemCount: 1,
          startOtp: '8341',
          status: 'Arriving in 18 min',
        ),
      ],
    );
  }

  void addService(ServiceItemSpec service) {
    final existingIdx = state.cartItems.indexWhere((e) => e.service.id == service.id);
    if (existingIdx == -1) {
      state = state.copyWith(cartItems: [...state.cartItems, CartLineItem(service: service, quantity: 1)]);
    } else {
      final updated = [...state.cartItems];
      updated[existingIdx] = updated[existingIdx].copyWith(quantity: updated[existingIdx].quantity + 1);
      state = state.copyWith(cartItems: updated);
    }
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
  }

  void updateLocation(String tag, String regionLabel, String fullAddress) {
    state = state.copyWith(
      addressTag: tag,
      locationLabel: regionLabel,
      fullAddress: fullAddress,
    );
  }

  void login(String phone) {
    state = state.copyWith(isLoggedIn: true, phoneNumber: phone);
  }

  void logout() {
    state = state.copyWith(isLoggedIn: false);
  }

  void placeBooking({
    required String scheduledDate,
    required String preferredTime,
    required String paymentMethod,
    required String sathiName,
    required String sathiMeta,
  }) {
    if (state.cartItems.isEmpty) return;
    final summary = state.cartItems.map((e) => e.service.title).take(2).join(', ');
    final booking = ActiveBookingSpec(
      bookingId: 'BK-${DateTime.now().millisecondsSinceEpoch % 100000}',
      serviceSummary: summary,
      scheduledDate: scheduledDate,
      preferredTime: preferredTime,
      address: state.fullAddress,
      proName: sathiName,
      proMeta: sathiMeta,
      paymentMethod: paymentMethod,
      totalAmount: state.cartTotalAmount,
      itemCount: state.cartItemCount,
      startOtp: '8341',
      status: 'Confirmed · Pro Assigned',
    );
    state = state.copyWith(
      upcomingBookings: [booking, ...state.upcomingBookings],
      cartItems: const [],
    );
  }
}

final customerSessionProvider = NotifierProvider<CustomerSessionNotifier, CustomerSessionState>(
  CustomerSessionNotifier.new,
);
