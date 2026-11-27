import '../../../core/network/api_error_mapper.dart';
import '../../../core/result/result.dart';
import '../domain/entities/qr_ordering_settings.dart';
import '../domain/repositories/qr_ordering_settings_repository.dart';
import 'qr_ordering_settings_remote_data_source.dart';

class QrOrderingSettingsRepositoryImpl implements QrOrderingSettingsRepository {
  const QrOrderingSettingsRepositoryImpl(this._remote);

  final QrOrderingSettingsRemoteDataSource _remote;

  @override
  Future<Result<QrOrderingSettings>> get() => _guard(_remote.get);

  @override
  Future<Result<QrOrderingSettings>> save(QrOrderingSettings settings) =>
      _guard(() => _remote.save(settings));

  static Future<Result<T>> _guard<T>(Future<T> Function() call) async {
    try {
      return Success(await call());
    } on Object catch (error) {
      return Error(ApiErrorMapper.fromException(error));
    }
  }
}
