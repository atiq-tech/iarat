import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persistent customer authentication data shared by app screens.
class AuthSession {
  AuthSession._();

  static const _tokenKey = 'auth_token';
  static const _userDataKey = 'auth_user_data';

  static Future<void> saveLogin({
    required String token,
    required Map<String, dynamic> userData,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_tokenKey, token);
    await preferences.setString(_userDataKey, jsonEncode(userData));
  }

  static Future<String?> getToken() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getString(_tokenKey);
  }

  static Future<Map<String, dynamic>?> getUserData() async {
    if (!await isLoggedIn()) return null;
    final preferences = await SharedPreferences.getInstance();
    final value = preferences.getString(_userDataKey);
    if (value == null) return null;
    try {
      final decoded = jsonDecode(value);
      return decoded is Map<String, dynamic> ? decoded : null;
    } on FormatException {
      return null;
    }
  }

  static Future<bool> isLoggedIn() async {
    final preferences = await SharedPreferences.getInstance();
    final token = preferences.getString(_tokenKey);
    if (token == null || token.isEmpty) return false;

    final expiresAt = _readTokenExpiry(token);
    if (expiresAt != null && DateTime.now().millisecondsSinceEpoch ~/ 1000 >= expiresAt) {
      await clear();
      return false;
    }
    return true;
  }

  static Future<void> clear() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_tokenKey);
    await preferences.remove(_userDataKey);
  }

  static int? _readTokenExpiry(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final normalized = base64Url.normalize(parts[1]);
      final payload = jsonDecode(utf8.decode(base64Url.decode(normalized)));
      final expiry = payload is Map ? payload['exp'] : null;
      return expiry is num ? expiry.toInt() : int.tryParse(expiry?.toString() ?? '');
    } catch (_) {
      return null;
    }
  }
}
