import 'package:dio/dio.dart';
import '../../../../core/network/binary_download.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/table_entities.dart';
import '../../domain/entities/table_inputs.dart';
import '../../domain/entities/table_query.dart';
import '../dto/table_dto.dart';
import '../dto/table_requests.dart';

class TablesRemoteDataSource {
  TablesRemoteDataSource(this._dio);
  final Dio _dio;
  Future<TablePage<TableArea>> tableAreaList(TableQuery query) async {
    final response = await _dio.get<dynamic>(
      '/api/v1/table-areas',
      queryParameters: _query(query, TableQueryKind.areas),
    );
    return TableDto.page(response.data, TableDto.tableArea);
  }

  Future<TableArea> tableAreaDetail(String id) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.get<dynamic>('/api/v1/table-areas/$key');
    return TableDto.tableArea(response.data);
  }

  Future<TableArea> tableAreaCreate(CreateTableAreaInput input) async {
    final response = await _dio.post<dynamic>(
      '/api/v1/table-areas',
      data: TableRequests.createTableArea(input),
    );
    return TableDto.tableArea(response.data);
  }

  Future<TableArea> tableAreaUpdate(
    String id,
    UpdateTableAreaInput input,
  ) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.patch<dynamic>(
      '/api/v1/table-areas/$key',
      data: TableRequests.updateTableArea(input),
    );
    return TableDto.tableArea(response.data);
  }

  Future<TableArea> tableAreaSetStatus(
    String id,
    bool active,
    int version,
  ) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.patch<dynamic>(
      '/api/v1/table-areas/$key/status',
      data: {'active': active, 'expectedVersion': version},
    );
    return TableDto.tableArea(response.data);
  }

  Future<void> tableAreaDelete(String id, int version) async {
    final key = Uri.encodeComponent(id);
    await _dio.delete<dynamic>(
      '/api/v1/table-areas/$key',
      queryParameters: {'expectedVersion': version},
    );
  }

  Future<TablePage<RestaurantTable>> restaurantTableList(
    TableQuery query,
  ) async {
    final response = await _dio.get<dynamic>(
      '/api/v1/tables',
      queryParameters: _query(query, TableQueryKind.tables),
    );
    return TableDto.page(response.data, TableDto.restaurantTable);
  }

  Future<RestaurantTable> restaurantTableDetail(String id) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.get<dynamic>('/api/v1/tables/$key');
    return TableDto.restaurantTable(response.data);
  }

  Future<RestaurantTable> restaurantTableCreate(
    CreateRestaurantTableInput input,
  ) async {
    final response = await _dio.post<dynamic>(
      '/api/v1/tables',
      data: TableRequests.createRestaurantTable(input),
    );
    return TableDto.restaurantTable(response.data);
  }

  Future<RestaurantTable> restaurantTableUpdate(
    String id,
    UpdateRestaurantTableInput input,
  ) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.patch<dynamic>(
      '/api/v1/tables/$key',
      data: TableRequests.updateRestaurantTable(input),
    );
    return TableDto.restaurantTable(response.data);
  }

  Future<RestaurantTable> restaurantTableSetStatus(
    String id,
    TableStatus status,
    int version,
  ) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.patch<dynamic>(
      '/api/v1/tables/$key/status',
      data: {'status': status.code, 'expectedVersion': version},
    );
    return TableDto.restaurantTable(response.data);
  }

  Future<RestaurantTable> restaurantTableAssignArea(
    String id,
    String? areaId,
    int version,
  ) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.patch<dynamic>(
      '/api/v1/tables/$key/area',
      data: TableRequests.assignment(areaId, version),
    );
    return TableDto.restaurantTable(response.data);
  }

  Future<void> restaurantTableDelete(String id, int version) async {
    final key = Uri.encodeComponent(id);
    await _dio.delete<dynamic>(
      '/api/v1/tables/$key',
      queryParameters: {'expectedVersion': version},
    );
  }

  Future<TableQrPayload> restaurantTableQr(String id) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.get<dynamic>('/api/v1/tables/$key/qr');
    return TableDto.tableQrPayload(response.data);
  }

  Future<TableQrPayload> restaurantTableRotateQr(String id, int version) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.post<dynamic>(
      '/api/v1/tables/$key/qr/rotate',
      data: {'expectedVersion': version},
    );
    return TableDto.tableQrPayload(response.data);
  }

  /// Bare QR code PNG for the table's customer link.
  Future<Result<DownloadedFile>> restaurantTableQrImage(
    String id, {
    String? code,
    int size = 1024,
  }) => getBinary(
    _dio,
    '/api/v1/tables/${Uri.encodeComponent(id)}/qr/image',
    query: {'format': 'png', 'size': size},
    fallbackName: 'qr-ban-${asciiSlug(code ?? 'ban')}.png',
  );

  /// Printable A6 table card PNG (1240 × 1748).
  Future<Result<DownloadedFile>> restaurantTableQrCard(
    String id, {
    String? code,
  }) => getBinary(
    _dio,
    '/api/v1/tables/${Uri.encodeComponent(id)}/qr/card',
    fallbackName: 'the-qr-ban-${asciiSlug(code ?? 'ban')}.png',
  );

  Future<TablePage<TableSession>> tableSessionList(TableQuery query) async {
    final response = await _dio.get<dynamic>(
      '/api/v1/table-sessions',
      queryParameters: _query(query, TableQueryKind.sessions),
    );
    return TableDto.page(response.data, TableDto.tableSession);
  }

  Future<TableSession> tableSessionDetail(String id) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.get<dynamic>('/api/v1/table-sessions/$key');
    return TableDto.tableSession(response.data);
  }

  Future<TableSession?> tableSessionCurrent(String id) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.get<dynamic>(
      '/api/v1/tables/$key/current-session',
    );
    if (response.statusCode == 204) return null;
    return TableDto.tableSession(response.data);
  }

  Future<TableSession> tableSessionOpen(
    String id,
    OpenTableSessionInput input,
  ) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.post<dynamic>(
      '/api/v1/tables/$key/sessions',
      data: TableRequests.openTableSession(input),
    );
    return TableDto.tableSession(response.data);
  }

  Future<TableSession> tableSessionOpenMulti(
    OpenMultiTableSessionInput input,
  ) async {
    final response = await _dio.post<dynamic>(
      '/api/v1/table-sessions',
      data: TableRequests.openMultiTableSession(input),
    );
    return TableDto.tableSession(response.data);
  }

  Future<TableSession> tableSessionAttachTables(
    String sessionId,
    AttachSessionTablesInput input,
  ) async {
    final key = Uri.encodeComponent(sessionId);
    final response = await _dio.post<dynamic>(
      '/api/v1/table-sessions/$key/tables',
      data: TableRequests.attachSessionTables(input),
    );
    return TableDto.tableSession(response.data);
  }

  Future<TableSession> tableSessionDetachTable(
    String sessionId,
    String tableId,
    DetachSessionTableInput input,
  ) async {
    final sKey = Uri.encodeComponent(sessionId);
    final tKey = Uri.encodeComponent(tableId);
    final response = await _dio.post<dynamic>(
      '/api/v1/table-sessions/$sKey/tables/$tKey/detach',
      data: TableRequests.detachSessionTable(input),
    );
    return TableDto.tableSession(response.data);
  }

  Future<TableSession> tableSessionUpdate(
    String id,
    UpdateTableSessionInput input,
  ) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.patch<dynamic>(
      '/api/v1/table-sessions/$key',
      data: TableRequests.updateTableSession(input),
    );
    return TableDto.tableSession(response.data);
  }

  Future<TableSession> tableSessionCancel(
    String id,
    String reason,
    int version,
  ) async {
    final key = Uri.encodeComponent(id);
    final response = await _dio.post<dynamic>(
      '/api/v1/table-sessions/$key/cancel',
      data: {'reason': reason, 'expectedVersion': version},
    );
    return TableDto.tableSession(response.data);
  }

  Future<TableSessionTransferResult> tableSessionTransfer(
    String id,
    TransferTableSessionInput input,
    String idempotencyKey,
  ) async {
    final key = Uri.encodeComponent(id);
    late final Response<dynamic> response;
    try {
      response = await _dio.post<dynamic>(
        '/api/v1/table-sessions/$key/transfer',
        data: TableRequests.transferTableSession(input),
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Idempotency-Key': idempotencyKey,
          },
        ),
      );
    } on DioException catch (error) {
      if ((error.response?.statusCode ?? 0) >= 500) {
        throw const _UncertainTableTransferException();
      }
      rethrow;
    }
    final replayHeader = response.headers.value('Idempotency-Replayed');
    final replayed = switch (replayHeader?.toLowerCase()) {
      'true' => true,
      'false' => false,
      _ => null,
    };
    return TableSessionTransferResult(
      session: TableDto.tableSession(response.data),
      replayed: replayed,
    );
  }

  Future<TablePage<TableSessionTransferHistoryEntry>> tableSessionTransfers(
    String id, {
    required int page,
    required int size,
  }) async {
    if (page < 0 || size < 1 || size > 100) {
      throw const FormatException('Invalid transfer history query');
    }
    final key = Uri.encodeComponent(id);
    final response = await _dio.get<dynamic>(
      '/api/v1/table-sessions/$key/transfers',
      queryParameters: {'page': page, 'size': size},
    );
    return TableDto.page(response.data, TableDto.tableSessionTransfer);
  }
}

class _UncertainTableTransferException implements Exception {
  const _UncertainTableTransferException();
}

Map<String, dynamic> _query(TableQuery q, TableQueryKind kind) {
  if (!q.valid(kind)) throw const FormatException('Invalid query');
  return {
    'page': q.page,
    'size': q.size,
    'sortBy': q.sortBy,
    'direction': q.direction,
    if (kind != TableQueryKind.sessions && q.q.trim().isNotEmpty)
      'q': q.q.trim(),
    if (kind == TableQueryKind.areas && q.active != null) 'active': q.active,
    if (kind == TableQueryKind.tables) ...{
      if (q.areaId != null) 'areaId': q.areaId,
      if (q.status != null) 'status': q.status!.code,
      if (q.occupied != null) 'occupied': q.occupied,
    },
    if (kind == TableQueryKind.sessions) ...{
      if (q.tableId != null) 'tableId': q.tableId,
      if (q.sessionStatus != null) 'status': q.sessionStatus!.code,
      if (q.openedFrom != null)
        'openedFrom': q.openedFrom!.toUtc().toIso8601String(),
      if (q.openedTo != null) 'openedTo': q.openedTo!.toUtc().toIso8601String(),
    },
  };
}
