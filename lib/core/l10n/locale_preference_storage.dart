import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'app_l10n.dart';

abstract interface class LocalePreferenceStorage {
  Future<String?> readLanguageCode();
  Future<void> writeLanguageCode(String code);
}

/// Device preference has its own key and survives logout; it contains no
/// session data.
class SecureLocalePreferenceStorage implements LocalePreferenceStorage {
  SecureLocalePreferenceStorage({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(resetOnError: true),
          );

  final FlutterSecureStorage _storage;
  static const _key = 'preferences.locale.v1';

  @override
  Future<String?> readLanguageCode() async {
    final raw = await _storage.read(key: _key);
    return AppLocaleConfig.parseCode(raw)?.languageCode;
  }

  @override
  Future<void> writeLanguageCode(String code) =>
      _storage.write(key: _key, value: code);
}
