import '../../../../core/result/result.dart';
import '../entities/account_deletion.dart';
import '../repositories/account_deletion_repository.dart';

class RequestAccountDeletion {
  const RequestAccountDeletion(this._repository);

  final AccountDeletionRepository _repository;

  Future<Result<AccountDeletionRequestReceipt>> call(
    AccountDeletionRequestInput input,
  ) => _repository.requestDeletion(input);
}
