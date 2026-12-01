import '../../../../core/result/result.dart';
import '../entities/account_deletion.dart';
import '../entities/login_credentials.dart';

abstract interface class AccountDeletionRepository {
  Future<Result<AccountDeletionPreview>> getPreview();

  Future<Result<AccountDeletionRequestReceipt>> requestDeletion(
    AccountDeletionRequestInput input,
  );

  Future<Result<AccountDeletionCancelResult>> cancelDeletion(
    LoginCredentials credentials,
  );
}
