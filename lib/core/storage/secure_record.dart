import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:synchronized/synchronized.dart';

/// Serialize migration and writes across all callers of the same record.
class SecureRecord {
  SecureRecord(this.key, this.legacyKeys);

  static const legacyKycKey = 'user_verification_data_v1';
  static final kyc = SecureRecord('kyc_v1', [legacyKycKey]);

  final String key;
  final List<String> legacyKeys;
  final _lock = Lock();
  static const _storage = FlutterSecureStorage();

  Future<void> _removeLegacy(SharedPreferences prefs) async {
    for (final name in legacyKeys) {
      if (prefs.containsKey(name) && !await prefs.remove(name)) {
        throw StateError('Cannot remove legacy data');
      }
    }
  }

  Future<String?> read(String? Function(SharedPreferences) migrate) =>
      _lock.synchronized(() async {
        final prefs = await SharedPreferences.getInstance();
        final current = await _storage.read(key: key);
        if (!legacyKeys.any(prefs.containsKey)) return current;
        final value = current ?? migrate(prefs);
        if (current == null && value != null) {
          await _storage.write(key: key, value: value);
        }
        await _removeLegacy(prefs);
        return value;
      });

  Future<void> write(String value) => _lock.synchronized(() async {
    await _storage.write(key: key, value: value);
    await _removeLegacy(await SharedPreferences.getInstance());
  });

  Future<void> clear() => _lock.synchronized(() async {
    await _removeLegacy(await SharedPreferences.getInstance());
    await _storage.delete(key: key);
  });
}
