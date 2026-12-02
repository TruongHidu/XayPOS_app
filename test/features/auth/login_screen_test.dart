import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/features/auth/presentation/screens/login_screen.dart';

import '../../helpers/auth_fakes.dart';

void main() {
  testWidgets(
    'keeps email and password field state and focus when soft keyboard opens on phone',
    (tester) async {
      final authController = makeController();
      final insets = ValueNotifier<double>(0);
      addTearDown(insets.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith((ref) => authController),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            locale: const Locale('vi'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: ValueListenableBuilder<double>(
              valueListenable: insets,
              builder: (context, bottomInset, child) {
                return MediaQuery(
                  data: MediaQueryData(
                    size: const Size(390, 844),
                    viewInsets: EdgeInsets.only(bottom: bottomInset),
                  ),
                  child: child!,
                );
              },
              child: const LoginScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tap email field while keyboard is closed.
      final emailEditableFinder = find.descendant(
        of: find.byKey(const Key('email-field')),
        matching: find.byType(EditableText),
      );
      await tester.tap(find.byKey(const Key('email-field')));
      await tester.pump();

      final emailStateBefore = tester.state<EditableTextState>(
        emailEditableFinder,
      );
      expect(emailStateBefore.widget.focusNode.hasFocus, isTrue);

      // Simulate soft keyboard opening.
      insets.value = 300;
      await tester.pump();

      final emailStateAfter = tester.state<EditableTextState>(
        emailEditableFinder,
      );
      expect(identical(emailStateBefore, emailStateAfter), isTrue);
      expect(emailStateAfter.widget.focusNode.hasFocus, isTrue);

      // Close keyboard and verify password field as well.
      insets.value = 0;
      await tester.pump();

      final passwordEditableFinder = find.descendant(
        of: find.byKey(const Key('password-field')),
        matching: find.byType(EditableText),
      );
      await tester.tap(find.byKey(const Key('password-field')));
      await tester.pump();

      final passwordStateBefore = tester.state<EditableTextState>(
        passwordEditableFinder,
      );
      expect(passwordStateBefore.widget.focusNode.hasFocus, isTrue);

      insets.value = 300;
      await tester.pump();

      final passwordStateAfter = tester.state<EditableTextState>(
        passwordEditableFinder,
      );
      expect(identical(passwordStateBefore, passwordStateAfter), isTrue);
      expect(passwordStateAfter.widget.focusNode.hasFocus, isTrue);
    },
  );
}
