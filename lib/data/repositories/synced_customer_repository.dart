import 'package:sahyak_customer/data/remote/core_api_sync_client.dart';
import 'package:sahyak_customer/domain/customer_repository.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/domain/models/customer_address_spec.dart';

/// Offline-first decorator persisting to local SQLite and syncing to `Backend-Sahyak-Core`.
class SyncedCustomerRepository implements CustomerRepository {
  final CustomerRepository _local;
  final CoreApiSyncClient _remote;

  SyncedCustomerRepository(this._local, [this._remote = const CoreApiSyncClient()]);

  @override
  Future<List<CartLineItem>> loadCart() => _local.loadCart();

  @override
  Future<void> saveCart(List<CartLineItem> items) => _local.saveCart(items);

  @override
  Future<List<ActiveBookingSpec>> loadBookings() => _local.loadBookings();

  @override
  Future<void> saveBooking(ActiveBookingSpec booking) async {
    await _local.saveBooking(booking);
  }

  @override
  Future<void> replaceBooking(String oldBookingId, ActiveBookingSpec updated) =>
      _local.replaceBooking(oldBookingId, updated);

  @override
  Future<List<SavedAddressSpec>> loadAddresses() => _local.loadAddresses();

  @override
  Future<void> saveAddresses(List<SavedAddressSpec> addresses) => _local.saveAddresses(addresses);

  @override
  Future<Map<String, int>> loadRatings() => _local.loadRatings();

  @override
  Future<void> saveRating(String invoiceNumber, int stars) async {
    await _local.saveRating(invoiceNumber, stars);
    await _remote.pushRating(invoiceNumber, stars);
  }
}
