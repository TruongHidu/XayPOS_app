import 'package:flutter/material.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';

import '../../domain/entities/staff_member.dart';
import '../../../../app/theme/app_tokens.dart';

class ToggleStatusDialog extends StatefulWidget {
  const ToggleStatusDialog({
    super.key,
    required this.staff,
    required this.onSubmit,
    this.fieldErrors,
  });

  final StaffMember staff;
  final Map<String, String> Function()? fieldErrors;
  final Future<String?> Function({
    required String staffId,
    required bool active,
    String? reason,
  })
  onSubmit;

  @override
  State<ToggleStatusDialog> createState() => _ToggleStatusDialogState();
}

class _ToggleStatusDialogState extends State<ToggleStatusDialog> {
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
    final willDisable = widget.staff.active;
    if (willDisable && !_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    final error = await widget.onSubmit(
      staffId: widget.staff.id,
      active: !widget.staff.active,
      reason: willDisable ? _reasonController.text.trim() : null,
    );

    if (mounted) {
      if (error != null) {
        setState(() {
          _isSubmitting = false;
          _errorMessage = error;
        });
      } else {
        Navigator.of(context).pop(true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDisabling = widget.staff.active;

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
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isDisabling
                          ? theme.colorScheme.errorContainer
                          : theme.colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isDisabling
                          ? Icons.block_outlined
                          : Icons.check_circle_outline,
                      color: isDisabling
                          ? theme.colorScheme.error
                          : theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isDisabling
                          ? l10n.staffToggleDisableTitle
                          : l10n.staffToggleEnableTitle,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Text(
                isDisabling
                    ? l10n.staffToggleDisableConfirm(widget.staff.name)
                    : l10n.staffToggleEnableConfirm(widget.staff.name),
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),

              if (_errorMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.errorContainer,
                    borderRadius: AppRadius.smAll,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline, color: theme.colorScheme.error),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              if (isDisabling) ...[
                TextFormField(
                  controller: _reasonController,
                  forceErrorText: _errorMessage == null
                      ? null
                      : widget.fieldErrors?.call()['reason'],
                  maxLines: 3,
                  maxLength: 500,
                  decoration: InputDecoration(
                    labelText: l10n.staffDisableReasonLabel,
                    hintText: l10n.staffDisableReasonHint,
                    border: const OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return l10n.staffDisableReasonEmptyError;
                    }
                    if (v.trim().length > 500) {
                      return l10n.staffDisableReasonMaxError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
              ],

              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(l10n.commonCancel),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    style: isDisabling
                        ? FilledButton.styleFrom(
                            backgroundColor: theme.colorScheme.error,
                          )
                        : null,
                    onPressed: _isSubmitting ? null : _submit,
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            isDisabling
                                ? l10n.staffActionDisable
                                : l10n.staffActionEnable,
                          ),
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
