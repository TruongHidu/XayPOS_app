import '../../../../core/auth/session_events.dart';
import '../../../../core/network/api_error_mapper.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/account_deletion.dart';
import '../../domain/entities/login_credentials.dart';
import '../../domain/repositories/account_deletion_repository.dart';
import '../data_sources/account_deletion_remote_data_source.dart';
import '../data_sources/auth_local_data_source.dart';
import '../dto/account_deletion_dto.dart';

class AccountDeletionRepositoryImpl implements AccountDeletionRepository {
  const AccountDeletionRepositoryImpl({
    required AccountDeletionRemoteDataSource remote,
    required AuthLocalDataSource local,
    SessionEvents? sessionEvents,
  }) : _remote = remote,
       _local = local,
       _sessionEvents = sessionEvents;

  final AccountDeletionRemoteDataSource _remote;
  final AuthLocalDataSource _local;
  final SessionEvents? _sessionEvents;

  @override
  Future<Result<AccountDeletionPreview>> getPreview() async {
    try {
      final dto = await _remote.getPreview();
      return Success(dto.toDomain());
    } on Object catch (error) {
      return Error(ApiErrorMapper.fromException(error));
    }
  }

  @override
  Future<Result<AccountDeletionRequestReceipt>> requestDeletion(
    AccountDeletionRequestInput input,
  ) async {
    try {
      final dto = await _remote.requestDeletion(
        AccountDeletionRequestDto.fromDomain(input),
      );
      _sessionEvents?.beginScope();
      await _local.clear();
      return Success(dto.toDomain());
    } on Object catch (error) {
      return Error(ApiErrorMapper.fromException(error));
    }
  }

  @override
  Future<Result<AccountDeletionCancelResult>> cancelDeletion(
    LoginCredentials credentials,
  ) async {
    try {
      final dto = await _remote.cancelDeletion(
        AccountDeletionCancelRequestDto.fromDomain(credentials),
      );
      return Success(dto.toDomain());
    } on Object catch (error) {
      return Error(ApiErrorMapper.fromException(error));
    }
  }
}
