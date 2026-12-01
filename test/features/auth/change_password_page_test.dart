import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/change_password_input.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/domain/use_cases/change_password.dart';
import 'package:pos_saas_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pos_saas_app/features/auth/presentation/controllers/auth_state.dart';
import 'package:pos_saas_app/features/auth/presentation/screens/change_password_page.dart';
import 'package:pos_saas_app/features/auth/presentation/screens/login_screen.dart';

import '../../helpers/auth_fakes.dart';

class _ControlledChangePasswordRepo extends FakeAuthRepository {
  Completer<Result<void>>? pending;

  @override
  Future<Result<void>> changePassword(ChangePasswordInput input) {
    changePasswordCalls.add(input);
    if (pending != null) return pending!.future;
    return Future.value(changePasswordResult);
  }
}

Future<(ProviderContainer, AuthController, _ControlledChangePasswordRepo)>
_pumpPage(
  WidgetTester tester, {
  Locale locale = const Locale('vi'),
  Size size = const Size(800, 1200),
  _ControlledChangePasswordRepo? repo,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(AppLocaleState.reset);
  AppLocaleState.setCurrent(locale);

  final authRepo = repo ?? _ControlledChangePasswordRepo();
  final auth = makeController(authRepository: authRepo);
  await auth.login(
    const LoginCredentials(email: 'owner@example.com', password: 'password'),
  );

  final container = ProviderContainer(
    overrides: [
      authControllerProvider.overrideWith((ref) => auth),
      changePasswordUseCaseProvider.overrideWithValue(ChangePassword(authRepo)),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: AppTheme.light,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ChangePasswordPage(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (container, auth, authRepo);
}

Future<void> _tapSubmit(WidgetTester tester) async {
  final btn = find.byKey(const Key('change-password-submit-button'));
  await tester.ensureVisible(btn);
  await tester.pump();
  await tester.tap(btn);
  await tester.pump();
}

void main() {
  testWidgets('client validation catches empty, short, unchanged, mismatch', (
    tester,
  ) async {
    final (_, _, repo) = await _pumpPage(tester);

    // All empty
    await _tapSubmit(tester);
    expect(find.text('Vui lòng nhập mật khẩu hiện tại.'), findsOneWidget);
    expect(find.text('Vui lòng nhập mật khẩu mới.'), findsOneWidget);
    expect(find.text('Vui lòng xác nhận mật khẩu mới.'), findsOneWidget);
    expect(repo.changePasswordCalls, isEmpty);

    // Too short new password + mismatch
    await tester.enterText(
      find.byKey(const Key('change-password-current-field')),
      'OldPassword123!',
    );
    await tester.enterText(
      find.byKey(const Key('change-password-new-field')),
      'short',
    );
    await tester.enterText(
      find.byKey(const Key('change-password-confirm-field')),
      'different',
    );
    await _tapSubmit(tester);
    expect(find.text('Mật khẩu mới phải từ 8 đến 100 ký tự.'), findsOneWidget);
    expect(find.text('Mật khẩu xác nhận không khớp.'), findsOneWidget);
    expect(repo.changePasswordCalls, isEmpty);

    // New password identical to current password
    await tester.enterText(
      find.byKey(const Key('change-password-new-field')),
      'OldPassword123!',
    );
    await tester.enterText(
      find.byKey(const Key('change-password-confirm-field')),
      'OldPassword123!',
    );
    await _tapSubmit(tester);
    expect(
      find.text('Mật khẩu mới phải khác mật khẩu hiện tại.'),
      findsOneWidget,
    );
    expect(repo.changePasswordCalls, isEmpty);
  });

  testWidgets(
    'successful change disables button while loading and signs out with notice',
    (tester) async {
      final completer = Completer<Result<void>>();
      final repo = _ControlledChangePasswordRepo()..pending = completer;
      final (container, auth, _) = await _pumpPage(tester, repo: repo);

      await tester.enterText(
        find.byKey(const Key('change-password-current-field')),
        'OldPassword123!',
      );
      await tester.enterText(
        find.byKey(const Key('change-password-new-field')),
        'NewStrongPassword456!',
      );
      await tester.enterText(
        find.byKey(const Key('change-password-confirm-field')),
        'NewStrongPassword456!',
      );

      await _tapSubmit(tester);
      expect(find.text('Đang đổi mật khẩu…'), findsOneWidget);
      final submitButton = tester.widget<FilledButton>(
        find.byKey(const Key('change-password-submit-button')),
      );
      expect(submitButton.onPressed, isNull);
      expect(repo.changePasswordCalls, hasLength(1));
      expect(repo.changePasswordCalls.single.currentPassword, 'OldPassword123!');
      expect(
        repo.changePasswordCalls.single.newPassword,
        'NewStrongPassword456!',
      );
      expect(
        repo.changePasswordCalls.single.confirmNewPassword,
        'NewStrongPassword456!',
      );

      completer.complete(const Success(null));
      await tester.pumpAndSettle();

      expect(auth.state.status, AuthStatus.unauthenticated);
      expect(
        auth.state.notice,
        'Đổi mật khẩu thành công, vui lòng đăng nhập lại.',
      );

      // Verify LoginScreen renders the notice banner cleanly.
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.light,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const LoginScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('login-notice')), findsOneWidget);
      expect(
        find.text('Đổi mật khẩu thành công, vui lòng đăng nhập lại.'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'INVALID_CREDENTIALS maps to currentPassword field without signing out',
    (tester) async {
      final repo = _ControlledChangePasswordRepo()
        ..changePasswordResult = const Error(
          Failure(
            type: FailureType.invalidCredentials,
            code: 'INVALID_CREDENTIALS',
            message: 'Email hoặc mật khẩu không đúng.',
          ),
        );
      final (_, auth, _) = await _pumpPage(tester, repo: repo);

      await tester.enterText(
        find.byKey(const Key('change-password-current-field')),
        'WrongPass123!',
      );
      await tester.enterText(
        find.byKey(const Key('change-password-new-field')),
        'NewStrongPassword456!',
      );
      await tester.enterText(
        find.byKey(const Key('change-password-confirm-field')),
        'NewStrongPassword456!',
      );

      await _tapSubmit(tester);
      await tester.pumpAndSettle();

      expect(find.text('Mật khẩu hiện tại không đúng.'), findsOneWidget);
      expect(auth.state.status, AuthStatus.authenticated);
    },
  );

  testWidgets('VALIDATION_ERROR maps fieldErrors and 429 shows general banner', (
    tester,
  ) async {
    final repo = _ControlledChangePasswordRepo()
      ..changePasswordResult = const Error(
        Failure(
          type: FailureType.validation,
          code: 'VALIDATION_ERROR',
          message: 'Dữ liệu không hợp lệ',
          fieldErrors: {'newPassword': 'Mật khẩu mới quá yếu'},
        ),
      );
    await _pumpPage(tester, repo: repo);

    await tester.enterText(
      find.byKey(const Key('change-password-current-field')),
      'OldPassword123!',
    );
    await tester.enterText(
      find.byKey(const Key('change-password-new-field')),
      'NewStrongPassword456!',
    );
    await tester.enterText(
      find.byKey(const Key('change-password-confirm-field')),
      'NewStrongPassword456!',
    );

    await _tapSubmit(tester);
    await tester.pumpAndSettle();
    expect(find.text('Mật khẩu mới quá yếu'), findsOneWidget);

    // Now test 429 rate limit banner
    repo.changePasswordResult = const Error(
      Failure(
        type: FailureType.internal,
        code: 'LOGIN_TEMPORARILY_LOCKED',
        message: 'Bạn đã nhập sai quá nhiều lần. Vui lòng thử lại sau 15 phút.',
      ),
    );
    await _tapSubmit(tester);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('change-password-general-error')), findsOneWidget);
    expect(
      find.text('Bạn đã nhập sai quá nhiều lần. Vui lòng thử lại sau 15 phút.'),
      findsOneWidget,
    );
  });

  testWidgets('renders in English and fits 320px at 200% text scale', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await _pumpPage(
      tester,
      locale: const Locale('en'),
      size: const Size(320, 1200),
    );

    expect(find.text('Change password'), findsWidgets);
    expect(find.text('Current password'), findsOneWidget);
    expect(find.text('New password'), findsOneWidget);
    expect(find.text('Confirm new password'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
