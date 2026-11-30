# HANDOFF: 001-sqlite-persistence / 1-repository

## Scope
- Pure Dart `CustomerRepository` port and `SavedAddressSpec` domain model.
- `CustomerStorageMapper` and `SqliteCustomerRepository` backed by `sqflite` tables (`saved_addresses`, `cart_items`, `bookings_cache`).
- Wire `customerRepositoryProvider` in `di/composition_root.dart` and `CustomerSessionNotifier` + `ManageAddressesScreen`.
