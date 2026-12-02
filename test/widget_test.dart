import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/app.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/platform/external_link_opener.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/app/shell/app_shell.dart';
import 'package:pos_saas_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/presentation/widgets/support_footer.dart';
import 'package:pos_saas_app/features/menu/presentation/screens/menu_management_screen.dart';

import 'helpers/auth_fakes.dart';
import 'features/menu/menu_fakes.dart';

void main() {
  testWidgets('login screen displays Xây POS controls', (tester) async {
    final controller = await _unauthenticatedController();
    await _pumpApp(tester, controller);

    expect(find.text('Tên gian hàng'), findsNothing);
    expect(find.text('.kiotviet.vn'), findsNothing);
    expect(find.text('Gmail'), findsOneWidget);
    expect(find.text('Mật khẩu'), findsOneWidget);
    expect(find.text('Đăng nhập'), findsOneWidget);
    expect(find.text('Xây POS'), findsOneWidget);
    expect(find.textContaining('KiotViet'), findsNothing);
  });

  testWidgets('support actions do not overflow on a narrow screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = await _unauthenticatedController();
    await _pumpApp(tester, controller);

    expect(find.text('Gọi 1900 6522'), findsOneWidget);
    // No SUPPORT_WEB_URL in the test configuration: the link stays hidden.
    expect(find.byKey(const ValueKey('support-web')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('sign-up opens the restaurant registration page on the web', (
    tester,
  ) async {
    final opened = <Uri>[];
    final controller = await _unauthenticatedController();
    await _pumpApp(
      tester,
      controller,
      openLink: (uri) async {
        opened.add(uri);
        return true;
      },
    );
    expect(find.text('Chưa có tài khoản?'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('register-button')));
    await tester.tap(find.byKey(const Key('register-button')));
    await tester.pumpAndSettle();
    expect(opened, [Uri.parse('https://xaypos.hiducourse.click/register')]);
  });

  testWidgets('a register page that cannot open says so', (tester) async {
    final controller = await _unauthenticatedController();
    await _pumpApp(tester, controller, openLink: (_) async => false);
    await tester.ensureVisible(find.byKey(const Key('register-button')));
    await tester.tap(find.byKey(const Key('register-button')));
    await tester.pumpAndSettle();
    expect(
      find.text('Không mở được trang đăng ký xaypos.hiducourse.click.'),
      findsOneWidget,
    );
  });

  testWidgets('login screen opens privacy policy and terms links', (
    tester,
  ) async {
    final opened = <Uri>[];
    final controller = await _unauthenticatedController();
    await _pumpApp(
      tester,
      controller,
      openLink: (uri) async {
        opened.add(uri);
        return true;
      },
    );
    await tester.ensureVisible(find.byKey(const ValueKey('login-privacy-link')));
    await tester.tap(find.byKey(const ValueKey('login-privacy-link')));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const ValueKey('login-terms-link')));
    await tester.tap(find.byKey(const ValueKey('login-terms-link')));
    await tester.pumpAndSettle();

    expect(opened, [
      Uri.parse('https://xaypos.hiducourse.click/privacy-policy'),
      Uri.parse('https://xaypos.hiducourse.click/terms'),
    ]);
  });

  testWidgets('login legal links handle opener failures safely', (
    tester,
  ) async {
    final controller = await _unauthenticatedController();
    await _pumpApp(
      tester,
      controller,
      openLink: (_) async => throw Exception('no browser'),
    );
    await tester.ensureVisible(find.byKey(const ValueKey('login-privacy-link')));
    await tester.tap(find.byKey(const ValueKey('login-privacy-link')));
    await tester.pumpAndSettle();
    expect(find.text('Không mở được liên kết.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('support footer offers the hotline and the website', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    var calls = 0, visits = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SupportFooter(
            phone: '0909 123 456',
            onCall: () => calls++,
            webLabel: 'xaypos.vn',
            onWeb: () => visits++,
            stackActions: true,
          ),
        ),
      ),
    );
    expect(find.text('Gọi 0909 123 456'), findsOneWidget);
    expect(find.text('xaypos.vn'), findsOneWidget);
    expect(
      tester.getCenter(find.byKey(const ValueKey('support-call'))).dy,
      lessThanOrEqualTo(
        tester.getCenter(find.byKey(const ValueKey('support-web'))).dy,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('support-call')));
    await tester.tap(find.byKey(const ValueKey('support-web')));
    expect((calls, visits), (1, 1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('login form uses desktop width', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = await _unauthenticatedController();
    await _pumpApp(tester, controller);

    // A wide landscape screen: the brand on the left, the form kept at a
    // readable width on the right.
    final field = find.byKey(const Key('email-field'));
    expect(tester.getSize(field).width, closeTo(420, 0.1));
    expect(tester.getTopLeft(field).dx, greaterThan(1440 / 2));
    expect(find.text('Xây POS'), findsOneWidget);
    expect(find.text('Đăng nhập để bắt đầu ca làm việc'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('phone at 200% text and with the keyboard up stays usable', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final controller = await _unauthenticatedController();
    await _pumpApp(tester, controller);
    expect(tester.takeException(), isNull);
    expect(find.text('Gmail'), findsOneWidget);

    // The brand shrinks to one line so the fields stay in view.
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();
    expect(find.text('Đăng nhập để bắt đầu ca làm việc'), findsNothing);
    expect(find.text('Xây POS'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a refused login shows a banner above the fields', (
    tester,
  ) async {
    final controller = makeController(
      authRepository: FakeAuthRepository()
        ..loginResult = const Error(
          Failure(
            type: FailureType.unauthorized,
            code: 'INVALID_CREDENTIALS',
            message: 'Email hoặc mật khẩu không đúng.',
          ),
        ),
    );
    await controller.restore();
    await _pumpApp(tester, controller);
    await tester.enterText(
      find.byKey(const Key('email-field')),
      'owner@gmail.com',
    );
    await tester.enterText(find.byKey(const Key('password-field')), 'wrong');
    await tester.tap(find.byKey(const Key('login-button')));
    await tester.pumpAndSettle();
    expect(find.text('Không đăng nhập được'), findsOneWidget);
    expect(find.byKey(const Key('login-error')), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Không đăng nhập được')).dy,
      lessThan(tester.getTopLeft(find.byKey(const Key('email-field'))).dy),
    );
    // The email stays for the next try.
    expect(find.text('owner@gmail.com'), findsOneWidget);
  });

  testWidgets('password visibility can be toggled', (tester) async {
    final controller = await _unauthenticatedController();
    await _pumpApp(tester, controller);

    await tester.enterText(find.byKey(const Key('password-field')), 'secret');
    await tester.tap(find.byKey(const Key('password-visibility-button')));
    await tester.pump();

    expect(find.text('secret'), findsOneWidget);
  });

  testWidgets('invalid form errors are rendered next to fields', (
    tester,
  ) async {
    final controller = await _unauthenticatedController();
    await _pumpApp(tester, controller);

    await tester.enterText(find.byKey(const Key('email-field')), 'invalid');
    await tester.tap(find.byKey(const Key('login-button')));
    await tester.pump();

    expect(find.text('Email không đúng định dạng.'), findsOneWidget);
    expect(find.text('Vui lòng nhập mật khẩu.'), findsOneWidget);
  });

  testWidgets('router sends an authenticated owner to management', (
    tester,
  ) async {
    final controller = makeController();
    await controller.login(
      const LoginCredentials(email: 'owner@example.com', password: 'password'),
    );
    await _pumpApp(tester, controller);

    expect(find.byType(AppShell), findsOneWidget);
    expect(find.byType(MenuManagementScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Future<AuthController> _unauthenticatedController() async {
  final controller = makeController();
  await controller.restore();
  return controller;
}

Future<void> _pumpApp(
  WidgetTester tester,
  AuthController controller, {
  Future<bool> Function(Uri)? openLink,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => controller),
        if (openLink != null)
          externalLinkOpenerProvider.overrideWithValue(openLink),
        menuItemRepositoryProvider.overrideWithValue(FakeMenuItems()),
        menuGroupRepositoryProvider.overrideWithValue(FakeMenuGroups()),
      ],
      child: const App(),
    ),
  );
  await tester.pumpAndSettle();
}
