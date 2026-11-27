import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../domain/entities/report_money.dart';
import '../../domain/entities/report_overview.dart';

/// How completed sales add up, read like a bill: label left, amount right,
/// the total under a rule.
class CompletedOrdersBreakdownCard extends StatelessWidget {
  final ReportOrdersSummary ordersSummary;

  const CompletedOrdersBreakdownCard({super.key, required this.ordersSummary});

  /// "-12.000" for a discount, "+5.000" for a charge; a zero carries no sign.
  static String _signed(ReportMoney money, String sign) =>
      money.minorUnits == BigInt.zero
      ? money.formatted
      : '$sign${money.formatted}';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final discount = ordersSummary.completedDiscountAmount;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.receipt_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Cấu thành doanh số đơn hoàn tất',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            _row(
              context,
              'Tiền hàng',
              ordersSummary.completedSubtotalAmount.formatted,
            ),
            _row(
              context,
              'Giảm giá',
              _signed(discount, '-'),
              valueColor: discount.minorUnits == BigInt.zero
                  ? null
                  : context.tone(AppTone.danger).foreground,
            ),
            _row(
              context,
              'Thuế',
              _signed(ordersSummary.completedTaxAmount, '+'),
            ),
            _row(
              context,
              'Phí dịch vụ',
              _signed(ordersSummary.completedServiceChargeAmount, '+'),
            ),
            const Divider(height: AppSpacing.xl, thickness: 1.5),
            _row(
              context,
              'Doanh số đơn hoàn tất',
              ordersSummary.completedOrderSalesAmount.formatted,
              isBold: true,
            ),
            const SizedBox(height: AppSpacing.sm),
            _row(
              context,
              'Giá trị trung bình / đơn hoàn tất',
              ordersSummary.averageCompletedOrderValue.formatted,
              subtitle:
                  '= Doanh số đơn hoàn tất ÷ ${ordersSummary.completedOrderCount} đơn',
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(
    BuildContext context,
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
    String? subtitle,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final labelContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            color: isBold ? colors.onSurface : colors.onSurfaceVariant,
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
      ],
    );
    final valueContent = Text(
      value,
      textAlign: TextAlign.end,
      style: (isBold ? theme.textTheme.titleMedium : theme.textTheme.bodyMedium)
          ?.copyWith(
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
            color: valueColor ?? colors.onSurface,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
    );
    // Side by side; with large text the amount drops under its label and
    // stays on the right.
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: OverflowBar(
        alignment: MainAxisAlignment.spaceBetween,
        overflowAlignment: OverflowBarAlignment.end,
        spacing: AppSpacing.lg,
        children: [labelContent, valueContent],
      ),
    );
  }
}
