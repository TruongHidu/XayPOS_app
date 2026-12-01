import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/l10n/locale_controller.dart';
import 'package:pos_saas_app/core/network/api_error_dto.dart';
import 'package:pos_saas_app/core/network/api_error_mapper.dart';
import 'package:pos_saas_app/core/ui/formatters/elapsed.dart';
import 'package:pos_saas_app/core/ui/shell/app_bottom_tabs.dart';
import 'package:pos_saas_app/core/ui/shell/exit_confirm_dialog.dart';
import 'package:pos_saas_app/core/ui/sidebar/app_sidebar_registry.dart';

import 'locale_controller_test.dart';

DioException _apiException(
  String code, {
  int statusCode = 400,
  Map<String, List<String>>? headers,
}) {
  final options = RequestOptions(path: '/test');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response(
      requestOptions: options,
      statusCode: statusCode,
      headers: headers != null ? Headers.fromMap(headers) : null,
      data: <String, dynamic>{'code': code, 'message': ''},
    ),
  );
}

void main() {
  tearDown(AppLocaleState.reset);

  group('AppLocaleState & LocaleController sync', () {
    test('syncs currentL10n on load and setLocale', () async {
      final storage = MemoryLocalePreferenceStorage('en');
      final controller = LocaleController(storage: storage);
      addTearDown(controller.dispose);

      await controller.load();
      expect(AppLocaleState.current, const Locale('en'));
      expect(currentL10n.commonRetry, 'Retry');

      await controller.setLocale(const Locale('vi'));
      expect(AppLocaleState.current, const Locale('vi'));
      expect(currentL10n.commonRetry, 'Thử lại');
    });
  });

  group('ApiErrorMapper & ApiErrorDto localization', () {
    test('returns Vietnamese messages in vi locale', () {
      AppLocaleState.setCurrent(const Locale('vi'));

      final netErr = ApiErrorMapper.fromException(
        DioException(
          requestOptions: RequestOptions(path: '/test'),
          type: DioExceptionType.connectionError,
        ),
      );
      expect(netErr.message, 'Không thể kết nối đến máy chủ. Vui lòng thử lại.');

      final creds = ApiErrorMapper.fromException(
        _apiException('INVALID_CREDENTIALS', statusCode: 401),
      );
      expect(creds.message, 'Email hoặc mật khẩu không đúng');

      final rateLimit = ApiErrorMapper.fromException(
        _apiException(
          'TOO_MANY_REQUESTS',
          statusCode: 429,
          headers: const {
            'retry-after': ['120'],
          },
        ),
      );
      expect(
        rateLimit.message,
        'Bạn đã gửi quá nhiều yêu cầu. Vui lòng thử lại sau 2 phút.',
      );

      final dto = ApiErrorDto.fromJson(const {});
      expect(dto.message, 'Đã xảy ra lỗi.');
    });

    test('returns English messages in en locale', () {
      AppLocaleState.setCurrent(const Locale('en'));

      final netErr = ApiErrorMapper.fromException(
        DioException(
          requestOptions: RequestOptions(path: '/test'),
          type: DioExceptionType.connectionError,
        ),
      );
      expect(
        netErr.message,
        'Unable to connect to the server. Please try again.',
      );

      final creds = ApiErrorMapper.fromException(
        _apiException('INVALID_CREDENTIALS', statusCode: 401),
      );
      expect(creds.message, 'Invalid email or password');

      final rateLimit = ApiErrorMapper.fromException(
        _apiException(
          'TOO_MANY_REQUESTS',
          statusCode: 429,
          headers: const {
            'retry-after': ['120'],
          },
        ),
      );
      expect(
        rateLimit.message,
        'Too many requests sent. Please try again in 2 min.',
      );

      final pending403 = ApiErrorMapper.fromException(
        _apiException('ACCOUNT_DELETION_PENDING', statusCode: 403),
      );
      expect(
        pending403.message,
        'Account is scheduled for permanent deletion.',
      );

      final pending409 = ApiErrorMapper.fromException(
        _apiException('ACCOUNT_DELETION_PENDING', statusCode: 409),
      );
      expect(
        pending409.message,
        'This staff member has a pending self-deletion request and cannot be reactivated.',
      );

      final orderNotFound = ApiErrorMapper.fromException(
        _apiException('ORDER_NOT_FOUND', statusCode: 404),
      );
      expect(
        orderNotFound.message,
        'Order or line item no longer exists or you do not have access.',
      );

      final dto = ApiErrorDto.fromJson(const {});
      expect(dto.message, 'Something went wrong.');
    });
  });

  group('formatElapsed localization', () {
    test('formats elapsed durations in vi and en', () {
      AppLocaleState.setCurrent(const Locale('vi'));
      expect(formatElapsed(Duration.zero), 'Vừa vào');
      expect(formatElapsed(const Duration(minutes: 5)), '5 phút');
      expect(formatElapsed(const Duration(hours: 2, minutes: 10)), '2 giờ 10 phút');

      AppLocaleState.setCurrent(const Locale('en'));
      expect(formatElapsed(Duration.zero), 'Just now');
      expect(formatElapsed(const Duration(minutes: 5)), '5 min');
      expect(formatElapsed(const Duration(hours: 2, minutes: 10)), '2 hr 10 min');
    });
  });

  group('Core UI shell localization', () {
    testWidgets('AppBottomTabs renders English labels in en locale', (
      tester,
    ) async {
      final allItems = AppSidebarRegistry.categories
          .expand((c) => c.items)
          .toList();
      final tabs = [
        allItems.firstWhere((i) => i.id == 'tables'),
        allItems.firstWhere((i) => i.id == 'orders'),
      ];

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            bottomNavigationBar: AppBottomTabs(
              tabs: tabs,
              selectedId: 'tables',
              hasMore: true,
              badges: const {},
              onTab: (_) {},
              onMore: () {},
            ),
          ),
        ),
      );

      expect(find.text('Tables'), findsOneWidget);
      expect(find.text('Orders'), findsOneWidget);
      expect(find.text('More'), findsOneWidget);
    });

    testWidgets('ExitConfirmDialog renders English in en and falls back to vi', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(body: ExitConfirmDialog()),
        ),
      );
      expect(find.text('Exit app?'), findsOneWidget);
      expect(find.text('Stay'), findsOneWidget);
      expect(find.text('Exit'), findsOneWidget);
      await tester.pump(ExitConfirmDialog.doubleBackWindow);

      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ExitConfirmDialog())),
      );
      expect(find.text('Thoát ứng dụng?'), findsOneWidget);
      expect(find.text('Ở lại'), findsOneWidget);
      expect(find.text('Thoát'), findsOneWidget);
      await tester.pump(ExitConfirmDialog.doubleBackWindow);
    });
  });
}
