import 'dart:async';
import 'package:dio/dio.dart';
import 'package:pos_saas_app/core/auth/session_events.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/features/auth/domain/entities/change_password_input.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/data/data_sources/auth_local_data_source.dart';
import 'package:pos_saas_app/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:pos_saas_app/features/auth/data/dto/auth_response_dto.dart';
import 'package:pos_saas_app/features/auth/data/dto/change_password_request_dto.dart';
import 'package:pos_saas_app/features/auth/data/dto/login_request_dto.dart';
import 'package:pos_saas_app/features/auth/data/dto/me_response_dto.dart';
import 'package:pos_saas_app/features/auth/data/dto/user_dto.dart';
import 'package:pos_saas_app/features/auth/data/repositories/auth_repository_impl.dart';

import '../../helpers/auth_fakes.dart';

void main() {
  test(
    'a late logout cannot clear tokens belonging to a later login',
    () async {
      final events = SessionEvents(), remote = _DeferredAuthRemote();
      addTearDown(events.dispose);
      final storage = FakeTokenStorage(makeTokens(accessToken: 'old'));
      final repo = AuthRepositoryImpl(
        remote: remote,
        local: AuthLocalDataSourceImpl(storage),
        sessionEvents: events,
      );
      final logout = repo.logout();
      await remote.started.future;
      events.beginScope();
      storage.tokens = makeTokens(accessToken: 'other-login');
      remote.release.complete();
      await logout;
      expect(storage.tokens!.accessToken, 'other-login');
    },
  );

  test('a login response from an ended scope cannot save tokens', () async {
    final events = SessionEvents(),
        remote = _DeferredAuthRemote(delayLogin: true);
    addTearDown(events.dispose);
    final storage = FakeTokenStorage();
    final repo = AuthRepositoryImpl(
      remote: remote,
      local: AuthLocalDataSourceImpl(storage),
      sessionEvents: events,
    );
    final login = repo.login(
      const LoginCredentials(email: 'test@example.com', password: 'password'),
    );
    await remote.started.future;
    events.beginScope();
    remote.release.complete();
    expect(await login, isA<Error>());
    expect(storage.tokens, isNull);
    expect(storage.replaceCalls, 0);
  });

  test('expired access token refreshes and replaces both tokens', () async {
    final oldTokens = makeTokens(
      accessToken: 'old-access',
      refreshToken: 'old-refresh',
      expiresAt: DateTime.now().subtract(const Duration(minutes: 1)),
    );
    final storage = FakeTokenStorage(oldTokens);
    final remote = FakeAuthRemoteDataSource();
    final repository = AuthRepositoryImpl(
      remote: remote,
      local: AuthLocalDataSourceImpl(storage),
    );

    final result = await repository.restoreSession();

    expect(result, isA<Success>());
    expect(remote.refreshTokenReceived, 'old-refresh');
    expect(storage.tokens?.accessToken, 'new-access');
    expect(storage.tokens?.refreshToken, 'new-refresh');
    expect(storage.replaceCalls, 1);
  });

  test('INVALID_REFRESH_TOKEN clears the local session', () async {
    final storage = FakeTokenStorage(makeTokens());
    final remote = FakeAuthRemoteDataSource()
      ..refreshError = DioException(
        requestOptions: RequestOptions(path: '/api/v1/auth/refresh'),
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/api/v1/auth/refresh'),
          statusCode: 401,
          data: {
            'success': false,
            'code': 'INVALID_REFRESH_TOKEN',
            'message': 'invalid',
          },
        ),
      );
    final repository = AuthRepositoryImpl(
      remote: remote,
      local: AuthLocalDataSourceImpl(storage),
    );

    final result = await repository.refreshSession();

    expect(result, isA<Error>());
    expect(storage.tokens, isNull);
    expect(storage.clearCalls, 1);
  });

  test('logout success clears local tokens', () async {
    final storage = FakeTokenStorage(makeTokens());
    final repository = AuthRepositoryImpl(
      remote: FakeAuthRemoteDataSource(),
      local: AuthLocalDataSourceImpl(storage),
    );
    await repository.logout();
    expect(storage.tokens, isNull);
  });

  test('logout network error still clears local tokens', () async {
    final storage = FakeTokenStorage(makeTokens());
    final remote = FakeAuthRemoteDataSource()
      ..logoutError = DioException(
        requestOptions: RequestOptions(path: '/api/v1/auth/logout'),
        type: DioExceptionType.connectionError,
      );
    final repository = AuthRepositoryImpl(
      remote: remote,
      local: AuthLocalDataSourceImpl(storage),
    );
    await repository.logout();
    expect(storage.tokens, isNull);
  });

  test('nullable restaurantId deserializes safely', () {
    final user = UserDto.fromJson({
      'id': 'admin-1',
      'restaurantId': null,
      'restaurantCode': null,
      'restaurantName': null,
      'name': 'Admin',
      'email': 'admin@example.com',
      'phone': null,
      'role': 'SUPER_ADMIN',
      'permissions': <String>[],
    }).toDomain();
    expect(user.restaurantId, isNull);
  });

  test('ChangePasswordRequestDto.toJson emits strictly 3 keys', () {
    final dto = ChangePasswordRequestDto.fromDomain(
      const ChangePasswordInput(
        currentPassword: 'OldPassword123!',
        newPassword: 'NewStrongPassword456!',
        confirmNewPassword: 'NewStrongPassword456!',
      ),
    );
    final json = dto.toJson();
    expect(json.keys.toSet(), {
      'currentPassword',
      'newPassword',
      'confirmNewPassword',
    });
    expect(json, {
      'currentPassword': 'OldPassword123!',
      'newPassword': 'NewStrongPassword456!',
      'confirmNewPassword': 'NewStrongPassword456!',
    });
  });

  test(
    'changePassword success clears local tokens without calling logout',
    () async {
      final storage = FakeTokenStorage(makeTokens());
      final remote = FakeAuthRemoteDataSource();
      final repository = AuthRepositoryImpl(
        remote: remote,
        local: AuthLocalDataSourceImpl(storage),
      );

      final result = await repository.changePassword(
        const ChangePasswordInput(
          currentPassword: 'OldPassword123!',
          newPassword: 'NewStrongPassword456!',
          confirmNewPassword: 'NewStrongPassword456!',
        ),
      );

      expect(result, isA<Success<void>>());
      expect(remote.changePasswordCalls, hasLength(1));
      expect(remote.logoutCalls, 0);
      expect(storage.tokens, isNull);
      expect(storage.clearCalls, 1);
    },
  );

  test('changePassword errors preserve local tokens and map failure', () async {
    final cases = <(int, String, FailureType)>[
      (401, 'INVALID_CREDENTIALS', FailureType.invalidCredentials),
      (400, 'PASSWORD_UNCHANGED', FailureType.validation),
      (400, 'PASSWORD_CONFIRMATION_MISMATCH', FailureType.validation),
      (429, 'LOGIN_TEMPORARILY_LOCKED', FailureType.internal),
      (429, 'TOO_MANY_REQUESTS', FailureType.internal),
    ];

    for (final (status, code, expectedType) in cases) {
      final storage = FakeTokenStorage(makeTokens());
      final remote = FakeAuthRemoteDataSource()
        ..changePasswordError = DioException(
          requestOptions: RequestOptions(path: '/api/v1/auth/me/change-password'),
          response: Response<dynamic>(
            requestOptions: RequestOptions(
              path: '/api/v1/auth/me/change-password',
            ),
            statusCode: status,
            data: {'success': false, 'code': code, 'message': 'err'},
          ),
          type: DioExceptionType.badResponse,
        );
      final repository = AuthRepositoryImpl(
        remote: remote,
        local: AuthLocalDataSourceImpl(storage),
      );

      final result = await repository.changePassword(
        const ChangePasswordInput(
          currentPassword: 'OldPassword123!',
          newPassword: 'NewStrongPassword456!',
          confirmNewPassword: 'NewStrongPassword456!',
        ),
      );

      expect(result, isA<Error<void>>(), reason: code);
      final failure = (result as Error<void>).failure;
      expect(failure.code, code);
      expect(failure.type, expectedType);
      expect(storage.tokens, isNotNull, reason: '$code must not clear tokens');
      expect(storage.clearCalls, 0, reason: '$code must not clear tokens');
    }
  });
}

