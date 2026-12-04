import 'dart:convert';

import 'package:sahyak_customer/domain/catalog_data_services.dart';
import 'package:sahyak_customer/domain/models/catalog_models.dart';
import 'package:sahyak_customer/domain/models/customer_address_spec.dart';

/// Maps Customer domain entities to SQLite rows (`cart_items`, `bookings_cache`, `saved_addresses`).
class CustomerStorageMapper {
  static Map<String, Object?> cartLineToDbRow(CartLineItem line) {
    final now = DateTime.now();
    return {
      'service_id': line.service.id,
      'title': line.service.title,
      'price_inr': line.service.price,
      'quantity': line.quantity,
      'updated_at_iso': now.toUtc().toIso8601String(),
      'updated_at': now.millisecondsSinceEpoch,
    };
  }

  static CartLineItem? cartLineFromDbRow(Map<String, Object?> row) {
    final id = row['service_id'] as String?;
    if (id == null) return null;
    final quantity = (row['quantity'] as num?)?.toInt() ?? 1;
    for (final svc in kAllServices) {
      if (svc.id == id) {
        return CartLineItem(service: svc, quantity: quantity);
      }
    }
    return CartLineItem(
      service: ServiceItemSpec(
        id: id,
        categoryId: 'plumbing',
        subCategoryId: 'plumb_tap',
        title: (row['title'] as String?) ?? 'Plumbing Service',
        price: (row['price_inr'] as num?)?.toInt() ?? 0,
        imageAsset: 'assets/images/plumbing_service.jpg',
        description: '',
      ),
      quantity: quantity,
    );
  }

  static Map<String, Object?> bookingToDbRow(ActiveBookingSpec booking) {
    final payload = {
      'serviceSummary': booking.serviceSummary,
      'preferredTime': booking.preferredTime,
      'address': booking.address,
      'proName': booking.proName,
      'proMeta': booking.proMeta,
      'paymentMethod': booking.paymentMethod,
      'itemCount': booking.itemCount,
      'startOtp': booking.startOtp,
      'problemPhotoAsset': booking.problemPhotoAsset,
      'problemNote': booking.problemNote,
      'assignedTrades': booking.assignedTrades,
      'isPaid': booking.isPaid,
    };
    final now = DateTime.now();
    return {
      'id': booking.bookingId,
      'supabase_id': 'sb_${booking.bookingId.toLowerCase()}',
      'territory_code': booking.address.contains('396') ? '396195-Vapi' : '401303-Virar',
      'category': 'booking',
      'status': booking.status,
      'scheduled_at': booking.scheduledDate,
      'total_inr': booking.totalAmount,
      'payload_json': jsonEncode(payload),
      'sync_status': 'SYNCED',
      'updated_at_iso': now.toUtc().toIso8601String(),
      'updated_at': now.millisecondsSinceEpoch,
    };
  }

  static ActiveBookingSpec bookingFromDbRow(Map<String, Object?> row) {
    final payload = jsonDecode(row['payload_json']! as String) as Map<String, dynamic>;
    final tradesRaw = payload['assignedTrades'];
    final assignedTrades = tradesRaw is List ? tradesRaw.whereType<String>().toList() : const <String>[];
    return ActiveBookingSpec(
      bookingId: row['id']! as String,
      serviceSummary: payload['serviceSummary'] as String,
      scheduledDate: row['scheduled_at']! as String,
      preferredTime: payload['preferredTime'] as String,
      address: payload['address'] as String,
      proName: payload['proName'] as String,
      proMeta: payload['proMeta'] as String,
      paymentMethod: payload['paymentMethod'] as String,
      totalAmount: (row['total_inr'] as num).toInt(),
      itemCount: (payload['itemCount'] as num).toInt(),
      startOtp: payload['startOtp'] as String,
      status: row['status']! as String,
      problemPhotoAsset: (payload['problemPhotoAsset'] as String?) ?? '',
      problemNote: (payload['problemNote'] as String?) ?? '',
      assignedTrades: assignedTrades,
      isPaid: (payload['isPaid'] as bool?) ?? false,
    );
  }

  static Map<String, Object?> addressToDbRow(SavedAddressSpec addr) {
    final now = DateTime.now();
    return {
      'id': addr.id,
      'supabase_id': 'sb_${addr.id.toLowerCase()}',
      'label': addr.tag,
      'street': addr.street,
      'area': addr.area,
      'city': addr.cityPincode,
      'pincode': addr.phone,
      'is_default': addr.isDefault ? 1 : 0,
      'sync_status': 'SYNCED',
      'updated_at_iso': now.toUtc().toIso8601String(),
      'updated_at': now.millisecondsSinceEpoch,
    };
  }

  static SavedAddressSpec addressFromDbRow(Map<String, Object?> row) {
    return SavedAddressSpec(
      id: row['id']! as String,
      tag: row['label']! as String,
      street: row['street']! as String,
      area: row['area']! as String,
      cityPincode: row['city']! as String,
      phone: row['pincode']! as String,
      isDefault: (row['is_default'] as num?)?.toInt() == 1,
    );
  }
}
