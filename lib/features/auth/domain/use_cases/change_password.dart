import '../../../../core/result/result.dart';
import '../entities/change_password_input.dart';
import '../repositories/auth_repository.dart';

class ChangePassword {
  const ChangePassword(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call(ChangePasswordInput input) =>
      _repository.changePassword(input);
}
