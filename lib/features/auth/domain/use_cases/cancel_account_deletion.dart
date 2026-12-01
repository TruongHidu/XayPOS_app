import '../../../../core/result/result.dart';
import '../entities/account_deletion.dart';
import '../entities/login_credentials.dart';
import '../repositories/account_deletion_repository.dart';

class CancelAccountDeletion {
  const CancelAccountDeletion(this._repository);

  final AccountDeletionRepository _repository;

  Future<Result<AccountDeletionCancelResult>> call(
    LoginCredentials credentials,
  ) => _repository.cancelDeletion(credentials);
}
