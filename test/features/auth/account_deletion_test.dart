import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/auth/access_policy.dart';
import 'package:pos_saas_app/core/auth/session_events.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/network/api_error_mapper.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/data/data_sources/account_deletion_remote_data_source.dart';
import 'package:pos_saas_app/features/auth/data/data_sources/auth_local_data_source.dart';
import 'package:pos_saas_app/features/auth/data/repositories/account_deletion_repository_impl.dart';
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
import 'package:pos_saas_app/features/staff/domain/entities/staff_member.dart';
import 'package:pos_saas_app/features/staff/domain/use_cases/create_staff.dart';
import 'package:pos_saas_app/features/staff/domain/use_cases/get_assignable_roles.dart';
import 'package:pos_saas_app/features/staff/domain/use_cases/get_permission_catalog.dart';
import 'package:pos_saas_app/features/staff/domain/use_cases/get_staff_detail.dart';
import 'package:pos_saas_app/features/staff/domain/use_cases/get_staff_list.dart';
import 'package:pos_saas_app/features/staff/domain/use_cases/toggle_staff_status.dart';
import 'package:pos_saas_app/features/staff/domain/use_cases/update_staff.dart';
import 'package:pos_saas_app/features/staff/presentation/controllers/staff_list_controller.dart';
import 'package:pos_saas_app/features/subscription/domain/entities/entitlement.dart';
import 'package:pos_saas_app/features/subscription/domain/use_cases/get_current_entitlements.dart';

import '../../helpers/auth_fakes.dart';
import '../staff/staff_fakes.dart';

