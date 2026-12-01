import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/section_header.dart';
import '../../domain/entities/change_password_input.dart';

class ChangePasswordPage extends ConsumerStatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  ConsumerState<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends ConsumerState<ChangePasswordPage> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  final _currentFocus = FocusNode();
  final _newFocus = FocusNode();
  final _confirmFocus = FocusNode();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _submitting = false;

  String? _currentError;
  String? _newError;
  String? _confirmError;
  String? _generalError;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    _currentFocus.dispose();
    _newFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  void _clearFieldError(String field) {
    if (_generalError == null &&
        ((field == 'currentPassword' && _currentError == null) ||
            (field == 'newPassword' && _newError == null) ||
            (field == 'confirmNewPassword' && _confirmError == null))) {
      return;
    }
    setState(() {
      _generalError = null;
      if (field == 'currentPassword') _currentError = null;
      if (field == 'newPassword') _newError = null;
      if (field == 'confirmNewPassword') _confirmError = null;
    });
  }

  bool _validateClient(AppLocalizations l10n) {
    final current = _currentController.text;
    final next = _newController.text;
    final confirm = _confirmController.text;

    String? currentError;
    String? newError;
    String? confirmError;

    if (current.isEmpty) {
      currentError = l10n.authChangePasswordCurrentRequired;
    } else if (current.length > 200) {
      currentError = l10n.authChangePasswordCurrentTooLong;
    }

    if (next.isEmpty) {
      newError = l10n.authChangePasswordNewRequired;
    } else if (next.length < 8 || next.length > 100) {
      newError = l10n.authChangePasswordNewLength;
    } else if (current.isNotEmpty && next == current) {
      newError = l10n.errPasswordUnchanged;
    }

    if (confirm.isEmpty) {
      confirmError = l10n.authChangePasswordConfirmRequired;
    } else if (confirm.length < 8 || confirm.length > 100) {
      confirmError = l10n.authChangePasswordConfirmLength;
    } else if (next.isNotEmpty && confirm != next) {
      confirmError = l10n.errPasswordConfirmationMismatch;
    }

    setState(() {
      _currentError = currentError;
      _newError = newError;
      _confirmError = confirmError;
      _generalError = null;
    });

    return currentError == null && newError == null && confirmError == null;
  }

  Future<void> _submit() async {
    if (_submitting) return;
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    if (!_validateClient(l10n)) return;

    setState(() {
      _submitting = true;
      _generalError = null;
    });

    final input = ChangePasswordInput(
      currentPassword: _currentController.text,
      newPassword: _newController.text,
      confirmNewPassword: _confirmController.text,
    );

    final result = await ref.read(changePasswordUseCaseProvider)(input);
    if (!mounted) return;

    switch (result) {
      case Success():
        _currentController.clear();
        _newController.clear();
        _confirmController.clear();
        setState(() => _submitting = false);
        ref
            .read(authControllerProvider)
            .completePasswordChangeSignOut(
              notice: l10n.authChangePasswordSuccess,
            );
      case Error(:final failure):
        setState(() => _submitting = false);
        _applyServerFailure(l10n, failure);
    }
  }

  void _applyServerFailure(AppLocalizations l10n, Failure failure) {
    if (failure.code == 'UNAUTHORIZED' ||
        failure.code == 'ACCOUNT_INACTIVE' ||
        failure.type == FailureType.unauthorized) {
      ref
          .read(authControllerProvider)
          .completePasswordChangeSignOut(errorMessage: failure.message);
      return;
    }

    if (failure.code == 'INVALID_CREDENTIALS' ||
        failure.type == FailureType.invalidCredentials) {
      setState(() {
        _currentError = l10n.authChangePasswordCurrentIncorrect;
        _generalError = null;
      });
      return;
    }

    if (failure.code == 'PASSWORD_UNCHANGED') {
      setState(() {
        _newError = failure.fieldErrors['newPassword'] ?? failure.message;
        _generalError = null;
      });
      return;
    }

    if (failure.code == 'PASSWORD_CONFIRMATION_MISMATCH') {
      setState(() {
        _confirmError =
            failure.fieldErrors['confirmNewPassword'] ?? failure.message;
        _generalError = null;
      });
      return;
    }

    if (failure.code == 'VALIDATION_ERROR' && failure.fieldErrors.isNotEmpty) {
      final currentErr = failure.fieldErrors['currentPassword'];
      final newErr = failure.fieldErrors['newPassword'];
      final confirmErr = failure.fieldErrors['confirmNewPassword'];
      final hasMappedField =
          currentErr != null || newErr != null || confirmErr != null;
      setState(() {
        _currentError = currentErr;
        _newError = newErr;
        _confirmError = confirmErr;
        _generalError = hasMappedField ? null : failure.message;
      });
      return;
    }

    setState(() {
      _generalError = failure.message;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final infoTone = context.tone(AppTone.info);
    final l10n = context.l10n;

    return PopScope(
      canPop: !_submitting,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.authChangePasswordTitle)),
        body: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.xxxl,
              ),
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: infoTone.background,
                        border: Border.all(color: infoTone.border),
                        borderRadius: AppRadius.smAll,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 20,
                              color: infoTone.foreground,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                l10n.authChangePasswordNotice,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: infoTone.foreground,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SectionHeader(
                              l10n.authChangePasswordTitle,
                              icon: Icons.lock_outline,
                              padding: EdgeInsets.zero,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            if (_generalError != null) ...[
                              ErrorBanner(
                                key: const Key('change-password-general-error'),
                                message: _generalError!,
                              ),
                              const SizedBox(height: AppSpacing.md),
                            ],
                            _PasswordField(
                              fieldKey: const Key(
                                'change-password-current-field',
                              ),
                              visibilityKey: const Key(
                                'change-password-current-visibility',
                              ),
                              controller: _currentController,
                              focusNode: _currentFocus,
                              enabled: !_submitting,
                              obscureText: _obscureCurrent,
                              label: l10n.authChangePasswordCurrentLabel,
                              hintText: l10n.authChangePasswordCurrentHint,
                              errorText: _currentError,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.password],
                              onChanged: (_) =>
                                  _clearFieldError('currentPassword'),
                              onSubmitted: (_) => _newFocus.requestFocus(),
                              onToggleVisibility: () => setState(
                                () => _obscureCurrent = !_obscureCurrent,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            _PasswordField(
                              fieldKey: const Key('change-password-new-field'),
                              visibilityKey: const Key(
                                'change-password-new-visibility',
                              ),
                              controller: _newController,
                              focusNode: _newFocus,
                              enabled: !_submitting,
                              obscureText: _obscureNew,
                              label: l10n.authChangePasswordNewLabel,
                              hintText: l10n.authChangePasswordNewHint,
                              helperText: l10n.authChangePasswordNewHelper,
                              errorText: _newError,
                              textInputAction: TextInputAction.next,
                              autofillHints: const [AutofillHints.newPassword],
                              onChanged: (_) => _clearFieldError('newPassword'),
                              onSubmitted: (_) => _confirmFocus.requestFocus(),
                              onToggleVisibility: () =>
                                  setState(() => _obscureNew = !_obscureNew),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            _PasswordField(
                              fieldKey: const Key(
                                'change-password-confirm-field',
                              ),
                              visibilityKey: const Key(
                                'change-password-confirm-visibility',
                              ),
                              controller: _confirmController,
                              focusNode: _confirmFocus,
                              enabled: !_submitting,
                              obscureText: _obscureConfirm,
                              label: l10n.authChangePasswordConfirmLabel,
                              hintText: l10n.authChangePasswordConfirmHint,
                              errorText: _confirmError,
                              textInputAction: TextInputAction.done,
                              autofillHints: const [AutofillHints.newPassword],
                              onChanged: (_) =>
                                  _clearFieldError('confirmNewPassword'),
                              onSubmitted: (_) => _submit(),
                              onToggleVisibility: () => setState(
                                () => _obscureConfirm = !_obscureConfirm,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            FilledButton(
                              key: const Key('change-password-submit-button'),
                              onPressed: _submitting ? null : _submit,
                              style: FilledButton.styleFrom(
                                minimumSize: const Size.fromHeight(48),
                                shape: const RoundedRectangleBorder(
                                  borderRadius: AppRadius.buttonAll,
                                ),
                              ),
                              child: _submitting
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox.square(
                                          dimension: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: colors.onSurfaceVariant,
                                          ),
                                        ),
                                        const SizedBox(width: AppSpacing.sm),
                                        Flexible(
                                          child: Text(
                                            l10n.authChangePasswordSubmitting,
                                          ),
                                        ),
                                      ],
                                    )
                                  : Text(l10n.authChangePasswordSubmit),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField({
    required this.fieldKey,
    required this.visibilityKey,
    required this.controller,
    required this.focusNode,
    required this.enabled,
    required this.obscureText,
    required this.label,
    required this.hintText,
    required this.textInputAction,
    required this.autofillHints,
    required this.onChanged,
    required this.onSubmitted,
    required this.onToggleVisibility,
    this.helperText,
    this.errorText,
  });

  final Key fieldKey;
  final Key visibilityKey;
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool enabled;
  final bool obscureText;
  final String label;
  final String hintText;
  final String? helperText;
  final String? errorText;
  final TextInputAction textInputAction;
  final Iterable<String> autofillHints;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onToggleVisibility;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextField(
      key: fieldKey,
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      obscureText: obscureText,
      autocorrect: false,
      enableSuggestions: false,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        helperText: helperText,
        helperMaxLines: 3,
        errorText: errorText,
        errorMaxLines: 3,
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          key: visibilityKey,
          onPressed: enabled ? onToggleVisibility : null,
          tooltip: obscureText ? l10n.authShowPassword : l10n.authHidePassword,
          icon: Icon(
            obscureText
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
          ),
        ),
      ),
    );
  }
}
