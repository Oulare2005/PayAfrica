import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _pinKey = 'auth.pin';
  static const _loggedKey = 'auth.logged';
  static const defaultPin = '1234';

  static Future<String> getPin() async {
    final p = await SharedPreferences.getInstance();
    return p.getString(_pinKey) ?? defaultPin;
  }

  static Future<void> setPin(String pin) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_pinKey, pin);
  }

  static Future<bool> signIn(String pin) async {
    final saved = await getPin();
    if (pin == saved) {
      final p = await SharedPreferences.getInstance();
      await p.setBool(_loggedKey, true);
      return true;
    }
    return false;
  }

  static Future<void> signOut() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_loggedKey, false);
  }

  static Future<bool> isLoggedIn() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_loggedKey) ?? false;
  }
}
