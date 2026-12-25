import 'package:dio/dio.dart';

import '../../domain/entities/promotion_entities.dart';
import '../../domain/entities/promotion_inputs.dart';
import '../dto/promotion_dto.dart';
import '../dto/promotion_requests.dart';

class PromotionRemoteDataSource {
  const PromotionRemoteDataSource(this._dio);

  final Dio _dio;
  static const path = '/api/v1/promotions';

  Options get _jsonOptions => Options(
    contentType: Headers.jsonContentType,
    headers: const {'Accept': 'application/json'},
  );

  Future<PromotionPage> list(PromotionQuery query) async {
    final response = await _dio.get<Object?>(
      path,
      options: _jsonOptions,
      queryParameters: {
        if (query.status != null) 'status': query.status!.code,
        if (query.discountType != null)
          'discountType': query.discountType!.code,
        if (query.activeOnDate != null)
          'activeOnDate': query.activeOnDate!.toIso8601Date(),
        if (query.q.trim().isNotEmpty) 'q': query.q.trim(),
        'page': query.page,
        'size': query.size,
        'sortBy': query.sortBy.apiValue,
        'direction': query.direction.apiValue,
      },
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid promotion list status');
    }
    return PromotionDto.page(response.data);
  }

  Future<PromotionDetail> detail(String promotionId) async {
    final response = await _dio.get<Object?>(
      '$path/${Uri.encodeComponent(promotionId)}',
      options: _jsonOptions,
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid promotion detail status');
    }
    return PromotionDto.detail(response.data);
  }

  Future<PromotionDetail> create(CreatePromotionInput input) async {
    final response = await _dio.post<Object?>(
      path,
      data: PromotionRequests.create(input),
      options: _jsonOptions,
    );
    if (response.statusCode != 201 && response.statusCode != 200) {
      throw const FormatException('Invalid promotion create status');
    }
    return PromotionDto.detail(response.data);
  }

  Future<PromotionDetail> update(
    String promotionId,
    UpdatePromotionInput input,
  ) async {
    final response = await _dio.put<Object?>(
      '$path/${Uri.encodeComponent(promotionId)}',
      data: PromotionRequests.update(input),
      options: _jsonOptions,
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid promotion update status');
    }
    final detail = PromotionDto.detail(response.data);
    if (detail.id != promotionId) {
      throw const FormatException('Updated promotion id mismatch');
    }
    return detail;
  }

  Future<PromotionDetail> changeStatus(
    String promotionId,
    ChangePromotionStatusInput input,
  ) async {
    final response = await _dio.patch<Object?>(
      '$path/${Uri.encodeComponent(promotionId)}/status',
      data: PromotionRequests.changeStatus(input),
      options: _jsonOptions,
    );
    if (response.statusCode != 200) {
      throw const FormatException('Invalid promotion status change status');
    }
    final detail = PromotionDto.detail(response.data);
    if (detail.id != promotionId) {
      throw const FormatException('Changed promotion id mismatch');
    }
    return detail;
  }
}
