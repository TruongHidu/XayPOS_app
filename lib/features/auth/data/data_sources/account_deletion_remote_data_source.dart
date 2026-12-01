import 'package:dio/dio.dart';

import '../dto/account_deletion_dto.dart';

abstract interface class AccountDeletionRemoteDataSource {
  Future<AccountDeletionPreviewDto> getPreview();

  Future<AccountDeletionReceiptDto> requestDeletion(
    AccountDeletionRequestDto request,
  );

  Future<AccountDeletionCancelResultDto> cancelDeletion(
    AccountDeletionCancelRequestDto request,
  );
}

class AccountDeletionRemoteDataSourceImpl
    implements AccountDeletionRemoteDataSource {
  const AccountDeletionRemoteDataSourceImpl({
    required Dio authenticated,
    required Dio raw,
  }) : _authenticated = authenticated,
       _raw = raw;

  final Dio _authenticated;
  final Dio _raw;

  @override
  Future<AccountDeletionPreviewDto> getPreview() async {
    final response = await _authenticated.get<Map<String, dynamic>>(
      '/api/v1/auth/me/deletion-preview',
    );
    return AccountDeletionPreviewDto.fromJson(response.data!);
  }

  @override
  Future<AccountDeletionReceiptDto> requestDeletion(
    AccountDeletionRequestDto request,
  ) async {
    final response = await _authenticated.post<Map<String, dynamic>>(
      '/api/v1/auth/me/deletion-request',
      data: request.toJson(),
    );
    return AccountDeletionReceiptDto.fromJson(response.data!);
  }

  @override
  Future<AccountDeletionCancelResultDto> cancelDeletion(
    AccountDeletionCancelRequestDto request,
  ) async {
    final response = await _raw.post<Map<String, dynamic>>(
      '/api/v1/auth/account-deletion/cancel',
      data: request.toJson(),
    );
    return AccountDeletionCancelResultDto.fromJson(response.data!);
  }
}
