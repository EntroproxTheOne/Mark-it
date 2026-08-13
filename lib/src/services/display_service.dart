import 'package:flutter/services.dart';

/// Android display mode helpers (e.g. 90/120 Hz on supported devices).
class DisplayService {
  static const _channel = MethodChannel('com.markit/display');

  static Future<void> preferHighestRefreshRate() async {
    try {
      await _channel.invokeMethod<void>('preferHighestRefreshRate');
    } catch (_) {}
  }
}
