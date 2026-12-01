import 'package:flutter/material.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';

import '../../domain/entities/staff_member.dart';
import '../../domain/entities/staff_role.dart';
import '../../../../app/theme/app_tokens.dart';

class EditStaffDialog extends StatefulWidget {
  const EditStaffDialog({
    super.key,
    required this.staff,
    required this.roles,
    required this.onSubmit,
    this.fieldErrors,
  });

  final StaffMember staff;
  final List<StaffRole> roles;
  final Map<String, String> Function()? fieldErrors;
  final Future<String?> Function({
    required String staffId,
    String? name,
    String? email,
    String? phone,
    String? roleCode,
  })
  onSubmit;

  @override
  State<EditStaffDialog> createState() => _EditStaffDialogState();
}

class _EditStaffDialogState extends State<EditStaffDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;

  late String _selectedRoleCode;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.staff.name);
    _emailController = TextEditingController(text: widget.staff.email);
    _phoneController = TextEditingController(text: widget.staff.phone ?? '');
    _selectedRoleCode = widget.staff.role.code;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    final newName = _nameController.text.trim();
    final newEmail = _emailController.text.trim();
    final newPhone = _phoneController.text.trim();
    final newRoleCode = _selectedRoleCode;

    if (newName == widget.staff.name &&
        newEmail == widget.staff.email &&
        newPhone == (widget.staff.phone ?? '') &&
        newRoleCode == widget.staff.role.code) {
      setState(() {
        _isSubmitting = false;
        _errorMessage = context.l10n.staffErrNoChanges;
      });
      return;
    }
    final error = await widget.onSubmit(
      staffId: widget.staff.id,
      name: newName != widget.staff.name ? newName : null,
      email: newEmail != widget.staff.email ? newEmail : null,
      phone: newPhone != (widget.staff.phone ?? '') ? newPhone : null,
      roleCode: newRoleCode != widget.staff.role.code ? newRoleCode : null,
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

    return ResponsiveDialog(
      child: Form(
        key: _formKey,
        onChanged: () {
          if (_errorMessage != null) setState(() => _errorMessage = null);
        },
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.edit_outlined,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.staffEditTitle,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                    tooltip: l10n.commonClose,
                  ),
                ],
              ),
              const SizedBox(height: 20),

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

              ResponsiveColumns(
                children: [
                  // Name field
                  TextFormField(
                    controller: _nameController,
                    maxLength: 150,
                    forceErrorText: _errorMessage == null
                        ? null
                        : widget.fieldErrors?.call()['name'],
                    decoration: InputDecoration(
                      labelText: l10n.staffFullNameRequiredLabel,
                      prefixIcon: const Icon(Icons.person_outline),
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return l10n.staffFullNameEmptyError;
                      }
                      return null;
                    },
                  ),

                  // Email field
                  TextFormField(
                    controller: _emailController,
                    forceErrorText: _errorMessage == null
                        ? null
                        : widget.fieldErrors?.call()['email'],
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: l10n.staffEmailRequiredLabel,
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: const OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return l10n.staffEmailEmptyError;
                      }
                      if (v.trim().length > 254 ||
                          !RegExp(
                            r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
                          ).hasMatch(v.trim())) {
                        return l10n.staffEmailInvalidError;
                      }
                      return null;
                    },
                  ),

                  // Phone field
                  TextFormField(
                    controller: _phoneController,
                    maxLength: 30,
                    forceErrorText: _errorMessage == null
                        ? null
                        : widget.fieldErrors?.call()['phone'],
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: l10n.authPhoneLabel,
                      hintText: l10n.staffPhoneClearHint,
                      prefixIcon: const Icon(Icons.phone_outlined),
                      border: const OutlineInputBorder(),
                    ),
                  ),

                  // Role selector
                  DropdownButtonFormField<String>(
                    isExpanded: true,
                    forceErrorText: _errorMessage == null
                        ? null
                        : widget.fieldErrors?.call()['roleCode'],
                    value: widget.roles.any((r) => r.code == _selectedRoleCode)
                        ? _selectedRoleCode
                        : null,
                    decoration: InputDecoration(
                      labelText: l10n.staffRoleRequiredLabel,
                      // The role decides what this person can do.
                      helperText: l10n.staffRoleHelper,
                      helperMaxLines: 3,
                      prefixIcon: const Icon(Icons.badge_outlined),
                      border: const OutlineInputBorder(),
                    ),
                    items: widget.roles.map((role) {
                      return DropdownMenuItem<String>(
                        value: role.code,
                        child: Text('${role.name} (${role.code})'),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedRoleCode = val);
                      }
                    },
                    validator: (v) =>
                        v == null ? l10n.staffSelectRoleError : null,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_selectedRoleCode != widget.staff.role.code)
                Text(l10n.staffRoleChangeWarning),
              Text(l10n.staffSessionLogoutWarning),
              const SizedBox(height: 24),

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
                        : Text(l10n.staffSaveChangesBtn),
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
