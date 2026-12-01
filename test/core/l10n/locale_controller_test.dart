import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/l10n/locale_controller.dart';
import 'package:pos_saas_app/core/l10n/locale_preference_storage.dart';

class MemoryLocalePreferenceStorage implements LocalePreferenceStorage {
  MemoryLocalePreferenceStorage([this.value]);

  String? value;
  int reads = 0;
  final writes = <String>[];
  Future<String?> Function()? onRead;
  Future<void> Function(String)? onWrite;

  @override
  Future<String?> readLanguageCode() async {
    reads++;
    return onRead == null ? value : onRead!();
  }

  @override
  Future<void> writeLanguageCode(String code) async {
    writes.add(code);
    await onWrite?.call(code);
    value = code;
  }
}

void main() {
  test('defaults to Vietnamese when storage is empty or invalid', () async {
    final empty = LocaleController(storage: MemoryLocalePreferenceStorage());
    addTearDown(empty.dispose);
    await empty.load();
    expect(empty.locale, const Locale('vi'));
    expect(empty.loaded, isTrue);
    expect(empty.error, isNull);

    final invalid = LocaleController(
      storage: MemoryLocalePreferenceStorage('fr'),
    );
    addTearDown(invalid.dispose);
    await invalid.load();
    expect(invalid.locale, const Locale('vi'));
    expect(invalid.loaded, isTrue);
    expect(invalid.error, isNull);
  });

  test('load restores saved English preference', () async {
    final storage = MemoryLocalePreferenceStorage('en');
    final controller = LocaleController(storage: storage);
    addTearDown(controller.dispose);

    await controller.load();
    expect(controller.locale, const Locale('en'));
    expect(controller.l10n.settingsLanguage, 'Language');
    expect(storage.reads, 1);
  });

  test('setLocale updates state, persists code, and updates l10n', () async {
    final storage = MemoryLocalePreferenceStorage();
    final controller = LocaleController(storage: storage);
    addTearDown(controller.dispose);
    await controller.load();

    await controller.setLocale(const Locale('en'));
    expect(controller.locale, const Locale('en'));
    expect(controller.l10n.settingsVersion, 'Version');
    expect(storage.writes, ['en']);
    expect(storage.value, 'en');
    expect(controller.saving, isFalse);
    expect(controller.error, isNull);
  });

  test('storage read and write errors set friendly error without throwing', () async {
    final failingRead = MemoryLocalePreferenceStorage()
      ..onRead = () async => throw Exception('read fail');
    final c1 = LocaleController(storage: failingRead);
    addTearDown(c1.dispose);
    await c1.load();
    expect(c1.locale, const Locale('vi'));
    expect(c1.loaded, isTrue);
    expect(c1.error, isNotNull);

    final failingWrite = MemoryLocalePreferenceStorage()
      ..onWrite = (_) async => throw Exception('write fail');
    final c2 = LocaleController(storage: failingWrite);
    addTearDown(c2.dispose);
    await c2.load();
    await c2.setLocale(const Locale('en'));
    expect(c2.locale, const Locale('en'));
    expect(c2.saving, isFalse);
    expect(c2.error, l10nFor(const Locale('en')).settingsLanguageSaveError);
  });

  test('dispose during pending async load does not notifyListeners', () async {
    final completer = Completer<String?>();
    final storage = MemoryLocalePreferenceStorage()
      ..onRead = () => completer.future;
    final controller = LocaleController(storage: storage);
    var notifications = 0;
    controller.addListener(() => notifications++);

    final loading = controller.load();
    controller.dispose();
    completer.complete('en');
    await loading;

    expect(notifications, 0);
  });
}
