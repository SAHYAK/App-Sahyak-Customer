import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/domain/models/customer_address_spec.dart';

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
  final List<SavedAddressSpec> savedAddresses;
  final Map<String, int> invoiceRatings;
  final bool coreOnline;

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
    this.savedAddresses = kDefaultSavedAddresses,
    this.invoiceRatings = const {},
    this.coreOnline = false,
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
    List<SavedAddressSpec>? savedAddresses,
    Map<String, int>? invoiceRatings,
    bool? coreOnline,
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
      savedAddresses: savedAddresses ?? this.savedAddresses,
      invoiceRatings: invoiceRatings ?? this.invoiceRatings,
      coreOnline: coreOnline ?? this.coreOnline,
    );
  }
}