void main() {
  group('ApiErrorMapper account deletion codes', () {
    DioException dioError({
      required int statusCode,
      required Map<String, dynamic> body,
      Map<String, List<String>> headers = const {},
    }) {
      final options = RequestOptions(path: '/test');
      return DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: statusCode,
          data: body,
          headers: Headers.fromMap(headers),
        ),
      );
    }

    test('maps 403 ACCOUNT_DELETION_PENDING with structured details', () {
      final failure = ApiErrorMapper.fromException(
        dioError(
          statusCode: 403,
          body: {
            'code': 'ACCOUNT_DELETION_PENDING',
            'message': 'Pending deletion',
            'details': {
              'scope': 'RESTAURANT_AND_ALL_USERS',
              'scheduledPurgeAt': '2026-12-30T05:00:00Z',
            },
          },
        ),
      );
      expect(failure.type, FailureType.forbidden);
      expect(failure.code, 'ACCOUNT_DELETION_PENDING');
      expect(
        failure.accountDeletionPending?.scope,
        AccountDeletionScope.restaurantAndAllUsers,
      );
      expect(
        failure.accountDeletionPending?.scheduledPurgeAt,
        DateTime.utc(2026, 12, 30, 5),
      );
    });

    test('maps 409 ACCOUNT_DELETION_PENDING for staff status reactivation', () {
      final failure = ApiErrorMapper.fromException(
        dioError(
          statusCode: 409,
          body: {
            'code': 'ACCOUNT_DELETION_PENDING',
            'message': 'Staff pending deletion',
          },
        ),
      );
      expect(failure.type, FailureType.conflict);
      expect(failure.code, 'ACCOUNT_DELETION_PENDING');
      expect(
        failure.message,
        'Nhân viên này đang có yêu cầu tự xóa tài khoản nên không thể kích hoạt lại.',
      );
    });

    test('maps all remaining account deletion error codes', () {
      final cases = <String, (int, FailureType)>{
        'SUPER_ADMIN_DELETION_NOT_ALLOWED': (403, FailureType.forbidden),
        'RESTAURANT_DELETION_CONFIRMATION_REQUIRED': (
          400,
          FailureType.validation,
        ),
        'ACCOUNT_DELETION_ALREADY_PENDING': (409, FailureType.conflict),
        'ACCOUNT_DELETION_NOT_FOUND': (404, FailureType.notFound),
        'ACCOUNT_DELETION_GRACE_EXPIRED': (409, FailureType.conflict),
        'RESTAURANT_UNAVAILABLE': (409, FailureType.conflict),
        'STAFF_LIMIT_EXCEEDED': (409, FailureType.conflict),
      };
      for (final entry in cases.entries) {
        final failure = ApiErrorMapper.fromException(
          dioError(
            statusCode: entry.value.$1,
            body: {'code': entry.key, 'message': 'raw'},
          ),
        );
        expect(failure.type, entry.value.$2, reason: entry.key);
        expect(failure.code, entry.key);
        expect(failure.message, isNot('raw'));
      }
    });

    test('maps 429 TOO_MANY_REQUESTS with Retry-After header', () {
      final failure = ApiErrorMapper.fromException(
        dioError(
          statusCode: 429,
          body: {'code': 'TOO_MANY_REQUESTS', 'message': 'Rate limit'},
          headers: {
            'retry-after': ['120'],
          },
        ),
      );
      expect(failure.code, 'TOO_MANY_REQUESTS');
      expect(failure.message, contains('2 phút'));
    });
  });

  group('AccessPolicy.canRequestAccountDeletion', () {
    test('allows restaurant roles even without active subscription', () {
      for (final role in const [
        UserRole.owner,
        UserRole.manager,
        UserRole.waiter,
        UserRole.kitchen,
        UserRole.cashier,
      ]) {
        final session = makeAppSession(
          role: role,
          status: SubscriptionStatus.inactive,
          permissions: const {},
        );
        expect(
          AccessPolicy.canRequestAccountDeletion(session),
          isTrue,
          reason: role.name,
        );
      }
    });

    test('blocks superAdmin, unsupported, and unassigned users', () {
      expect(
        AccessPolicy.canRequestAccountDeletion(
          makeAppSession(role: UserRole.superAdmin, restaurantId: null),
        ),
        isFalse,
      );
      expect(
        AccessPolicy.canRequestAccountDeletion(
          makeAppSession(role: UserRole.unsupported),
        ),
        isFalse,
      );
      expect(
        AccessPolicy.canRequestAccountDeletion(
          makeAppSession(role: UserRole.owner, restaurantId: null),
        ),
        isFalse,
      );
      expect(AccessPolicy.canRequestAccountDeletion(null), isFalse);
    });
  });

  group('AccountDeletionRepositoryImpl & strict JSON serialization', () {
    test(
      'requestDeletion sends exact schema keys without cookie header and clears tokens on 202',
      () async {
        Map<String, dynamic>? capturedBody;
        Map<String, dynamic>? capturedHeaders;
        final authDio = Dio()
          ..httpClientAdapter = _MockAdapter((options) async {
            capturedBody = options.data as Map<String, dynamic>?;
            capturedHeaders = Map<String, dynamic>.of(options.headers);
            return _jsonResponse({
              'requestId': 'req-1',
              'scope': 'USER_ONLY',
              'status': 'PENDING',
              'requestedAt': '2026-11-30T05:00:00Z',
              'scheduledPurgeAt': '2026-12-30T05:00:00Z',
            }, 202);
          });
        final rawDio = Dio();
        final storage = FakeTokenStorage(makeTokens());
        final events = SessionEvents();
        final initialGen = events.generation;

        final repository = AccountDeletionRepositoryImpl(
          remote: AccountDeletionRemoteDataSourceImpl(
            authenticated: authDio,
            raw: rawDio,
          ),
          local: AuthLocalDataSourceImpl(storage),
          sessionEvents: events,
        );

        final result = await repository.requestDeletion(
          const AccountDeletionRequestInput(
            currentPassword: 'SecretPassword123!',
            reason: '   ',
          ),
        );

        expect(result, isA<Success<AccountDeletionRequestReceipt>>());
        expect(capturedBody, {'currentPassword': 'SecretPassword123!'});
        expect(capturedHeaders?.containsKey('X-Auth-Transport'), isFalse);
        expect(storage.clearCalls, 1);
        expect(storage.tokens, isNull);
        expect(events.generation, greaterThan(initialGen));
      },
    );

    test(
      'cancelDeletion uses raw client and sends only email and password',
      () async {
        Map<String, dynamic>? capturedBody;
        var rawCalled = false;
        final authDio = Dio()
          ..httpClientAdapter = _MockAdapter((_) async {
            fail('cancelDeletion must not use authenticated Dio');
          });
        final rawDio = Dio()
          ..httpClientAdapter = _MockAdapter((options) async {
            rawCalled = true;
            capturedBody = options.data as Map<String, dynamic>?;
            return _jsonResponse({
              'requestId': 'req-1',
              'scope': 'USER_ONLY',
              'status': 'CANCELLED',
              'cancelledAt': '2026-12-05T05:00:00Z',
            }, 200);
          });

        final repository = AccountDeletionRepositoryImpl(
          remote: AccountDeletionRemoteDataSourceImpl(
            authenticated: authDio,
            raw: rawDio,
          ),
          local: AuthLocalDataSourceImpl(FakeTokenStorage()),
        );

        final result = await repository.cancelDeletion(
          const LoginCredentials(
            email: '  owner@example.com  ',
            password: 'StrongPassword123!',
          ),
        );

        expect(rawCalled, isTrue);
        expect(result, isA<Success<AccountDeletionCancelResult>>());
        expect(capturedBody, {
          'email': 'owner@example.com',
          'password': 'StrongPassword123!',
        });
      },
    );
  });

  group('AuthController account deletion flows', () {
    test('login 403 ACCOUNT_DELETION_PENDING then cancel and re-login', () async {
      final authRepo = FakeAuthRepository();
      final deletionRepo = _FakeAccountDeletionRepository();
      final pending = AccountDeletionPendingDetails(
        scope: AccountDeletionScope.restaurantAndAllUsers,
        scheduledPurgeAt: DateTime.utc(2026, 12, 30, 5),
      );
      authRepo.loginResult = Error(
        Failure(
          type: FailureType.forbidden,
          code: 'ACCOUNT_DELETION_PENDING',
          message: 'Tài khoản đang trong thời gian chờ xóa vĩnh viễn.',
          accountDeletionPending: pending,
        ),
      );

      final controller = AuthController(
        login: LoginUseCase(authRepo),
        restoreSession: RestoreSession(authRepo),
        logout: Logout(authRepo),
        getEntitlements: GetCurrentEntitlements(FakeEntitlementRepository()),
        sessionEvents: SessionEvents(),
        cancelAccountDeletion: CancelAccountDeletion(deletionRepo),
        deviceInfoLoader: () async => 'Android Test',
      );
      addTearDown(controller.dispose);

      const creds = LoginCredentials(
        email: 'owner@example.com',
        password: 'StrongPassword123!',
      );
      await controller.login(creds);
      expect(controller.state.status, AuthStatus.failure);
      expect(controller.state.accountDeletionPending, same(pending));

      // Now login succeeds after cancel.
      authRepo.loginResult = Success(makeAuthSession());
      final restored = await controller.cancelAccountDeletionAndLogin(creds);
      expect(restored, isA<Success<void>>());
      expect(deletionRepo.cancelCalls, 1);
      expect(controller.state.status, AuthStatus.authenticated);
      expect(controller.state.accountDeletionPending, isNull);
    });

    test('completeAccountDeletionSignOut emits unauthenticated', () async {
      final authRepo = FakeAuthRepository();
      final controller = makeController(authRepository: authRepo);
      addTearDown(controller.dispose);

      await controller.login(
        const LoginCredentials(email: 'owner@example.com', password: 'secret'),
      );
      expect(controller.state.status, AuthStatus.authenticated);

      controller.completeAccountDeletionSignOut();
      expect(controller.state.status, AuthStatus.unauthenticated);
      expect(controller.state.session, isNull);
    });
  });

  group('StaffListController 409 ACCOUNT_DELETION_PENDING', () {
    test(
      'returns conflict message without calling onAccessDenied',
      () async {
        final staffRepo = _ConflictStaffRepository();
        var accessDeniedCalled = false;
        final session = makeAppSession(
          role: UserRole.owner,
          permissions: const {'STAFF_VIEW', 'STAFF_DISABLE'},
          features: const {'STAFF_MANAGEMENT'},
        );
        final controller = StaffListController(
          session: () => session,
          getStaffDetail: GetStaffDetail(staffRepo),
          getStaffList: GetStaffList(staffRepo),
          getAssignableRoles: GetAssignableRoles(staffRepo),
          createStaff: CreateStaff(staffRepo),
          updateStaff: UpdateStaff(staffRepo),
          toggleStaffStatus: ToggleStaffStatus(staffRepo),
          onAccessDenied: (_) async => accessDeniedCalled = true,
        );
        addTearDown(controller.dispose);
        expect(GetPermissionCatalog(staffRepo), isNotNull);

        final error = await controller.toggleStatus(
          staffId: 'staff-1',
          active: true,
        );
        expect(
          error,
          'Nhân viên này đang có yêu cầu tự xóa tài khoản nên không thể kích hoạt lại.',
        );
        expect(accessDeniedCalled, isFalse);
      },
    );
  });
}

