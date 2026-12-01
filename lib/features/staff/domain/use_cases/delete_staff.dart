import '../../../../core/result/result.dart';
import '../repositories/staff_repository.dart';

class DeleteStaff {
  const DeleteStaff(this._repository);

  final StaffRepository _repository;

  Future<Result<void>> call({
    required String staffId,
    String? reason,
  }) => _repository.deleteStaff(staffId: staffId, reason: reason);
}
