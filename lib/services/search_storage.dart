import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SearchStorage {
  static const _storage = FlutterSecureStorage();
  static const _searchKey = 'last_search';

  static Future<void> saveSearch(String text) async {
    if (text.trim().isEmpty) {
      await _storage.delete(key: _searchKey);
    } else {
      await _storage.write(key: _searchKey, value: text);
    }
  }

  static Future<String?> loadSearch() async {
    return _storage.read(key: _searchKey);
  }

  static Future<void> clear() async {
    await _storage.delete(key: _searchKey);
  }
}