import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/auth/session_events.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/account_deletion.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/auth/domain/entities/user_role.dart';
import 'package:pos_saas_app/features/auth/domain/repositories/account_deletion_repository.dart';
import 'package:pos_saas_app/features/auth/domain/use_cases/cancel_account_deletion.dart';
import 'package:pos_saas_app/features/auth/domain/use_cases/login_use_case.dart';
import 'package:pos_saas_app/features/auth/domain/use_cases/logout.dart';
import 'package:pos_saas_app/features/auth/domain/use_cases/restore_session.dart';
import 'package:pos_saas_app/features/auth/presentation/controllers/auth_controller.dart';
import 'package:pos_saas_app/features/auth/presentation/controllers/auth_state.dart';
import 'package:pos_saas_app/features/auth/presentation/screens/account_deletion_screen.dart';
import 'package:pos_saas_app/features/auth/presentation/screens/login_screen.dart';
import 'package:pos_saas_app/features/settings/presentation/screens/settings_screen.dart';
import 'package:pos_saas_app/features/staff/domain/entities/staff_member.dart';
import 'package:pos_saas_app/features/staff/presentation/widgets/toggle_status_dialog.dart';
import 'package:pos_saas_app/features/subscription/domain/use_cases/get_current_entitlements.dart';

import '../../helpers/auth_fakes.dart';
import '../../helpers/realtime_fakes.dart';
import '../staff/staff_fakes.dart';

class _StubAccountDeletionRepository implements AccountDeletionRepository {
  Result<AccountDeletionPreview> previewResult = Success(
    AccountDeletionPreview(
      roleCode: 'WAITER',
      scope: AccountDeletionScope.userOnly,
      gracePeriodDays: 30,
      scheduledPurgeAtPreview: DateTime.utc(2026, 12, 30, 5),
      willDeleteRestaurant: false,
      requiresRestaurantConfirmation: false,
      activeStaffCount: 0,
      hasActiveSubscription: false,
      subscriptionEndAt: null,
      pendingPurchaseCount: 0,
      openTableSessionCount: 0,
    ),
  );
  Result<AccountDeletionRequestReceipt> requestResult = Success(
    AccountDeletionRequestReceipt(
      requestId: 'req-1',
      scope: AccountDeletionScope.userOnly,
      status: 'PENDING',
      requestedAt: DateTime.utc(2026, 11, 30, 5),
      scheduledPurgeAt: DateTime.utc(2026, 12, 30, 5),
    ),
  );
  Result<AccountDeletionCancelResult> cancelResult = Success(
    AccountDeletionCancelResult(
      requestId: 'req-1',
      scope: AccountDeletionScope.restaurantAndAllUsers,
      status: 'CANCELLED',
      cancelledAt: DateTime.utc(2026, 12, 5, 5),
    ),
  );

  AccountDeletionRequestInput? lastRequest;
  LoginCredentials? lastCancel;

  @override
  Future<Result<AccountDeletionPreview>> getPreview() async => previewResult;

  @override
  Future<Result<AccountDeletionRequestReceipt>> requestDeletion(
    AccountDeletionRequestInput input,
  ) async {
    lastRequest = input;
    return requestResult;
  }

  @override
  Future<Result<AccountDeletionCancelResult>> cancelDeletion(
    LoginCredentials credentials,
  ) async {
    lastCancel = credentials;
    return cancelResult;
  }
}

