import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../order/domain/entities/order_entities.dart';
import '../../domain/entities/kitchen_queue.dart';
import '../providers/kitchen_providers.dart';

class KitchenRejectItemResult {
  const KitchenRejectItemResult({required this.markOutOfStock});
  final bool markOutOfStock;
}

class KitchenRejectItemDialog extends ConsumerStatefulWidget {
  const KitchenRejectItemDialog({
    super.key,
    required this.item,
    required this.scope,
  });

  final KitchenQueueItem item;
  final Object? scope;

  @override
  ConsumerState<KitchenRejectItemDialog> createState() =>
      _KitchenRejectItemDialogState();
}

class _KitchenRejectItemDialogState
    extends ConsumerState<KitchenRejectItemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  bool _initialized = false;
  bool _markOutOfStock = true;
  bool _submitting = false;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _reasonController.text = context.l10n.kitchenRejectReasonOutOfIngredients;
      _markOutOfStock = true;
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _selectPreset(String text, {required bool defaultOutOfStock}) {
    setState(() {
      _reasonController.text = text;
      _reasonController.selection = TextSelection.collapsed(offset: text.length);
      _markOutOfStock = defaultOutOfStock;
      _error = null;
    });
  }

  Future<void> _submit() async {
    if (_submitting || !_formKey.currentState!.validate()) return;
    final actions = ref.read(kitchenActionsProvider);
    final shouldMarkOutOfStock =
        actions.canMarkMenuOutOfStock && _markOutOfStock;
    setState(() {
      _submitting = true;
      _error = null;
    });
    final result = await actions.rejectItem(
      widget.item,
      reason: _reasonController.text,
      markOutOfStock: shouldMarkOutOfStock,
    );
    if (!mounted || !actions.current) return;
    switch (result) {
      case Success():
        Navigator.of(context).pop(
          KitchenRejectItemResult(markOutOfStock: shouldMarkOutOfStock),
        );
      case Error(failure: final failure):
        setState(() {
          _submitting = false;
          _error = failure.message;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final actions = ref.watch(kitchenActionsProvider);
    ref.watch(kitchenDisplayProvider);
    final currentScope = AccessPolicy.kitchenScope(
      ref.watch(currentSessionProvider),
    );
    if (currentScope != widget.scope) {
      final route = ModalRoute.of(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && route?.isActive == true) {
          Navigator.of(context).removeRoute(route!);
        }
      });
      return const SizedBox.shrink();
    }

    final l10n = context.l10n;
    final theme = Theme.of(context);
    final danger = context.tone(AppTone.danger);
    final warning = context.tone(AppTone.warning);
    final allowed = currentScope == widget.scope && actions.canReject(widget.item);
    final canMarkOutOfStock = actions.canMarkMenuOutOfStock;
    final seating = widget.item.serviceType == ServiceType.takeaway
        ? l10n.orderLabelServiceTakeaway
        : (widget.item.seating.isEmpty
              ? l10n.orderLabelServiceDineIn
              : widget.item.seating);
    final currentText = _reasonController.text.trim();
    final presets = [
      (l10n.kitchenRejectReasonOutOfIngredients, true),
      (l10n.kitchenRejectReasonOutOfDish, true),
      (l10n.kitchenRejectReasonCookingIssue, false),
    ];

    return PopScope(
      canPop: !_submitting,
      child: AlertDialog(
        title: Text(l10n.kitchenRejectDialogTitle),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.item.quantity} ${widget.item.unit} · ${widget.item.itemName}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${widget.item.orderCode} · $seating',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final (label, defaultOutOfStock) in presets)
                        ChoiceChip(
                          label: Text(label),
                          selected: currentText == label,
                          onSelected: _submitting
                              ? null
                              : (_) => _selectPreset(
                                  label,
                                  defaultOutOfStock: defaultOutOfStock,
                                ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    key: const ValueKey('kitchen-reject-reason-field'),
                    controller: _reasonController,
                    enabled: !_submitting,
                    maxLines: 3,
                    maxLength: 1000,
                    decoration: InputDecoration(
                      labelText: l10n.kitchenRejectReasonLabel,
                      hintText: l10n.kitchenRejectReasonHint,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() => _error = null),
                    validator: (value) {
                      final trimmed = value?.trim() ?? '';
                      if (trimmed.isEmpty) {
                        return l10n.kitchenRejectReasonRequired;
                      }
                      if (trimmed.length > 1000) {
                        return l10n.kitchenRejectReasonTooLong;
                      }
                      return null;
                    },
                  ),
                  if (canMarkOutOfStock) ...[
                    const SizedBox(height: AppSpacing.xs),
                    CheckboxListTile(
                      key: const ValueKey('kitchen-reject-out-of-stock'),
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      value: _markOutOfStock,
                      onChanged: _submitting
                          ? null
                          : (value) => setState(
                              () => _markOutOfStock = value ?? false,
                            ),
                      title: Text(
                        l10n.kitchenRejectMarkOutOfStock,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                  if (widget.item.itemStatus == OrderItemStatus.cooking) ...[
                    const SizedBox(height: AppSpacing.sm),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: warning.background,
                        borderRadius: AppRadius.smAll,
                        border: Border.all(color: warning.border),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.warning_amber_rounded,
                              size: 18,
                              color: warning.foreground,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                l10n.kitchenRejectCookingWarning,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: warning.foreground,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (_error != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: danger.background,
                        borderRadius: AppRadius.smAll,
                        border: Border.all(color: danger.border),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        child: Text(
                          _error!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: danger.foreground,
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (!allowed && !_submitting) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      l10n.kitchenConfirmChangedNotice,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _submitting
                ? null
                : () => Navigator.of(context).pop(),
            child: Text(l10n.authDeletionBack),
          ),
          FilledButton(
            key: const ValueKey('kitchen-reject-submit'),
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.error,
              foregroundColor: theme.colorScheme.onError,
            ),
            onPressed: _submitting || !allowed ? null : _submit,
            child: Text(
              _submitting
                  ? l10n.kitchenSending
                  : l10n.kitchenRejectConfirmAction,
            ),
          ),
        ],
      ),
    );
  }
}
