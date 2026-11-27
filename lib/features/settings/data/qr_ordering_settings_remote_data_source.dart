import 'package:dio/dio.dart';

import '../domain/entities/qr_ordering_settings.dart';

class QrOrderingSettingsRemoteDataSource {
  const QrOrderingSettingsRemoteDataSource(this._dio);

  final Dio _dio;

  static const path = '/api/v1/restaurants/me/qr-ordering';

  Future<QrOrderingSettings> get() async {
    final response = await _dio.get<Map<String, dynamic>>(path);
    return parse(response.data);
  }

  Future<QrOrderingSettings> save(QrOrderingSettings settings) async {
    final response = await _dio.put<Map<String, dynamic>>(
      path,
      data: settings.toJson(),
    );
    return parse(response.data);
  }

  /// GET and PUT answer `{tableEnabled, takeawayEnabled}`, both booleans.
  static QrOrderingSettings parse(Map<String, dynamic>? json) {
    final table = json?['tableEnabled'];
    final takeaway = json?['takeawayEnabled'];
    if (table is! bool || takeaway is! bool) {
      throw const FormatException('Invalid QR ordering settings');
    }
    return QrOrderingSettings(tableEnabled: table, takeawayEnabled: takeaway);
  }
}
