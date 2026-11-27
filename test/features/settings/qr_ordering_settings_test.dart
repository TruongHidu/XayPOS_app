import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/settings/data/qr_ordering_settings_remote_data_source.dart';
import 'package:pos_saas_app/features/settings/data/qr_ordering_settings_repository_impl.dart';
import 'package:pos_saas_app/features/settings/domain/entities/qr_ordering_settings.dart';
import 'package:pos_saas_app/features/settings/domain/repositories/qr_ordering_settings_repository.dart';
import 'package:pos_saas_app/features/settings/presentation/controllers/qr_ordering_settings_controller.dart';

class _Adapter implements HttpClientAdapter {
  _Adapter(this.respond);

  final ResponseBody Function(RequestOptions options) respond;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(Object body, [int status = 200]) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

(QrOrderingSettingsRepositoryImpl, _Adapter) _repository(
  ResponseBody Function(RequestOptions options) respond,
) {
  final adapter = _Adapter(respond);
  final dio = Dio(BaseOptions(baseUrl: 'https://pos.test'))
    ..httpClientAdapter = adapter;
  return (
    QrOrderingSettingsRepositoryImpl(QrOrderingSettingsRemoteDataSource(dio)),
    adapter,
  );
}

const _tableOff = QrOrderingSettings(
  tableEnabled: false,
  takeawayEnabled: true,
);
const _bothOn = QrOrderingSettings(tableEnabled: true, takeawayEnabled: true);

class _FakeRepository implements QrOrderingSettingsRepository {
  _FakeRepository(this.stored);

  QrOrderingSettings stored;
  Result<QrOrderingSettings>? getResult;
  Failure? saveFailure;
  Completer<void>? gate;
  var gets = 0;
  final saved = <QrOrderingSettings>[];

  @override
  Future<Result<QrOrderingSettings>> get() async {
    gets++;
    return getResult ?? Success(stored);
  }

  @override
  Future<Result<QrOrderingSettings>> save(QrOrderingSettings settings) async {
    saved.add(settings);
    await gate?.future;
    if (saveFailure case final failure?) return Error(failure);
    return Success(stored = settings);
  }
}

const _forbidden = Failure(
  type: FailureType.forbidden,
  code: 'FORBIDDEN',
  message: 'Bạn không có quyền thực hiện chức năng này',
);

void main() {
  group('QrOrderingSettings', () {
    test('changing one channel keeps the other and both are sent', () {
      expect(_bothOn.withChannel(QrOrderingChannel.table, false), _tableOff);
      expect(
        _tableOff.withChannel(QrOrderingChannel.takeaway, false).toJson(),
        {'tableEnabled': false, 'takeawayEnabled': false},
      );
      expect(_tableOff.isEnabled(QrOrderingChannel.table), isFalse);
      expect(_tableOff.isEnabled(QrOrderingChannel.takeaway), isTrue);
    });
  });

  group('QrOrderingSettingsRepositoryImpl', () {
    test('reads the settings from the restaurant endpoint', () async {
      final (repository, adapter) = _repository(
        (_) => _json({'tableEnabled': false, 'takeawayEnabled': true}),
      );
      final result = await repository.get();
      expect((result as Success<QrOrderingSettings>).value, _tableOff);
      expect(adapter.requests.single.method, 'GET');
      expect(
        adapter.requests.single.path,
        '/api/v1/restaurants/me/qr-ordering',
      );
    });

    test('saves with PUT carrying both fields and returns the reply', () async {
      final (repository, adapter) = _repository(
        (options) => _json(options.data as Object),
      );
      final result = await repository.save(_tableOff);
      expect((result as Success<QrOrderingSettings>).value, _tableOff);
      expect(adapter.requests.single.method, 'PUT');
      expect(adapter.requests.single.data, {
        'tableEnabled': false,
        'takeawayEnabled': true,
      });
    });

    test('a missing or non-boolean field is an error', () async {
      for (final body in [
        {'tableEnabled': true},
        {'tableEnabled': 'true', 'takeawayEnabled': false},
        {'tableEnabled': 1, 'takeawayEnabled': 0},
        <String, Object?>{},
      ]) {
        final (repository, _) = _repository((_) => _json(body));
        expect(
          await repository.get(),
          isA<Error<QrOrderingSettings>>(),
          reason: '$body',
        );
      }
    });

    test('server errors keep their codes', () async {
      for (final (code, status, type) in [
        ('VALIDATION_ERROR', 400, FailureType.validation),
        ('FORBIDDEN', 403, FailureType.forbidden),
        ('RESTAURANT_NOT_FOUND', 404, FailureType.notFound),
      ]) {
        final (repository, _) = _repository(
          (_) => _json({'code': code, 'message': 'english'}, status),
        );
        final failure =
            (await repository.save(_bothOn) as Error<QrOrderingSettings>)
                .failure;
        expect(failure.code, code);
        expect(failure.type, type);
      }
    });
  });

  group('QrOrderingSettingsController', () {
    Future<(QrOrderingSettingsController, _FakeRepository)> loaded([
      QrOrderingSettings stored = _bothOn,
    ]) async {
      final repository = _FakeRepository(stored);
      final controller = QrOrderingSettingsController(repository);
      addTearDown(controller.dispose);
      await controller.load();
      return (controller, repository);
    }

    test('loads, and keeps the failure for a retry', () async {
      final repository = _FakeRepository(_bothOn)
        ..getResult = const Error(_forbidden);
      final controller = QrOrderingSettingsController(repository);
      addTearDown(controller.dispose);
      await controller.load();
      expect(controller.settings, isNull);
      expect(controller.loadFailure?.code, 'FORBIDDEN');

      repository.getResult = null;
      await controller.load();
      expect(controller.settings, _bothOn);
      expect(controller.loadFailure, isNull);
      expect(repository.gets, 2);
    });

    test('saves one channel, sending the other unchanged', () async {
      final (controller, repository) = await loaded();
      final failure = await controller.setEnabled(
        QrOrderingChannel.table,
        false,
      );
      expect(failure, isNull);
      expect(repository.saved.single, _tableOff);
      expect(controller.settings, _tableOff);
      expect(controller.isOn(QrOrderingChannel.table), isFalse);
      expect(controller.isOn(QrOrderingChannel.takeaway), isTrue);
    });

    test(
      'shows the requested value while saving and blocks a second save',
      () async {
        final (controller, repository) = await loaded();
        repository.gate = Completer<void>();
        final pending = controller.setEnabled(QrOrderingChannel.table, false);
        expect(controller.saving, QrOrderingChannel.table);
        expect(controller.isOn(QrOrderingChannel.table), isFalse);

        expect(
          await controller.setEnabled(QrOrderingChannel.takeaway, false),
          isNull,
        );
        expect(repository.saved, hasLength(1));

        repository.gate!.complete();
        await pending;
        expect(controller.saving, isNull);
        expect(controller.settings, _tableOff);
      },
    );

    test('a failed save returns the failure and goes back', () async {
      final (controller, repository) = await loaded();
      repository.saveFailure = _forbidden;
      final failure = await controller.setEnabled(
        QrOrderingChannel.takeaway,
        false,
      );
      expect(failure?.code, 'FORBIDDEN');
      expect(controller.settings, _bothOn);
      expect(controller.isOn(QrOrderingChannel.takeaway), isTrue);
      expect(controller.saving, isNull);
    });

    test('nothing is sent when the value does not change', () async {
      final (controller, repository) = await loaded(_tableOff);
      expect(
        await controller.setEnabled(QrOrderingChannel.table, false),
        isNull,
      );
      expect(repository.saved, isEmpty);
    });
  });
}
