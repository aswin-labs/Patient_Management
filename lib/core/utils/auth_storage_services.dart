import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthStorageService {
  static const _kTokenKey = 'auth_token';

  // Create one instance of secure storage
  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true, // Secure storage in Android
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  /// Save token
  Future<void> saveToken(String token) async {
    try {
      await _storage.write(key: _kTokenKey, value: token);
      debugPrint(" Token saved");
    } catch (e) {
      debugPrint("Error saving token: $e");
    }
  }

  /// Get stored token
  Future<String?> getToken() async {
    try {
      return await _storage.read(key: _kTokenKey);
    } catch (e) {
      return null;
    }
  }

  /// Delete token only
  Future<void> deleteToken() async {
    try {
      await _storage.delete(key: _kTokenKey);
      debugPrint(" Token deleted");
    } catch (e) {
      debugPrint(" Error deleting token: $e");
    }
  }

  /// Clear all secure storage (logout completely)
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
      debugPrint(" Storage cleared");
    } catch (e) {
      debugPrint(" Error clearing storage: $e");
    }
  }
}
