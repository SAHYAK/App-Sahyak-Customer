import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Native Android intent bridge with clipboard + SnackBar fallbacks for unit tests and emulators.
class DeviceIntentBridge {
  static const MethodChannel _channel = MethodChannel('in.sahyak/device_bridge');

  static Future<bool> dialPhone(String phone) async {
    try {
      return await _channel.invokeMethod<bool>('dialPhone', {'phone': phone}) ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  static Future<bool> openUrl(String url) async {
    try {
      return await _channel.invokeMethod<bool>('openUrl', {'url': url}) ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  static Future<bool> shareText({required String subject, required String text}) async {
    try {
      return await _channel.invokeMethod<bool>('shareText', {'subject': subject, 'text': text}) ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  static Future<void> dialPhoneWithFeedback(BuildContext context, String phone, String label) async {
    final launched = await dialPhone(phone);
    if (launched || !context.mounted) return;
    await Clipboard.setData(ClipboardData(text: phone));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('No dialer available. Copied $label number ($phone).')),
    );
  }

  static Future<void> openWhatsAppWithFeedback(
    BuildContext context, {
    String? phoneDigits,
    required String message,
    required String fallbackNotice,
  }) async {
    final encoded = Uri.encodeComponent(message);
    final url = phoneDigits != null && phoneDigits.isNotEmpty
        ? 'https://wa.me/$phoneDigits?text=$encoded'
        : 'https://wa.me/?text=$encoded';
    final launched = await openUrl(url);
    if (launched || !context.mounted) return;
    await Clipboard.setData(ClipboardData(text: message));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(fallbackNotice)));
  }

  static Future<void> shareWithFallback(
    BuildContext context, {
    required String subject,
    required String text,
    required String fallbackNotice,
  }) async {
    final shared = await shareText(subject: subject, text: text);
    if (shared || !context.mounted) return;
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(fallbackNotice)));
  }
}
