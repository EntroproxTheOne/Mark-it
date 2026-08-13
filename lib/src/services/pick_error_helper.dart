import 'dart:io';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

/// User-friendly copy for gallery / camera / file-picker failures.
class PickErrorHelper {
  static bool isAccessError(Object error) {
    final m = error.toString().toLowerCase();
    return m.contains('permission') ||
        m.contains('access') ||
        m.contains('denied') ||
        m.contains('not authorized') ||
        m.contains('photo library');
  }

  static String message(Object error, {bool file = false}) {
    if (isAccessError(error)) {
      return 'Photo access is needed. Tap Retry to allow access.';
    }
    final m = error.toString().toLowerCase();
    if (m.contains('camera')) {
      return 'Camera access is needed. Tap Retry to allow access.';
    }
    return file ? "Couldn't open that file." : "Couldn't open your photo.";
  }

  /// Requests gallery-related permissions on Android before retrying a pick.
  static Future<bool> requestGalleryAccess() async {
    if (!Platform.isAndroid) return true;

    final photos = await Permission.photos.request();
    if (photos.isGranted || photos.isLimited) return true;

    // Pre-Android 13 storage fallback.
    final storage = await Permission.storage.request();
    return storage.isGranted;
  }

  static Future<bool> requestCameraAccess() async {
    final camera = await Permission.camera.request();
    return camera.isGranted;
  }

  static void show(
    BuildContext context, {
    required String text,
  }) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  static void showWithRetry(
    BuildContext context, {
    required String text,
    required Future<void> Function() onRetry,
  }) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        duration: const Duration(seconds: 6),
        action: SnackBarAction(
          label: 'Retry',
          onPressed: () {
            onRetry();
          },
        ),
      ),
    );
  }
}
