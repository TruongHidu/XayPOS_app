import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/app_section_card.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../order/presentation/widgets/order_widgets.dart';
import '../../domain/entities/qr_approval_selection.dart';
import '../../domain/entities/qr_request.dart';
import 'qr_request_format.dart';

/// One list of the requested dishes where staff tick what the restaurant
/// takes. A dish left out asks for a reason the guest will read; a dish no
/// longer for sale is left out and locked.
class QrLineSelectionCard extends StatefulWidget {
  const QrLineSelectionCard({
    super.key,
    required this.review,
    required this.selection,
    required this.enabled,
    required this.onAccepted,
    required this.onReason,
    required this.onAcceptAll,
  });

  final QrRequestReview review;
  final QrApprovalSelection selection;

  /// False while sending or when the request cannot be approved.
  final bool enabled;
  final void Function(String requestItemId, bool accepted) onAccepted;
  final void Function(String requestItemId, String reason) onReason;
  final VoidCallback onAcceptAll;

  @override
  State<QrLineSelectionCard> createState() => _QrLineSelectionCardState();
}

class _QrLineSelectionCardState extends State<QrLineSelectionCard> {
  final _reasons = <String, TextEditingController>{};

  TextEditingController _reason(String id) => _reasons.putIfAbsent(
    id,
    () => TextEditingController(text: widget.selection.choiceOf(id).reason),
  );

  @override
  void dispose() {
    for (final controller in _reasons.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _setReason(String id, String text) {
    final controller = _reason(id);
    controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    widget.onReason(id, text);
  }

  String _money(int minor) =>
      orderMoney(BigInt.from(minor), currency: widget.review.quote!.currency);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selection = widget.selection;
    final review = widget.review;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final excluded = selection.totalCount - selection.acceptedCount;
    return AppSectionCard(
      title: l10n.qrSelectItemsTitle(
        selection.acceptedCount,
        selection.totalCount,
      ),
      icon: Icons.checklist,
      compact: true,
      padding: const EdgeInsets.all(AppSpacing.md),
      margin: const EdgeInsets.all(AppSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.qrSelectItemsHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (selection.leavesOutAvailable && widget.enabled)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: widget.onAcceptAll,
                icon: const Icon(Icons.done_all),
                label: Text(l10n.qrAcceptAllAvailable),
              ),
            ),
          const SizedBox(height: AppSpacing.xs),
          for (final line in selection.lines) ...[
            _LineRow(
              line: line,
              submitted: review.submitted(line.requestItemId),
              accepted: selection.isAccepted(line.requestItemId),
              enabled: widget.enabled,
              money: _money,
              onChanged: (value) =>
                  widget.onAccepted(line.requestItemId, value),
            ),
            if (!selection.isAccepted(line.requestItemId))
              _ReasonField(
                name: line.name,
                controller: _reason(line.requestItemId),
                error: selection.reasonError(line.requestItemId),
                enabled: widget.enabled,
                onChanged: (text) => widget.onReason(line.requestItemId, text),
                onSuggestion: (text) => _setReason(line.requestItemId, text),
              ),
            const Divider(height: AppSpacing.lg),
          ],
          _Total(
            label: l10n.qrAcceptedSubtotal,
            value: _money(selection.acceptedMinorUnits),
            strong: true,
          ),
          const SizedBox(height: AppSpacing.xs),
          _Total(
            label: l10n.qrGuestSubmittedPrice,
            value: orderMoney(
              BigInt.from(review.request.estimatedAmount.minorUnits),
              currency: review.request.currency,
            ),
          ),
          if (excluded > 0) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: colors.tertiary),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    l10n.qrExcludedSummary(excluded),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _LineRow extends StatelessWidget {
  const _LineRow({
    required this.line,
    required this.submitted,
    required this.accepted,
    required this.enabled,
    required this.money,
    required this.onChanged,
  });

  final QrQuoteLine line;
  final QrRequestLine? submitted;
  final bool accepted, enabled;
  final String Function(int minor) money;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final priceChanged =
        line.available &&
        submitted != null &&
        submitted!.unitPrice != line.unitPrice;
    final details = <Widget>[
      if (line.available)
        Text.rich(
          TextSpan(
            children: [
              if (priceChanged) ...[
                TextSpan(
                  text: money(submitted!.unitPrice.minorUnits),
                  style: const TextStyle(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const TextSpan(text: ' → '),
              ],
              TextSpan(
                text:
                    '${money(line.unitPrice!.minorUnits)} × ${line.quantity} = ${money(line.total!.minorUnits)}',
                style: priceChanged
                    ? TextStyle(
                        color: colors.error,
                        fontWeight: FontWeight.w600,
                      )
                    : null,
              ),
            ],
          ),
          style: muted,
        )
      else
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          child: Align(
            alignment: Alignment.centerLeft,
            child: StatusBadge(
              label: qrUnavailableLocalizedLabel(l10n, line.unavailableReason),
              tone: AppTone.danger,
              icon: Icons.remove_shopping_cart_outlined,
            ),
          ),
        ),
      if (line.note?.isNotEmpty == true)
        Text(l10n.orderNotePrefix(line.note!), style: muted),
    ];
    final title = '${line.quantity} × ${line.name} (${line.unit})';
    return CheckboxListTile(
      value: accepted,
      // Locked: a dish no longer for sale cannot be taken.
      onChanged: enabled && line.available
          ? (value) => onChanged(value ?? false)
          : null,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      dense: false,
      title: Semantics(
        label: accepted ? l10n.qrAcceptDish : l10n.qrRejectDish,
        child: Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            decoration: accepted ? null : TextDecoration.lineThrough,
          ),
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: details,
      ),
    );
  }
}

class _ReasonField extends StatelessWidget {
  const _ReasonField({
    required this.name,
    required this.controller,
    required this.error,
    required this.enabled,
    required this.onChanged,
    required this.onSuggestion,
  });

  final String name;
  final TextEditingController controller;
  final String? error;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSuggestion;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: controller,
            enabled: enabled,
            onChanged: onChanged,
            maxLength: QrApprovalSelection.maxReasonLength,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: l10n.qrRejectDishReasonLabel(name),
              helperText: l10n.qrGuestWillSeeReason,
              errorText: error,
              border: const OutlineInputBorder(),
            ),
          ),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              for (final text in QrApprovalSelection.suggestedReasons)
                ActionChip(
                  label: Text(text),
                  onPressed: enabled ? () => onSuggestion(text) : null,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({required this.label, required this.value, this.strong = false});
  final String label, value;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = strong
        ? theme.textTheme.titleSmall
        : theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          );
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: AppSpacing.md,
        children: [
          Text(label, style: style),
          Text(
            value,
            style: strong
                ? style?.copyWith(fontWeight: FontWeight.w700)
                : style,
          ),
        ],
      ),
    );
  }
}
