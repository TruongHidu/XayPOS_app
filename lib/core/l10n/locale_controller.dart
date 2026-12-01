import 'package:flutter/widgets.dart';

import 'app_l10n.dart';
import 'locale_preference_storage.dart';

class LocaleController extends ChangeNotifier {
  LocaleController({
    required this.storage,
    this.defaultLocale = AppLocaleConfig.defaultLocale,
  }) : _locale = defaultLocale {
    AppLocaleState.setCurrent(_locale);
  }

  final LocalePreferenceStorage storage;
  final Locale defaultLocale;

  Locale _locale;
  bool _disposed = false;
  bool loaded = false;
  bool saving = false;
  String? error;
  Future<void>? _loading;

  Locale get locale => _locale;
  AppLocalizations get l10n => l10nFor(_locale);

  Future<void> load() {
    if (_disposed || loaded) return Future.value();
    return _loading ??= _restore();
  }

  Future<void> _restore() async {
    try {
      final code = await storage.readLanguageCode();
      if (_disposed) return;
      _locale = AppLocaleConfig.parseCode(code) ?? defaultLocale;
    } catch (_) {
      if (_disposed) return;
      _locale = defaultLocale;
      error = l10nFor(defaultLocale).settingsLanguageReadError;
    }
    if (_disposed) return;
    AppLocaleState.setCurrent(_locale);
    loaded = true;
    notifyListeners();
  }

  Future<void> setLocale(Locale next) async {
    final supported = AppLocaleConfig.parseCode(next.languageCode);
    if (_disposed ||
        saving ||
        supported == null ||
        _locale.languageCode == supported.languageCode) {
      return;
    }
    _locale = supported;
    AppLocaleState.setCurrent(supported);
    saving = true;
    error = null;
    notifyListeners();
    try {
      await storage.writeLanguageCode(supported.languageCode);
    } catch (_) {
      if (_disposed) return;
      error = l10nFor(supported).settingsLanguageSaveError;
    } finally {
      if (!_disposed) {
        saving = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    super.dispose();
  }
}
