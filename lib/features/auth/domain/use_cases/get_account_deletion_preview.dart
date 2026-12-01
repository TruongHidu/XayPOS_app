import '../../../../core/result/result.dart';
import '../entities/account_deletion.dart';
import '../repositories/account_deletion_repository.dart';

class GetAccountDeletionPreview {
  const GetAccountDeletionPreview(this._repository);

  final AccountDeletionRepository _repository;

  Future<Result<AccountDeletionPreview>> call() => _repository.getPreview();
}
