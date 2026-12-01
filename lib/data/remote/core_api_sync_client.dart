import 'dart:convert';
import 'dart:io';
import 'package:sahyak_customer/domain/models/catalog_models.dart';

class CoreBookingResult {
  final String bookingId;
  final String startOtp;
  final String status;

  const CoreBookingResult({
    required this.bookingId,
    required this.startOtp,
    required this.status,
  });
}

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

  String _inferServiceId(String summary) {
    final lower = summary.toLowerCase();
    if (lower.contains('solar')) return 'solar-surya-survey';
    if (lower.contains('mcb') || lower.contains('electric')) return 'elec-mcb-audit';
    if (lower.contains('plumb') || lower.contains('tap') || lower.contains('pipe')) {
      return 'plumb-leak-fix';
    }
    return 'ac-foam-jet';
  }

  Future<bool> checkHealth() async {
    if (_isTestEnv) return false;
    final client = HttpClient()..connectionTimeout = const Duration(milliseconds: 900);
    try {
      final res = await (await client.getUrl(Uri.parse('$baseUrl/health')))
          .close()
          .timeout(const Duration(milliseconds: 1200));
      return res.statusCode >= 200 && res.statusCode < 300;
    } catch (_) {
      return false;
    } finally {
      client.close(force: true);
    }
  }

  Future<CoreBookingResult?> pushBooking(
    ActiveBookingSpec booking, {
    String customerName = 'Homeowner',
    String? serviceId,
  }) async {
    if (_isTestEnv) return null;
    final client = HttpClient()..connectionTimeout = const Duration(milliseconds: 1200);
    try {
      final uri = Uri.parse('$baseUrl/api/v1/bookings');
      final req = await client.postUrl(uri);
      req.headers.contentType = ContentType.json;
      final isVapi = booking.address.contains('396') || booking.address.toLowerCase().contains('vapi');
      req.write(
        jsonEncode({
          'customerName': customerName,
          'serviceId': serviceId ?? _inferServiceId(booking.serviceSummary),
          'serviceTitle': booking.serviceSummary,
          'amountInr': booking.totalAmount,
          'city': isVapi ? 'Vapi' : 'Virar',
          'pincode': isVapi ? '396195' : '401303',
          'address': booking.address,
          'slotLabel': '${booking.scheduledDate} · ${booking.preferredTime}',
          'sourceChannel': 'APP_CUSTOMER',
        }),
      );
      final res = await req.close().timeout(const Duration(milliseconds: 1500));
      if (res.statusCode < 200 || res.statusCode >= 300) return null;
      final decoded = jsonDecode(await res.transform(utf8.decoder).join()) as Map<String, dynamic>;
      final created = decoded['booking'] as Map<String, dynamic>?;
      final id = created?['id'] as String?;
      if (id == null || id.isEmpty) return null;
      return CoreBookingResult(
        bookingId: id,
        startOtp: created?['startOtp'] as String? ?? booking.startOtp,
        status: created?['status'] as String? ?? 'DISPATCHED',
      );
    } catch (_) {
      // Offline-first SQLite guarantees seamless booking persistence when Core is unreachable.
      return null;
    } finally {
      client.close(force: true);
    }
  }

  Future<void> pushRating(String bookingId, int stars) async {
    if (_isTestEnv || !bookingId.startsWith('BK-')) return;
    final client = HttpClient()..connectionTimeout = const Duration(milliseconds: 1200);
    try {
      final req = await client.postUrl(Uri.parse('$baseUrl/api/v1/bookings/$bookingId/rate'));
      req.headers.contentType = ContentType.json;
      req.write(jsonEncode({'stars': stars}));
      await req.close().timeout(const Duration(milliseconds: 1500));
    } catch (_) {
      // Offline fallback remains stored in SQLite service_ratings.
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