class _DeferredAuthRemote extends FakeAuthRemoteDataSource {
  _DeferredAuthRemote({this.delayLogin = false});
  final bool delayLogin;
  final started = Completer<void>(), release = Completer<void>();
  @override
  Future<void> logout(String refreshToken) async {
    started.complete();
    await release.future;
  }

  @override
  Future<AuthResponseDto> login(LoginRequestDto request) async {
    if (delayLogin) {
      started.complete();
      await release.future;
    }
    return super.login(request);
  }
}

class FakeAuthRemoteDataSource implements AuthRemoteDataSource {
  Object? refreshError;
  Object? logoutError;
  Object? changePasswordError;
  String? refreshTokenReceived;
  int logoutCalls = 0;
  final List<ChangePasswordRequestDto> changePasswordCalls = [];

  @override
  Future<MeResponseDto> me() async => MeResponseDto(_userDto);

  @override
  Future<AuthResponseDto> login(LoginRequestDto request) async {
    return _response;
  }

  @override
  Future<void> logout(String refreshToken) async {
    logoutCalls++;
    if (logoutError case final error?) throw error;
  }

  @override
  Future<void> changePassword(ChangePasswordRequestDto request) async {
    changePasswordCalls.add(request);
    if (changePasswordError case final error?) throw error;
  }

  @override
  Future<AuthResponseDto> refresh(String refreshToken) async {
    refreshTokenReceived = refreshToken;
    if (refreshError case final error?) throw error;
    return _response;
  }

  UserDto get _userDto => const UserDto(
    id: 'user-1',
    restaurantId: 'restaurant-1',
    restaurantCode: 'NH01',
    restaurantName: 'Nhà hàng',
    name: 'Owner',
    email: 'owner@example.com',
    role: 'OWNER',
    permissions: ['MENU_VIEW'],
  );

  AuthResponseDto get _response => AuthResponseDto(
    accessToken: 'new-access',
    refreshToken: 'new-refresh',
    expiresIn: 900,
    user: _userDto,
  );
}
