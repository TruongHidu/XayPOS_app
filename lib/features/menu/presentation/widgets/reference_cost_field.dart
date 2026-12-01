import 'package:flutter/material.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/validation/menu_validation.dart';
import 'menu_dialogs.dart';
import '../../../../core/ui/widgets/confirm_dialog.dart';

/// Edits an explicit price intent; displaying a numeric zero never confirms it.
class ReferenceCostField extends StatelessWidget {
  const ReferenceCostField({
    super.key,
    required this.controller,
    required this.fieldKey,
    required this.configured,
    required this.edited,
    required this.creating,
    required this.onChanged,
    required this.onClear,
    required this.onConfirmZero,
    required this.canConfirmZero,
    this.configurationChange,
    this.errorText,
    this.baseUnit = '',
    this.manualBackup = false,
    this.receiptCosted = false,
  });
  final TextEditingController controller;
  final String fieldKey, baseUnit;
  final bool configured, edited, creating, canConfirmZero, manualBackup;
  final bool receiptCosted;
  final bool? configurationChange;
  final String? errorText;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear, onConfirmZero;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = configurationChange == false
        ? l10n.menuRefCostWillClear
        : configurationChange == true
        ? l10n.menuRefCostWillConfirmZero
        : edited && controller.text.trim().isNotEmpty
        ? l10n.menuRefCostWillConfirmInput
        : configured
        ? l10n.menuRefCostConfigured
        : l10n.menuCostNotConfigured;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          key: ValueKey(fieldKey),
          controller: controller,
          forceErrorText: errorText,
          decoration: menuField(
            manualBackup
                ? l10n.menuManualRefCostLabel
                : l10n.menuRefCostPerUnitLabel,
            helper: baseUnit.isEmpty
                ? l10n.menuRefCostHelperDefault
                : l10n.menuRefCostHelperWithUnit(baseUnit),
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: onChanged,
          validator: (value) =>
              MenuValidation.optionalPrice(value) ??
              (!creating &&
                      edited &&
                      (value ?? '').trim().isEmpty &&
                      configurationChange != false
                  ? l10n.menuRefCostEnterOrClearError
                  : null),
        ),
        const SizedBox(height: 6),
        Text(state),
        if (manualBackup) Text(l10n.menuRefCostManualNote),
        if (receiptCosted) Text(l10n.menuRefCostReceiptNote),
        if (!creating)
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              if (canConfirmZero)
                TextButton.icon(
                  key: ValueKey('$fieldKey-confirm-zero'),
                  style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                  onPressed: onConfirmZero,
                  icon: const Icon(Icons.check_circle_outline),
                  label: Text(l10n.menuRefCostConfirmZeroAction),
                ),
              TextButton.icon(
                key: ValueKey('$fieldKey-clear'),
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: onClear,
                icon: const Icon(Icons.clear),
                label: Text(l10n.menuRefCostClearAction),
              ),
            ],
          ),
      ],
    );
  }
}

Future<bool> confirmReferenceCostClear(BuildContext context) async {
  final l10n = context.l10n;
  return showAppConfirmDialog(
    context,
    title: l10n.menuRefCostClearTitle,
    message: l10n.menuRefCostClearMessage,
    cancelLabel: l10n.menuRefCostKeepAction,
    confirmLabel: l10n.menuRefCostClearConfirm,
    destructive: true,
  );
}
