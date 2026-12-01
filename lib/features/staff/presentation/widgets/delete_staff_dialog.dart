import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../domain/entities/staff_member.dart';
import 'staff_member_card.dart';

class DeleteStaffDialog extends StatefulWidget {
  const DeleteStaffDialog({
    super.key,
    required this.staff,
    required this.onSubmit,
    this.fieldErrors,
  });

  final StaffMember staff;
  final Map<String, String> Function()? fieldErrors;
  final Future<String?> Function({required String staffId, String? reason})
  onSubmit;

  @override
  State<DeleteStaffDialog> createState() => _DeleteStaffDialogState();
}

class _DeleteStaffDialogState extends State<DeleteStaffDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();

  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || !_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    final trimmed = _reasonController.text.trim();
    final error = await widget.onSubmit(
      staffId: widget.staff.id,
      reason: trimmed.isEmpty ? null : trimmed,
    );

    if (!mounted) return;
    if (error != null) {
      setState(() {
        _isSubmitting = false;
        _errorMessage = error;
      });
    } else {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final danger = context.tone(AppTone.danger);

    return ResponsiveDialog(
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          onChanged: () {
            if (_errorMessage != null) setState(() => _errorMessage = null);
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: danger.background,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm + 2),
                      child: Icon(
                        Icons.delete_forever_outlined,
                        color: danger.foreground,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      l10n.staffDeleteTitle,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: AppRadius.smAll,
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      StaffAvatar(name: widget.staff.name, radius: 18),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.staff.name,
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              '${widget.staff.role.name} · ${widget.staff.email}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              DecoratedBox(
                key: const ValueKey('delete-staff-warning'),
                decoration: BoxDecoration(
                  color: danger.background,
                  border: Border.all(color: danger.border),
                  borderRadius: AppRadius.smAll,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.staffDeleteWarningMain,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: danger.foreground,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.staffDeleteWarningSub,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: danger.foreground,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: AppSpacing.md),
                ErrorBanner(
                  key: const ValueKey('delete-staff-error'),
                  message: _errorMessage!,
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              TextFormField(
                key: const ValueKey('delete-staff-reason-field'),
                controller: _reasonController,
                enabled: !_isSubmitting,
                forceErrorText: _errorMessage == null
                    ? null
                    : widget.fieldErrors?.call()['reason'],
                minLines: 2,
                maxLines: 3,
                maxLength: 500,
                decoration: InputDecoration(
                  labelText: l10n.staffDeleteReasonLabel,
                  hintText: l10n.staffDeleteReasonHint,
                ),
                validator: (value) {
                  if (value != null && value.trim().length > 500) {
                    return l10n.staffErrReasonMax;
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  OutlinedButton(
                    key: const ValueKey('delete-staff-cancel-button'),
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(false),
                    child: Text(l10n.commonCancel),
                  ),
                  FilledButton(
                    key: const ValueKey('delete-staff-confirm-button'),
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.error,
                      foregroundColor: colors.onError,
                    ),
                    onPressed: _isSubmitting ? null : _submit,
                    child: _isSubmitting
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: colors.onError,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Flexible(child: Text(l10n.staffDeleting)),
                            ],
                          )
                        : Text(l10n.staffActionDeletePermanent),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
