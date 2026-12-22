import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStore {
  static const _storage = FlutterSecureStorage(aOptions: AndroidOptions());
  static const _accessKey = "access_token";
  static const _refreshKey = "refresh_token";

  static Future<void> save(String access, String refresh) async {
    await _storage.write(key: _accessKey, value: access);
    if (refresh.isNotEmpty) {
      await _storage.write(key: _refreshKey, value: refresh);
    }
  }

  static Future<String?> access() => _storage.read(key: _accessKey);
  static Future<String?> refresh() => _storage.read(key: _refreshKey);

  static Future<void> clear() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}
