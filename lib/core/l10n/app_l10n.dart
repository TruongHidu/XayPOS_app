import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';

export '../../l10n/generated/app_localizations.dart';

abstract final class AppLocaleConfig {
  static const defaultLocale = Locale('vi');
  static const supportedLocales = [Locale('vi'), Locale('en')];

  static Locale? parseCode(String? code) => switch (code?.trim().toLowerCase()) {
    'vi' => const Locale('vi'),
    'en' => const Locale('en'),
    _ => null,
  };
}

abstract final class AppLocaleState {
  static Locale _current = AppLocaleConfig.defaultLocale;

  static Locale get current => _current;

  static void setCurrent(Locale locale) {
    _current =
        AppLocaleConfig.parseCode(locale.languageCode) ??
        AppLocaleConfig.defaultLocale;
  }

  static void reset() {
    _current = AppLocaleConfig.defaultLocale;
  }
}

/// Looks up [AppLocalizations] without a [BuildContext] (useful for error
/// mappers and controllers).
AppLocalizations l10nFor(Locale locale) => lookupAppLocalizations(
  AppLocaleConfig.parseCode(locale.languageCode) ??
      AppLocaleConfig.defaultLocale,
);

/// Active localizations for non-widget layers (e.g. `ApiErrorMapper`,
/// controllers, realtime notices).
AppLocalizations get currentL10n => l10nFor(AppLocaleState.current);

/// Native language label shown to users regardless of active locale.
String localeNativeName(Locale locale) => switch (locale.languageCode) {
  'en' => 'English',
  _ => 'Tiếng Việt',
};

extension AppL10nContext on BuildContext {
  /// Safe accessor: falls back to Vietnamese when a widget test mounts a
  /// minimal [MaterialApp] without [AppLocalizations.localizationsDelegates].
  AppLocalizations get l10n =>
      AppLocalizations.of(this) ??
      lookupAppLocalizations(AppLocaleConfig.defaultLocale);
}
