import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/network/api_error_mapper.dart';

Failure _map(String code, [Map<String, List<String>> headers = const {}]) =>
    ApiErrorMapper.fromException(
      DioException(
        requestOptions: RequestOptions(path: '/api/v1/auth/login'),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 429,
          headers: Headers.fromMap(headers),
          data: {'code': code, 'message': 'Rate limited', 'fieldErrors': {}},
        ),
        type: DioExceptionType.badResponse,
      ),
    );

void main() {
  test('a locked login says how many minutes until the next attempt', () {
    final failure = _map('LOGIN_TEMPORARILY_LOCKED', {
      'retry-after': ['900'],
    });
    expect(failure.code, 'LOGIN_TEMPORARILY_LOCKED');
    expect(failure.type, FailureType.internal);
    expect(
      failure.message,
      'Bạn đã nhập sai quá nhiều lần. Vui lòng thử lại sau 15 phút.',
    );
  });

  test('seconds round up to whole minutes, never below one', () {
    for (final (seconds, minutes) in [('61', 2), ('45', 1), ('0', 1)]) {
      expect(
        _map('TOO_MANY_REQUESTS', {
          'retry-after': [seconds],
        }).message,
        'Bạn đã gửi quá nhiều yêu cầu. Vui lòng thử lại sau $minutes phút.',
        reason: 'Retry-After: $seconds',
      );
    }
  });

  test('an HTTP-date is measured against the server Date header', () {
    final failure = _map('TOO_MANY_REQUESTS', {
      'date': ['Sat, 28 Nov 2026 10:00:00 GMT'],
      'retry-after': ['Sat, 28 Nov 2026 10:05:00 GMT'],
    });
    expect(
      failure.message,
      'Bạn đã gửi quá nhiều yêu cầu. Vui lòng thử lại sau 5 phút.',
    );
  });

  test('a missing or unreadable header leaves the wait unstated', () {
    for (final headers in [
      const <String, List<String>>{},
      {
        'retry-after': ['soon'],
      },
    ]) {
      expect(
        _map('LOGIN_TEMPORARILY_LOCKED', headers).message,
        'Bạn đã nhập sai quá nhiều lần. Vui lòng thử lại sau ít phút.',
        reason: '$headers',
      );
    }
  });

  test('maps PASSWORD_CONFIRMATION_MISMATCH and PASSWORD_UNCHANGED', () {
    final mismatch = ApiErrorMapper.fromException(
      DioException(
        requestOptions: RequestOptions(path: '/api/v1/auth/me/change-password'),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 400,
          data: {
            'code': 'PASSWORD_CONFIRMATION_MISMATCH',
            'message': 'Mismatch',
            'fieldErrors': <String, dynamic>{},
          },
        ),
        type: DioExceptionType.badResponse,
      ),
    );
    expect(mismatch.type, FailureType.validation);
    expect(mismatch.code, 'PASSWORD_CONFIRMATION_MISMATCH');
    expect(mismatch.message, 'Mật khẩu xác nhận không khớp.');
    expect(
      mismatch.fieldErrors['confirmNewPassword'],
      'Mật khẩu xác nhận không khớp.',
    );

    final unchanged = ApiErrorMapper.fromException(
      DioException(
        requestOptions: RequestOptions(path: '/api/v1/auth/me/change-password'),
        response: Response(
          requestOptions: RequestOptions(),
          statusCode: 400,
          data: {
            'code': 'PASSWORD_UNCHANGED',
            'message': 'Unchanged',
            'fieldErrors': <String, dynamic>{},
          },
        ),
        type: DioExceptionType.badResponse,
      ),
    );
    expect(unchanged.type, FailureType.validation);
    expect(unchanged.code, 'PASSWORD_UNCHANGED');
    expect(unchanged.message, 'Mật khẩu mới phải khác mật khẩu hiện tại.');
    expect(
      unchanged.fieldErrors['newPassword'],
      'Mật khẩu mới phải khác mật khẩu hiện tại.',
    );
  });
}
