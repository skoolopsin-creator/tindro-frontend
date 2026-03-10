import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_windowmanager/flutter_windowmanager.dart';

typedef ScreenshotHandler = void Function();

class SecureScreen {
  static const MethodChannel _channel =
      MethodChannel('secure_screen');

  static ScreenshotHandler? _onScreenshot;
  static bool _enabled = false;

  static Future<void> enable({
    ScreenshotHandler? onScreenshot,
  }) async {
    if (_enabled) return;
    _enabled = true;
    _onScreenshot = onScreenshot;

    // 🔒 ANDROID
    if (Platform.isAndroid) {
      await FlutterWindowManager.addFlags(
        FlutterWindowManager.FLAG_SECURE,
      );
    }

    // 🍎 iOS
    if (Platform.isIOS) {
      _channel.setMethodCallHandler(_handleNativeCall);
      await _channel.invokeMethod('startListening');
    }
  }

  static Future<void> disable() async {
    if (!_enabled) return;
    _enabled = false;

    if (Platform.isAndroid) {
      await FlutterWindowManager.clearFlags(
        FlutterWindowManager.FLAG_SECURE,
      );
    }

    if (Platform.isIOS) {
      await _channel.invokeMethod('stopListening');
    }

    _onScreenshot = null;
  }

  static Future<void> _handleNativeCall(MethodCall call) async {
    if (call.method == 'screenshotTaken') {
      _onScreenshot?.call();
    }
  }
}
