import 'package:flutter/material.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/order_entities.dart';
import 'order_widgets.dart';

/// A single price adjustment row (discount, tax, service fee, voucher, tip...)
/// displayed inside [OrderPriceBreakdown].
class OrderPriceAdjustment {
  const OrderPriceAdjustment({
    required this.id,
    required this.label,
    required this.amountText,
    this.tone,
  });

  final String id;
  final String label;
  final String amountText;
  final AppTone? tone;
}

/// Receipt-style financial breakdown for an order.
///
/// Automatically hides zero-value lines (discount, tax, service charge, paid)
/// so plain bills stay uncluttered and do not duplicate the sticky total bar.
/// Future pricing features (vouchers, VAT, service fee editors) can append
/// rows via [extraAdjustments] or action buttons via [trailingActions].
class OrderPriceBreakdown extends StatelessWidget {
  const OrderPriceBreakdown({
    super.key,
    required this.order,
    this.extraAdjustments = const [],
    this.trailingActions = const [],
    this.showTotal = false,
    this.showPaymentSummary = true,
    this.embedded = false,
  });

  final OrderDetail order;

  /// Additional adjustment lines beyond the built-in discount / tax / service
  /// charge fields (e.g. voucher, delivery fee, tip).
  final List<OrderPriceAdjustment> extraAdjustments;

  /// Optional interactive triggers at the bottom of the breakdown (e.g.
  /// "+ Giảm giá", "+ Thuế / Phí") when discount/tax editing is enabled later.
  final List<Widget> trailingActions;

  /// Includes the grand total row inside the breakdown (useful in dialogs such
  /// as the provisional bill where there is no sticky bottom total bar).
  final bool showTotal;

  /// Includes paid & remaining rows when the order already has a payment.
  final bool showPaymentSummary;

  /// Renders without an outer Card border (for embedding inside dialogs).
  final bool embedded;

  static List<OrderPriceAdjustment> buildAdjustments(
    AppLocalizations l10n,
    OrderDetail order, {
    List<OrderPriceAdjustment> extra = const [],
  }) {
    final currency = order.summary.currencyCode;
    String fmt(int minorUnits) =>
        orderMoney(BigInt.from(minorUnits), currency: currency);
    return [
      if (order.discountAmount.minorUnits > 0)
        OrderPriceAdjustment(
          id: 'discount',
          label: order.appliedPromotion != null
              ? l10n.orderPromotionDiscountLabel(order.appliedPromotion!.code)
              : l10n.orderDiscountLabel,
          amountText: '-${fmt(order.discountAmount.minorUnits)}',
          tone: AppTone.success,
        ),
      if (order.taxAmount.minorUnits > 0)
        OrderPriceAdjustment(
          id: 'tax',
          label: l10n.orderTaxLabel,
          amountText: '+${fmt(order.taxAmount.minorUnits)}',
        ),
      if (order.serviceChargeAmount.minorUnits > 0)
        OrderPriceAdjustment(
          id: 'service-charge',
          label: l10n.orderServiceChargeLabel,
          amountText: '+${fmt(order.serviceChargeAmount.minorUnits)}',
        ),
      ...extra,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final s = order.summary;
    final currency = s.currencyCode;
    String fmt(int minorUnits) =>
        orderMoney(BigInt.from(minorUnits), currency: currency);

    final adjustments = buildAdjustments(
      l10n,
      order,
      extra: extraAdjustments,
    );
    final hasAdjustments =
        adjustments.isNotEmpty ||
        order.subtotalAmount.minorUnits != s.totalAmount.minorUnits;
    final paid = s.paidAmount.minorUnits;
    final remaining = s.totalAmount.minorUnits - paid;
    final hasPayment = showPaymentSummary && paid > 0;

    if (!hasAdjustments &&
        !hasPayment &&
        !showTotal &&
        trailingActions.isEmpty) {
      return const SizedBox.shrink();
    }

    final rows = <Widget>[
      if (hasAdjustments) ...[
        _BreakdownRow(
          rowKey: const ValueKey('order-price-subtotal'),
          label: l10n.orderSubtotalLabel,
          value: fmt(order.subtotalAmount.minorUnits),
        ),
        for (final item in adjustments)
          _BreakdownRow(
            rowKey: ValueKey('order-price-${item.id}'),
            label: item.label,
            value: item.amountText,
            valueColor: item.tone == null
                ? colors.onSurface
                : context.tone(item.tone!).foreground,
          ),
      ],
      if (showTotal) ...[
        if (hasAdjustments) const Divider(height: AppSpacing.lg),
        _BreakdownRow(
          rowKey: const ValueKey('order-price-total'),
          label: l10n.orderTotalPaymentLabel,
          value: fmt(s.totalAmount.minorUnits),
          emphasized: true,
          valueColor: colors.primary,
        ),
      ],
      if (hasPayment) ...[
        if (hasAdjustments || showTotal) const Divider(height: AppSpacing.lg),
        _BreakdownRow(
          rowKey: const ValueKey('order-price-paid'),
          label: l10n.orderPaidLabel,
          value: fmt(paid),
          valueColor: remaining <= 0
              ? context.tone(AppTone.success).foreground
              : colors.onSurface,
        ),
        if (remaining > 0)
          _BreakdownRow(
            rowKey: const ValueKey('order-price-remaining'),
            label: l10n.orderRemainingLabel,
            value: fmt(remaining),
            emphasized: true,
            valueColor: context.tone(AppTone.warning).foreground,
          ),
      ],
      if (trailingActions.isNotEmpty) ...[
        if (hasAdjustments || showTotal || hasPayment)
          const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: trailingActions,
        ),
      ],
    ];

    final content = Column(
      key: const ValueKey('order-price-breakdown'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: rows,
    );

    if (embedded) return content;

    return Card(
      color: colors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: content,
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({
    required this.rowKey,
    required this.label,
    required this.value,
    this.emphasized = false,
    this.valueColor,
  });

  final Key rowKey;
  final String label;
  final String value;
  final bool emphasized;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final labelStyle = emphasized
        ? theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)
        : theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant);
    final amountStyle = emphasized
        ? theme.textTheme.money.copyWith(
            fontWeight: FontWeight.w700,
            color: valueColor ?? colors.onSurface,
          )
        : theme.textTheme.money.copyWith(
            fontWeight: FontWeight.w500,
            color: valueColor ?? colors.onSurface,
          );
    return Padding(
      key: rowKey,
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: labelStyle,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: amountStyle,
            ),
          ),
        ],
      ),
    );
  }
}