class _ConflictStaffRepository extends FakeStaffRepository {
  @override
  Future<Result<StaffMember>> getStaffDetail(String id) async => Success(
    StaffMember(
      id: id,
      name: 'Alice',
      email: 'alice@example.com',
      active: false,
      role: waiterRole,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  );

  @override
  Future<Result<StaffMember>> toggleStaffStatus({
    required String staffId,
    required bool active,
    String? reason,
  }) async => const Error(
    Failure(
      type: FailureType.conflict,
      code: 'ACCOUNT_DELETION_PENDING',
      message:
          'Nhân viên này đang có yêu cầu tự xóa tài khoản nên không thể kích hoạt lại.',
    ),
  );
}

class _FakeAccountDeletionRepository implements AccountDeletionRepository {
  int cancelCalls = 0;

  @override
  Future<Result<AccountDeletionCancelResult>> cancelDeletion(
    LoginCredentials credentials,
  ) async {
    cancelCalls++;
    return Success(
      AccountDeletionCancelResult(
        requestId: 'req-1',
        scope: AccountDeletionScope.restaurantAndAllUsers,
        status: 'CANCELLED',
        cancelledAt: DateTime.utc(2026, 12, 5, 5),
      ),
    );
  }

  @override
  Future<Result<AccountDeletionPreview>> getPreview() =>
      throw UnimplementedError();

  @override
  Future<Result<AccountDeletionRequestReceipt>> requestDeletion(
    AccountDeletionRequestInput input,
  ) => throw UnimplementedError();
}

class _MockAdapter implements HttpClientAdapter {
  _MockAdapter(this._handler);

  final Future<ResponseBody> Function(RequestOptions options) _handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => _handler(options);

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonResponse(Map<String, dynamic> data, int statusCode) {
  return ResponseBody.fromBytes(
    utf8.encode(jsonEncode(data)),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}
