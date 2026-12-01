import 'package:flutter/foundation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/account_deletion.dart';
import '../../domain/use_cases/get_account_deletion_preview.dart';
import '../../domain/use_cases/request_account_deletion.dart';

class AccountDeletionController extends ChangeNotifier {
  AccountDeletionController({
    required GetAccountDeletionPreview getPreview,
    required RequestAccountDeletion requestDeletion,
  }) : _getPreview = getPreview,
       _requestDeletion = requestDeletion;

  final GetAccountDeletionPreview _getPreview;
  final RequestAccountDeletion _requestDeletion;

  bool _disposed = false;
  bool _loadingPreview = false;
  bool _submitting = false;
  bool _confirmRestaurantDeletion = false;
  bool _obscurePassword = true;
  AccountDeletionPreview? _preview;
  Failure? _previewFailure;
  Failure? _submitFailure;
  AccountDeletionRequestReceipt? _receipt;

  bool get loadingPreview => _loadingPreview;
  bool get submitting => _submitting;
  bool get confirmRestaurantDeletion => _confirmRestaurantDeletion;
  bool get obscurePassword => _obscurePassword;
  AccountDeletionPreview? get preview => _preview;
  Failure? get previewFailure => _previewFailure;
  Failure? get submitFailure => _submitFailure;
  AccountDeletionRequestReceipt? get receipt => _receipt;

  String? get passwordFieldError {
    final failure = _submitFailure;
    if (failure == null) return null;
    if (failure.fieldErrors['currentPassword'] != null) {
      return failure.fieldErrors['currentPassword'];
    }
    if (failure.type == FailureType.invalidCredentials ||
        failure.code == 'INVALID_CREDENTIALS') {
      return currentL10n.authDeletionCurrentPasswordWrong;
    }
    return null;
  }

  String? get reasonFieldError => _submitFailure?.fieldErrors['reason'];

  String? get generalSubmitError {
    final failure = _submitFailure;
    if (failure == null) return null;
    if (passwordFieldError != null &&
        failure.fieldErrors.length <= 1 &&
        (failure.type == FailureType.invalidCredentials ||
            failure.code == 'INVALID_CREDENTIALS' ||
            failure.fieldErrors.containsKey('currentPassword'))) {
      return null;
    }
    if (reasonFieldError != null && failure.fieldErrors.length == 1) {
      return null;
    }
    return failure.message;
  }

  bool canSubmit(String currentPassword) {
    final currentPreview = _preview;
    if (currentPreview == null || _submitting || _receipt != null) {
      return false;
    }
    if (currentPassword.isEmpty) return false;
    if (currentPreview.requiresRestaurantConfirmation &&
        !_confirmRestaurantDeletion) {
      return false;
    }
    return true;
  }

  Future<void> loadPreview() async {
    if (_loadingPreview) return;
    _loadingPreview = true;
    _previewFailure = null;
    _notify();

    final result = await _getPreview();
    if (_disposed) return;

    _loadingPreview = false;
    switch (result) {
      case Success(:final value):
        _preview = value;
        _previewFailure = null;
      case Error(:final failure):
        _previewFailure = failure;
    }
    _notify();
  }

  void setConfirmRestaurantDeletion(bool value) {
    if (_confirmRestaurantDeletion == value) return;
    _confirmRestaurantDeletion = value;
    _submitFailure = null;
    _notify();
  }

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    _notify();
  }

  void clearSubmitError() {
    if (_submitFailure == null) return;
    _submitFailure = null;
    _notify();
  }

  Future<AccountDeletionRequestReceipt?> submit({
    required String currentPassword,
    String? reason,
  }) async {
    final currentPreview = _preview;
    if (currentPreview == null || _submitting) return null;
    final l10n = currentL10n;
    if (currentPassword.isEmpty) {
      _submitFailure = Failure(
        type: FailureType.validation,
        message: l10n.authDeletionCurrentPasswordRequired,
        fieldErrors: {
          'currentPassword': l10n.authDeletionCurrentPasswordRequired,
        },
      );
      _notify();
      return null;
    }
    if (currentPassword.length > 200) {
      _submitFailure = Failure(
        type: FailureType.validation,
        message: l10n.authDeletionPasswordMaxLength,
        fieldErrors: {'currentPassword': l10n.authDeletionPasswordMaxLength},
      );
      _notify();
      return null;
    }
    final trimmedReason = reason?.trim();
    if (trimmedReason != null && trimmedReason.length > 500) {
      _submitFailure = Failure(
        type: FailureType.validation,
        message: l10n.authDeletionReasonMaxLength,
        fieldErrors: {'reason': l10n.authDeletionReasonMaxLength},
      );
      _notify();
      return null;
    }
    if (currentPreview.requiresRestaurantConfirmation &&
        !_confirmRestaurantDeletion) {
      _submitFailure = Failure(
        type: FailureType.validation,
        message: l10n.errRestaurantDeletionConfirmationRequired,
      );
      _notify();
      return null;
    }

    _submitting = true;
    _submitFailure = null;
    _notify();

    final result = await _requestDeletion(
      AccountDeletionRequestInput(
        currentPassword: currentPassword,
        confirmRestaurantDeletion: currentPreview.requiresRestaurantConfirmation
            ? _confirmRestaurantDeletion
            : null,
        reason: trimmedReason != null && trimmedReason.isNotEmpty
            ? trimmedReason
            : null,
      ),
    );
    if (_disposed) return null;

    _submitting = false;
    switch (result) {
      case Success(:final value):
        _receipt = value;
        _notify();
        return value;
      case Error(:final failure):
        _submitFailure = failure;
        _notify();
        return null;
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
