import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/platform/external_link_opener.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/access/presentation/access_message_screen.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/domain/entities/user_role.dart';
import 'package:pos_saas_app/features/subscription/domain/entities/entitlement.dart';
import '../../helpers/auth_fakes.dart';

const _subscribe = ValueKey('subscribe-button');
const _recheck = ValueKey('subscription-recheck');

/// The web payment link is only offered outside the store apps.
final _desktop = TargetPlatformVariant.only(TargetPlatform.windows);

Future<(List<Uri>, FakeEntitlementRepository)> _pump(
  WidgetTester tester, {
  UserRole role = UserRole.owner,
  SubscriptionStatus status = SubscriptionStatus.missing,
  Failure? entitlementFailure,
  Locale locale = AppLocaleConfig.defaultLocale,
}) async {
  final entitlements = FakeEntitlementRepository()
    ..result = entitlementFailure != null
        ? Error(entitlementFailure)
        : Success(makeEntitlement(status: status));
  final auth = makeController(
    authRepository: FakeAuthRepository()
      ..loginResult = Success(makeAuthSession(role: role))
      ..restoreResult = Success(makeAuthSession(role: role)),
    entitlementRepository: entitlements,
  );
  await auth.login(
    const LoginCredentials(email: 'a@b.com', password: 'password'),
  );
  final opened = <Uri>[];
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => auth),
        externalLinkOpenerProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
      ],
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const AccessMessageScreen(
          title: 'Nhà hàng chưa có gói hoạt động',
          ownerMessage: 'Vui lòng chọn hoặc mua gói để tiếp tục.',
          staffMessage: 'Vui lòng liên hệ chủ nhà hàng.',
          offerSubscription: true,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (opened, entitlements);
}

void main() {
  testWidgets('an owner without a package can sign up on the web', (
    tester,
  ) async {
    final (opened, _) = await _pump(tester);
    expect(find.text('Đăng ký gói'), findsOneWidget);
    await tester.tap(find.byKey(_subscribe));
    await tester.pumpAndSettle();
    expect(opened, [Uri.parse('https://xaypos.hiducourse.click/onboarding')]);
    expect(tester.takeException(), isNull);
  }, variant: _desktop);

  testWidgets('an expired package is offered as a renewal', (tester) async {
    await _pump(tester, status: SubscriptionStatus.inactive);
    expect(find.text('Gia hạn gói'), findsOneWidget);
    expect(find.textContaining('đã hết hạn'), findsOneWidget);
  }, variant: _desktop);

  testWidgets('the server saying the package expired offers a renewal', (
    tester,
  ) async {
    await _pump(
      tester,
      entitlementFailure: const Failure(
        type: FailureType.subscriptionNotActive,
        code: 'SUBSCRIPTION_NOT_ACTIVE',
        message: 'Gói dịch vụ của nhà hàng đã hết hạn.',
        subscriptionExpired: true,
      ),
    );
    expect(find.text('Gia hạn gói'), findsOneWidget);
    expect(find.text('Đăng ký gói'), findsNothing);
  }, variant: _desktop);

  testWidgets('never having a package offers to subscribe', (tester) async {
    await _pump(
      tester,
      entitlementFailure: const Failure(
        type: FailureType.subscriptionNotActive,
        code: 'SUBSCRIPTION_NOT_ACTIVE',
        message: 'Nhà hàng chưa có gói hoạt động.',
      ),
    );
    expect(find.text('Đăng ký gói'), findsOneWidget);
    expect(find.text('Gia hạn gói'), findsNothing);
  }, variant: _desktop);

  testWidgets('re-checking after paying says when it is not active yet', (
    tester,
  ) async {
    final (_, entitlements) = await _pump(tester);
    // Two numbered steps, and the account being paid for.
    expect(find.text('1'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('Đang đăng nhập: owner@example.com'), findsOneWidget);
    await tester.ensureVisible(find.byKey(_recheck));
    await tester.tap(find.byKey(_recheck));
    await tester.pumpAndSettle();
    // Said in place, under the steps, not in a passing snackbar.
    expect(find.text('Chưa thấy gói hoạt động'), findsOneWidget);
    expect(find.textContaining('Gói chưa hoạt động'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
    expect(entitlements.calls, greaterThanOrEqualTo(2));
  }, variant: _desktop);

  testWidgets('blocking screens fit 320 px at 200% text', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await _pump(tester);
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.byKey(_subscribe));
    expect(tester.takeException(), isNull);
  }, variant: _desktop);

  testWidgets('a manager is told to ask the owner instead', (tester) async {
    await _pump(tester, role: UserRole.manager);
    expect(find.byKey(_subscribe), findsNothing);
    expect(find.text('Vui lòng liên hệ chủ nhà hàng.'), findsOneWidget);
  });

  testWidgets(
    'the store apps never send the owner out to pay and hide the web link',
    (tester) async {
      dotenv = DotEnv();
      addTearDown(() => dotenv = DotEnv());
      dotenv.loadFromString(
        envString: '''
SUPPORT_WEB_URL=https://xaypos.hiducourse.click
SUPPORT_PHONE=0338730089
''',
      );

      await _pump(tester);
      expect(find.byKey(_subscribe), findsNothing);
      expect(find.text('Vui lòng chọn hoặc mua gói để tiếp tục.'), findsNothing);
      expect(
        find.text(
          'Nhà hàng hiện chưa có gói dịch vụ hoạt động. Vui lòng liên hệ bộ phận hỗ trợ Xây POS để được hỗ trợ.',
        ),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('support-call')), findsOneWidget);
      expect(find.byKey(const ValueKey('support-web')), findsNothing);
      expect(find.text('Đăng xuất'), findsOneWidget);
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
    }),
  );

  testWidgets(
    'the store apps show neutral English message when locale is en',
    (tester) async {
      await _pump(tester, locale: const Locale('en'));
      expect(find.byKey(_subscribe), findsNothing);
      expect(
        find.text(
          'This restaurant does not currently have an active plan. Please contact Xây POS support for assistance.',
        ),
        findsOneWidget,
      );
      expect(find.text('Log out'), findsOneWidget);
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
    }),
  );
}
