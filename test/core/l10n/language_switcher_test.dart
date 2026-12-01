import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/user_role.dart';
import 'package:pos_saas_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:pos_saas_app/features/settings/presentation/widgets/language_picker_dialog.dart';

import '../../helpers/auth_fakes.dart';
import '../../helpers/realtime_fakes.dart';
import 'locale_controller_test.dart';

class _LocalizedSettingsHost extends ConsumerWidget {
  const _LocalizedSettingsHost();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeControllerProvider.select((c) => c.locale));
    return MaterialApp(
      theme: AppTheme.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: const Scaffold(body: SettingsScreen()),
    );
  }
}

void main() {
  testWidgets(
    'SettingsScreen switches between Vietnamese and English and persists selection',
    (tester) async {
      final localeStorage = MemoryLocalePreferenceStorage();
      final authRepo = FakeAuthRepository()
        ..restoreResult = Success(
          makeAuthSession(role: UserRole.waiter, permissions: const {}),
        );
      final auth = makeController(authRepository: authRepo);
      await auth.restore();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith((_) => auth),
            realtimePreferenceStorageProvider.overrideWithValue(
              MemoryRealtimePreferenceStorage(),
            ),
            localePreferenceStorageProvider.overrideWithValue(localeStorage),
          ],
          child: const _LocalizedSettingsHost(),
        ),
      );
      await tester.pumpAndSettle();

      // Default Vietnamese labels.
      expect(find.text('Ứng dụng'), findsOneWidget);
      expect(find.text('Ngôn ngữ'), findsOneWidget);
      expect(find.text('Tiếng Việt'), findsOneWidget);
      expect(find.text('Phiên bản'), findsOneWidget);

      // Switch to English.
      await tester.ensureVisible(
        find.byKey(const ValueKey('settings-language-tile')),
      );
      await tester.tap(find.byKey(const ValueKey('settings-language-tile')));
      await tester.pumpAndSettle();

      expect(find.text('Chọn ngôn ngữ'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('language-option-en')));
      await tester.pumpAndSettle();

      expect(localeStorage.value, 'en');
      expect(find.text('App'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);
      expect(find.text('Version'), findsOneWidget);

      // Switch back to Vietnamese.
      await tester.tap(find.byKey(const ValueKey('settings-language-tile')));
      await tester.pumpAndSettle();
      expect(find.text('Choose language'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('language-option-vi')));
      await tester.pumpAndSettle();

      expect(localeStorage.value, 'vi');
      expect(find.text('Ứng dụng'), findsOneWidget);
      expect(find.text('Ngôn ngữ'), findsOneWidget);
      expect(find.text('Tiếng Việt'), findsOneWidget);
    },
  );

  testWidgets('LanguagePickerDialog fits 320px at 200% text scale', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 720);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('vi'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(2.0)),
          child: child!,
        ),
        home: Scaffold(
          body: LanguagePickerDialog(
            currentLocale: const Locale('vi'),
            onSelected: (_) {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('language-option-vi')), findsOneWidget);
    expect(find.byKey(const ValueKey('language-option-en')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
