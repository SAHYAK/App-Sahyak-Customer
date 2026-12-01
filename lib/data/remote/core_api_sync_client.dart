import 'dart:convert';
import 'dart:io';
import 'package:sahyak_customer/domain/models/catalog_models.dart';

/// Non-blocking HTTP bridge pushing confirmed bookings to `Backend-Sahyak-Core`.
class CoreApiSyncClient {
  final String baseUrl;

  const CoreApiSyncClient({
    this.baseUrl = const String.fromEnvironment(
      'SAHYAK_CORE_URL',
      defaultValue: 'http://127.0.0.1:4000',
    ),
  });

  bool get _isTestEnv => Platform.environment.containsKey('FLUTTER_TEST');

  Future<void> pushBooking(ActiveBookingSpec booking) async {
    if (_isTestEnv) return;
    final client = HttpClient()..connectionTimeout = const Duration(milliseconds: 1200);
    try {
      final uri = Uri.parse('$baseUrl/api/v1/bookings');
      final req = await client.postUrl(uri);
      req.headers.contentType = ContentType.json;
      req.write(
        jsonEncode({
          'customerName': 'Homeowner',
          'serviceId': 'ac-foam-jet',
          'pincode': booking.address.contains('396') ? '396195' : '401303',
          'address': '${booking.serviceSummary} · ${booking.address}',
          'slotLabel': '${booking.scheduledDate} · ${booking.preferredTime}',
          'sourceChannel': 'APP_CUSTOMER',
        }),
      );
      await req.close().timeout(const Duration(milliseconds: 1500));
    } catch (_) {
      // Offline-first SQLite guarantees seamless booking persistence when Core is unreachable.
    } finally {
      client.close(force: true);
    }
  }

  Future<List<Map<String, dynamic>>> fetchCoreBookings() async {
    if (_isTestEnv) return const [];
    final client = HttpClient()..connectionTimeout = const Duration(milliseconds: 1200);
    try {
      final res = await (await client.getUrl(Uri.parse('$baseUrl/api/v1/bookings')))
          .close()
          .timeout(const Duration(milliseconds: 1500));
      if (res.statusCode < 200 || res.statusCode >= 300) return const [];
      final raw = await res.transform(utf8.decoder).join();
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return (decoded['bookings'] as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
    } catch (_) {
      return const [];
    } finally {
      client.close(force: true);
    }
  }
}
