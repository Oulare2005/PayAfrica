import 'package:flutter/services.dart';

class UssdLauncher {
  static const _channel = MethodChannel('com.payguinee.ussd');

  static Future<bool> sendUssd(String code) async {
    try {
      final ok = await _channel.invokeMethod<bool>('sendUssd', {'code': code});
      return ok ?? false;
    } on PlatformException {
      return false;
    }
  }
}