void main() {
  testWidgets(
    'SettingsScreen shows delete account tile for restaurant staff and hides for superAdmin',
    (tester) async {
      Future<void> pumpSettings(UserRole role, String? restaurantId) async {
        final authRepo = FakeAuthRepository()
          ..restoreResult = Success(
            makeAuthSession(
              role: role,
              restaurantId: restaurantId,
              permissions: const {},
            ),
          );
        final auth = makeController(authRepository: authRepo);
        await auth.restore();
        await tester.pumpWidget(
          ProviderScope(
            key: ValueKey(role),
            overrides: [
              authControllerProvider.overrideWith((_) => auth),
              realtimePreferenceStorageProvider.overrideWithValue(
                MemoryRealtimePreferenceStorage(),
              ),
            ],
            child: MaterialApp(
              theme: AppTheme.light,
              home: const Scaffold(body: SettingsScreen()),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Nguyễn Văn A'));
        await tester.pumpAndSettle();
      }

      await pumpSettings(UserRole.waiter, 'r-1');
      expect(find.byKey(const Key('delete-account-tile')), findsOneWidget);

      await pumpSettings(UserRole.superAdmin, null);
      expect(find.byKey(const Key('delete-account-tile')), findsNothing);
    },
  );

  testWidgets(
    'AccountDeletionPage handles USER_ONLY flow and 202 confirmation dialog',
    (tester) async {
      final authRepo = FakeAuthRepository()
        ..restoreResult = Success(makeAuthSession(role: UserRole.waiter));
      final auth = makeController(authRepository: authRepo);
      await auth.restore();
      final deletionRepo = _StubAccountDeletionRepository();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith((_) => auth),
            accountDeletionRepositoryProvider.overrideWithValue(deletionRepo),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            home: const AccountDeletionPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('restaurant-deletion-warning')), findsNothing);
      expect(
        tester
            .widget<FilledButton>(
              find.byKey(const Key('deletion-submit-button')),
            )
            .onPressed,
        isNull,
      );

      await tester.enterText(
        find.byKey(const Key('deletion-password-field')),
        'StrongPass123!',
      );
      await tester.pump();
      expect(
        tester
            .widget<FilledButton>(
              find.byKey(const Key('deletion-submit-button')),
            )
            .onPressed,
        isNotNull,
      );

      await tester.ensureVisible(
        find.byKey(const Key('deletion-submit-button')),
      );
      await tester.tap(find.byKey(const Key('deletion-submit-button')));
      await tester.pumpAndSettle();

      expect(deletionRepo.lastRequest?.currentPassword, 'StrongPass123!');
      expect(deletionRepo.lastRequest?.confirmRestaurantDeletion, isNull);
      expect(find.text('Đã tiếp nhận yêu cầu xóa tài khoản'), findsOneWidget);

      await tester.tap(find.byKey(const Key('deletion-go-login-button')));
      await tester.pumpAndSettle();
      expect(auth.state.status, AuthStatus.unauthenticated);
    },
  );

  testWidgets(
    'AccountDeletionPage gates RESTAURANT_AND_ALL_USERS submit behind checkbox and fits 320px at 200% scale',
    (tester) async {
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final authRepo = FakeAuthRepository()
        ..restoreResult = Success(makeAuthSession(role: UserRole.owner));
      final auth = makeController(authRepository: authRepo);
      await auth.restore();
      final deletionRepo = _StubAccountDeletionRepository()
        ..previewResult = Success(
          AccountDeletionPreview(
            roleCode: 'OWNER',
            scope: AccountDeletionScope.restaurantAndAllUsers,
            gracePeriodDays: 30,
            scheduledPurgeAtPreview: DateTime.utc(2026, 12, 30, 5),
            willDeleteRestaurant: true,
            requiresRestaurantConfirmation: true,
            activeStaffCount: 3,
            hasActiveSubscription: true,
            subscriptionEndAt: DateTime.utc(2027, 1, 15, 16, 59),
            pendingPurchaseCount: 2,
            openTableSessionCount: 1,
          ),
        )
        ..requestResult = Success(
          AccountDeletionRequestReceipt(
            requestId: 'req-2',
            scope: AccountDeletionScope.restaurantAndAllUsers,
            status: 'PENDING',
            requestedAt: DateTime.utc(2026, 11, 30, 5),
            scheduledPurgeAt: DateTime.utc(2026, 12, 30, 5),
          ),
        );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith((_) => auth),
            accountDeletionRepositoryProvider.overrideWithValue(deletionRepo),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(2.0)),
              child: child!,
            ),
            home: const AccountDeletionPage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('restaurant-deletion-warning')),
        findsOneWidget,
      );
      expect(find.text('3'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);

      await tester.ensureVisible(
        find.byKey(const Key('deletion-password-field')),
      );
      await tester.enterText(
        find.byKey(const Key('deletion-password-field')),
        'OwnerPass123!',
      );
      await tester.pump();
      // Still disabled until checkbox is ticked.
      expect(
        tester
            .widget<FilledButton>(
              find.byKey(const Key('deletion-submit-button')),
            )
            .onPressed,
        isNull,
      );

      final checkbox = find.byKey(
        const Key('confirm-restaurant-deletion-checkbox'),
      );
      await tester.ensureVisible(checkbox);
      await tester.tap(checkbox);
      await tester.pump();

      expect(
        tester
            .widget<FilledButton>(
              find.byKey(const Key('deletion-submit-button')),
            )
            .onPressed,
        isNotNull,
      );
      await tester.ensureVisible(
        find.byKey(const Key('deletion-submit-button')),
      );
      await tester.tap(find.byKey(const Key('deletion-submit-button')));
      await tester.pumpAndSettle();

      expect(deletionRepo.lastRequest?.confirmRestaurantDeletion, isTrue);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'LoginScreen opens restore dialog on 403 ACCOUNT_DELETION_PENDING and restores + logs in',
    (tester) async {
      final authRepo = FakeAuthRepository();
      final deletionRepo = _StubAccountDeletionRepository();
      authRepo.loginResult = Error(
        Failure(
          type: FailureType.forbidden,
          code: 'ACCOUNT_DELETION_PENDING',
          message: 'Tài khoản đang trong thời gian chờ xóa vĩnh viễn.',
          accountDeletionPending: AccountDeletionPendingDetails(
            scope: AccountDeletionScope.restaurantAndAllUsers,
            scheduledPurgeAt: DateTime.utc(2026, 12, 30, 5),
          ),
        ),
      );
      final auth = AuthController(
        login: LoginUseCase(authRepo),
        restoreSession: RestoreSession(authRepo),
        logout: Logout(authRepo),
        getEntitlements: GetCurrentEntitlements(FakeEntitlementRepository()),
        sessionEvents: SessionEvents(),
        cancelAccountDeletion: CancelAccountDeletion(deletionRepo),
        deviceInfoLoader: () async => 'Android Test',
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [authControllerProvider.overrideWith((_) => auth)],
          child: MaterialApp(theme: AppTheme.light, home: const LoginScreen()),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('email-field')),
        'owner@example.com',
      );
      await tester.enterText(
        find.byKey(const Key('password-field')),
        'StrongPass123!',
      );
      await tester.tap(find.byKey(const Key('login-button')));
      await tester.pumpAndSettle();

      expect(find.text('Tài khoản đang chờ xóa vĩnh viễn'), findsOneWidget);

      // Next login call after cancel succeeds.
      authRepo.loginResult = Success(makeAuthSession());
      await tester.tap(find.byKey(const Key('restore-confirm-button')));
      await tester.pumpAndSettle();

      expect(deletionRepo.lastCancel?.email, 'owner@example.com');
      expect(deletionRepo.lastCancel?.password, 'StrongPass123!');
      expect(auth.state.status, AuthStatus.authenticated);
      expect(find.text('Đã khôi phục tài khoản thành công.'), findsOneWidget);
    },
  );

  testWidgets(
    'ToggleStatusDialog shows friendly message on 409 ACCOUNT_DELETION_PENDING',
    (tester) async {
      final staff = StaffMember(
        id: 'staff-1',
        name: 'Trần B',
        email: 'tranb@example.com',
        active: false,
        role: waiterRole,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: ToggleStatusDialog(
              staff: staff,
              onSubmit: ({
                required staffId,
                required active,
                reason,
              }) async =>
                  'Nhân viên này đang có yêu cầu tự xóa tài khoản nên không thể kích hoạt lại.',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Kích hoạt lại'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Nhân viên này đang có yêu cầu tự xóa tài khoản nên không thể kích hoạt lại.',
        ),
        findsOneWidget,
      );
    },
  );
}
