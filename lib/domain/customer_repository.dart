// Pure Dart repository port for App-Sahyak-Customer.
// Implementations live in `data/`. Bound in `di/composition_root.dart`.

import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/domain/models/customer_address_spec.dart';

abstract interface class CustomerRepository {
  Future<List<CartLineItem>> loadCart();

  Future<void> saveCart(List<CartLineItem> items);

  Future<List<ActiveBookingSpec>> loadBookings();

  Future<void> saveBooking(ActiveBookingSpec booking);

  Future<void> replaceBooking(String oldBookingId, ActiveBookingSpec updated);

  Future<List<SavedAddressSpec>> loadAddresses();

  Future<void> saveAddresses(List<SavedAddressSpec> addresses);

  Future<Map<String, int>> loadRatings();

  Future<void> saveRating(String invoiceNumber, int stars);
}
