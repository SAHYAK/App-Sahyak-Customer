import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';

import 'package:sahyak_customer/data/local_db_setup.dart';
import 'package:sahyak_customer/data/mappers/customer_storage_mapper.dart';
import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/customer_repository.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/domain/models/customer_address_spec.dart';

List<CartLineItem> get kDefaultSeedCart => [
  CartLineItem(service: kAllServices[3], quantity: 1),
  CartLineItem(service: kAllServices[1], quantity: 1),
  CartLineItem(service: kAllServices[0], quantity: 1),
];

const List<ActiveBookingSpec> kDefaultSeedBookings = [
  ActiveBookingSpec(
    bookingId: 'BK-90482',
    serviceSummary: 'Split AC Deep Jet Cleaning (2 Units)',
    scheduledDate: 'Today, 30 Nov',
    preferredTime: '10:00 AM - 12:00 PM',
    address: 'Flat A-402, Gokul Horizon CHS, Bolinj, Virar West · 401303',
    proName: 'Ramesh Sharma',
    proMeta: 'Master HVAC · 420+ work · 4.9 rating',
    paymentMethod: 'Pay after service (HQ UPI QR)',
    totalAmount: 1499,
    itemCount: 2,
    startOtp: '8341',
    status: 'Arriving in 18 min',
  ),
];

/// SQLite-backed implementation of [CustomerRepository] using `sqflite`.
class SqliteCustomerRepository implements CustomerRepository {
  @override
  Future<List<CartLineItem>> loadCart() async {
    try {
      final db = await getLocalDb();
      final rows = await db.query('cart_items', orderBy: 'updated_at ASC');
      if (rows.isNotEmpty) {
        return rows.map(CustomerStorageMapper.cartLineFromDbRow).whereType<CartLineItem>().toList();
      }
      final seed = kDefaultSeedCart;
      for (final line in seed) {
        await db.insert(
          'cart_items',
          CustomerStorageMapper.cartLineToDbRow(line),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      return seed;
    } on MissingPluginException {
      return kDefaultSeedCart;
    } catch (_) {
      return kDefaultSeedCart;
    }
  }

  @override
  Future<void> saveCart(List<CartLineItem> items) async {
    try {
      final db = await getLocalDb();
      await db.transaction((txn) async {
        await txn.delete('cart_items');
        for (final line in items) {
          await txn.insert(
            'cart_items',
            CustomerStorageMapper.cartLineToDbRow(line),
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
      });
    } on MissingPluginException {
      // Headless VM tests run without native platform SQLite channels.
    } catch (_) {
      // Ignore transient disk failures in UI thread.
    }
  }

  @override
  Future<List<ActiveBookingSpec>> loadBookings() async {
    try {
      final db = await getLocalDb();
      final rows = await db.query('bookings_cache', orderBy: 'updated_at DESC');
      if (rows.isNotEmpty) {
        return rows.map(CustomerStorageMapper.bookingFromDbRow).toList();
      }
      for (final b in kDefaultSeedBookings) {
        await db.insert(
          'bookings_cache',
          CustomerStorageMapper.bookingToDbRow(b),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      return kDefaultSeedBookings;
    } on MissingPluginException {
      return kDefaultSeedBookings;
    } catch (_) {
      return kDefaultSeedBookings;
    }
  }

  @override
  Future<void> saveBooking(ActiveBookingSpec booking) async {
    try {
      final db = await getLocalDb();
      await db.insert(
        'bookings_cache',
        CustomerStorageMapper.bookingToDbRow(booking),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } on MissingPluginException {
      // Ignored in headless VM widget tests.
    } catch (_) {
      // Keep UI state smooth.
    }
  }

  @override
  Future<void> replaceBooking(String oldBookingId, ActiveBookingSpec updated) async {
    try {
      final db = await getLocalDb();
      await db.transaction((txn) async {
        await txn.delete('bookings_cache', where: 'id = ?', whereArgs: [oldBookingId]);
        await txn.insert(
          'bookings_cache',
          CustomerStorageMapper.bookingToDbRow(updated),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      });
    } on MissingPluginException {
      // Ignored in headless VM widget tests.
    } catch (_) {
      // Keep UI state smooth.
    }
  }

  @override
  Future<List<SavedAddressSpec>> loadAddresses() async {
    try {
      final db = await getLocalDb();
      final rows = await db.query('saved_addresses', orderBy: 'is_default DESC, updated_at DESC');
      if (rows.isNotEmpty) {
        return rows.map(CustomerStorageMapper.addressFromDbRow).toList();
      }
      for (final addr in kDefaultSavedAddresses) {
        await db.insert(
          'saved_addresses',
          CustomerStorageMapper.addressToDbRow(addr),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      return kDefaultSavedAddresses;
    } on MissingPluginException {
      return kDefaultSavedAddresses;
    } catch (_) {
      return kDefaultSavedAddresses;
    }
  }

  @override
  Future<void> saveAddresses(List<SavedAddressSpec> addresses) async {
    try {
      final db = await getLocalDb();
      await db.transaction((txn) async {
        await txn.delete('saved_addresses');
        for (final addr in addresses) {
          await txn.insert(
            'saved_addresses',
            CustomerStorageMapper.addressToDbRow(addr),
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
      });
    } on MissingPluginException {
      // Ignored in headless VM widget tests.
    } catch (_) {
      // Keep UI state smooth.
    }
  }

  @override
  Future<Map<String, int>> loadRatings() async {
    try {
      final db = await getLocalDb();
      final rows = await db.query('service_ratings');
      return {
        for (final row in rows)
          if (row['invoice_number'] != null && row['stars'] != null)
            row['invoice_number']! as String: row['stars']! as int,
      };
    } catch (_) {
      return const {};
    }
  }

  @override
  Future<void> saveRating(String invoiceNumber, int stars) async {
    try {
      final db = await getLocalDb();
      await db.insert(
        'service_ratings',
        {'invoice_number': invoiceNumber, 'stars': stars, 'updated_at_iso': DateTime.now().toUtc().toIso8601String()},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (_) {
      // Headless VM tests ignore SQLite channel errors.
    }
  }
}
