import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/payment_method_report_row.dart';
import '../../domain/entities/report_enums.dart';
import '../../../../app/theme/app_tokens.dart';

class PaymentMethodsCard extends StatelessWidget {
  final List<PaymentMethodReportRow> rows;
  final String currencyCode;

  const PaymentMethodsCard({
    super.key,
    required this.rows,
    required this.currencyCode,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    final cashRow = rows
        .where((r) => r.paymentMethod == ReportPaymentMethod.cash)
        .firstOrNull;
    final transferRow = rows
        .where((r) => r.paymentMethod == ReportPaymentMethod.transfer)
        .firstOrNull;

    final cashAmount = cashRow?.collectedAmount.toDouble() ?? 0.0;
    final transferAmount = transferRow?.collectedAmount.toDouble() ?? 0.0;
    final hasCollections = (cashAmount + transferAmount) > 0;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  Icons.pie_chart_outline,
                  size: 22,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.reportPaymentsTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (!hasCollections)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 36),
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.money_off_outlined,
                      size: 40,
                      color: theme.colorScheme.outline,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.reportPaymentsEmpty,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              )
            else ...[
              // Ratio Bar
              ClipRRect(
                borderRadius: AppRadius.smAll,
                child: SizedBox(
                  height: 16,
                  child: Row(
                    children: [
                      if (cashRow != null && cashRow.percentage > 0)
                        Flexible(
                          flex: (cashRow.percentage * 10).round().clamp(
                            1,
                            1000,
                          ),
                          child: Container(
                            color: AppColors.success, // Emerald Green
                          ),
                        ),
                      if (transferRow != null && transferRow.percentage > 0)
                        Flexible(
                          flex: (transferRow.percentage * 10).round().clamp(
                            1,
                            1000,
                          ),
                          child: Container(
                            color: AppColors.accentIndigo, // Indigo
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Breakdown items
              _buildMethodRow(
                context: context,
                color: AppColors.success,
                title: l10n.reportPaymentCash,
                row: cashRow,
              ),
              const Divider(height: 20),
              _buildMethodRow(
                context: context,
                color: AppColors.accentIndigo,
                title: l10n.reportPaymentTransfer,
                row: transferRow,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMethodRow({
    required BuildContext context,
    required Color color,
    required String title,
    required PaymentMethodReportRow? row,
  }) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final amountText = row?.collectedAmount.formatted ?? '0 $currencyCode';
    final count = row?.successfulPaymentCount ?? 0;
    final percentage = row?.percentage ?? 0.0;

    final labelContent = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.overviewSuccessfulPayments(count),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.outline,
                ),
              ),
            ],
          ),
        ),
      ],
    );
    final amountContent = Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          amountText,
          textAlign: TextAlign.end,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w700,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 2),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: AppRadius.xsAll,
          ),
          child: Text(
            // Vietnamese decimal comma: "97,5%".
            '${percentage.toStringAsFixed(1).replaceAll('.', ',')}%',
            style: theme.textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );

    // Amount and share on the right; with large text they drop under the
    // method and stay right-aligned.
    return OverflowBar(
      alignment: MainAxisAlignment.spaceBetween,
      overflowAlignment: OverflowBarAlignment.end,
      spacing: AppSpacing.md,
      overflowSpacing: AppSpacing.sm,
      children: [labelContent, amountContent],
    );
  }
}
