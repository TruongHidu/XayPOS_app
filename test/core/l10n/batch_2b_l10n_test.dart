import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/account_deletion.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/domain/entities/user_role.dart';
import 'package:pos_saas_app/features/auth/domain/repositories/account_deletion_repository.dart';
import 'package:pos_saas_app/features/auth/presentation/screens/account_deletion_screen.dart';
import 'package:pos_saas_app/features/auth/presentation/screens/login_screen.dart';
import 'package:pos_saas_app/features/auth/presentation/widgets/user_role_label.dart';
import 'package:pos_saas_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:pos_saas_app/features/settings/presentation/widgets/package_feature_labels.dart';

import '../../helpers/auth_fakes.dart';
import '../../helpers/realtime_fakes.dart';
import 'locale_controller_test.dart';

class _StubAccountDeletionRepo implements AccountDeletionRepository {
  @override
  Future<Result<AccountDeletionPreview>> getPreview() async => Success(
    AccountDeletionPreview(
      roleCode: 'OWNER',
      scope: AccountDeletionScope.restaurantAndAllUsers,
      gracePeriodDays: 30,
      scheduledPurgeAtPreview: DateTime.utc(2026, 12, 30, 5),
      willDeleteRestaurant: true,
      requiresRestaurantConfirmation: true,
      activeStaffCount: 3,
      hasActiveSubscription: true,
      subscriptionEndAt: DateTime.utc(2027, 1, 15, 5),
      pendingPurchaseCount: 1,
      openTableSessionCount: 2,
    ),
  );

  @override
  Future<Result<AccountDeletionRequestReceipt>> requestDeletion(
    AccountDeletionRequestInput input,
  ) async => Success(
    AccountDeletionRequestReceipt(
      requestId: 'req-1',
      scope: AccountDeletionScope.restaurantAndAllUsers,
      status: 'PENDING',
      requestedAt: DateTime.utc(2026, 12, 1, 5),
      scheduledPurgeAt: DateTime.utc(2026, 12, 30, 5),
    ),
  );

  @override
  Future<Result<AccountDeletionCancelResult>> cancelDeletion(
    LoginCredentials credentials,
  ) async => Success(
    AccountDeletionCancelResult(
      requestId: 'req-1',
      scope: AccountDeletionScope.restaurantAndAllUsers,
      status: 'CANCELLED',
      cancelledAt: DateTime.utc(2026, 12, 5, 5),
    ),
  );
}

Widget _enHost(Widget child, {double textScale = 2.0}) {
  return MaterialApp(
    theme: AppTheme.light,
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    builder: (context, inner) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: inner!,
    ),
    home: child,
  );
}

void main() {
  tearDown(AppLocaleState.reset);

  test('userRoleLabel and packageFeatureLabel support vi and en', () {
    final vi = l10nFor(const Locale('vi'));
    final en = l10nFor(const Locale('en'));

    expect(userRoleLabel(vi, UserRole.owner), 'Chủ nhà hàng');
    expect(userRoleLabel(en, UserRole.owner), 'Owner');
    expect(userRoleLabel(en, UserRole.waiter), 'Waiter');

    expect(packageFeatureLabel('ORDER_MANAGEMENT', vi), 'Quản lý đơn hàng');
    expect(packageFeatureLabel('ORDER_MANAGEMENT', en), 'Order management');
    expect(packageFeatureLabel('UNKNOWN_CODE', en), 'UNKNOWN_CODE');
  });

  testWidgets('LoginScreen renders English at 320px and 200% text scale', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final auth = makeController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [authControllerProvider.overrideWith((_) => auth)],
        child: _enHost(const LoginScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sign in to start your shift'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Register restaurant'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'AccountDeletionPage renders English at 320px and 200% text scale',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final authRepo = FakeAuthRepository()
        ..restoreResult = Success(
          makeAuthSession(role: UserRole.owner, permissions: const {}),
        );
      final auth = makeController(authRepository: authRepo);
      await auth.restore();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith((_) => auth),
            accountDeletionRepositoryProvider.overrideWithValue(
              _StubAccountDeletionRepo(),
            ),
          ],
          child: _enHost(const AccountDeletionPage()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Delete account'), findsOneWidget);
      expect(find.text('Grace period & data information'), findsOneWidget);
      expect(
        find.text('Warning: Delete entire restaurant and all staff'),
        findsOneWidget,
      );
      expect(find.text('Verify request'), findsOneWidget);
      expect(find.text('Confirm account deletion'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('SettingsScreen renders English at 320px and 200% text scale', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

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
          localePreferenceStorageProvider.overrideWithValue(
            MemoryLocalePreferenceStorage('en'),
          ),
        ],
        child: _enHost(const Scaffold(body: SettingsScreen())),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Account'), findsOneWidget);
    expect(find.textContaining('Waiter'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);
    expect(find.text('App'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Version'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
