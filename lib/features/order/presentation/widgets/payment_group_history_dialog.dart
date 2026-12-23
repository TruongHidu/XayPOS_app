import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/payment_group.dart';
import 'order_labels.dart';
import 'order_widgets.dart';
import 'payment_group_detail_dialog.dart';

Future<void> showPaymentGroupHistoryDialog(
  BuildContext context,
  WidgetRef ref,
) {
  final session = ref.read(authControllerProvider).state.session;
  if (!AccessPolicy.canViewPaymentGroups(session)) return Future.value();
  return showDialog<void>(
    context: context,
    builder: (_) => const PaymentGroupHistoryDialog(),
  );
}

class PaymentGroupHistoryDialog extends ConsumerStatefulWidget {
  const PaymentGroupHistoryDialog({super.key});

  @override
  ConsumerState<PaymentGroupHistoryDialog> createState() =>
      _PaymentGroupHistoryDialogState();
}

class _PaymentGroupHistoryDialogState
    extends ConsumerState<PaymentGroupHistoryDialog> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final async = ref.watch(paymentGroupListProvider(_page));

    return ResponsiveDialog(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.paymentGroupHistoryTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: l10n.commonRefresh,
                  onPressed: () =>
                      ref.invalidate(paymentGroupListProvider(_page)),
                  icon: const Icon(Icons.refresh),
                ),
                IconButton(
                  tooltip: l10n.commonClose,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            switch (async) {
              AsyncValue(hasValue: true, value: final PaymentGroupPage page) =>
                page.content.isEmpty
                    ? EmptyState(
                        icon: Icons.receipt_long_outlined,
                        message: l10n.paymentGroupHistoryEmpty,
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final item in page.content)
                            Card(
                              key: ValueKey('pg-history-row-${item.id}'),
                              elevation: 0,
                              margin: const EdgeInsets.only(
                                bottom: AppSpacing.sm,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: AppRadius.mdAll,
                                side: BorderSide(color: colors.outlineVariant),
                              ),
                              child: InkWell(
                                borderRadius: AppRadius.mdAll,
                                onTap: () => showPaymentGroupDetailDialog(
                                  context,
                                  ref,
                                  groupId: item.id,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Wrap(
                                        spacing: AppSpacing.sm,
                                        runSpacing: AppSpacing.xs,
                                        alignment:
                                            WrapAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Text(
                                            item.groupCode,
                                            style: theme.textTheme.titleSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w700,
                                                ),
                                          ),
                                          Text(
                                            orderMoney(
                                              BigInt.from(
                                                item.totalAmount.minorUnits,
                                              ),
                                              currency: item.currencyCode,
                                            ),
                                            style: theme.textTheme.titleSmall
                                                ?.copyWith(
                                                  color: colors.primary,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Wrap(
                                        spacing: AppSpacing.sm,
                                        runSpacing: AppSpacing.xs,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          StatusBadge(
                                            label: l10n.paymentGroupOrdersCount(
                                              item.orderCount,
                                            ),
                                            tone: AppTone.info,
                                          ),
                                          Text(
                                            '${orderPaymentMethodLabel(l10n, item.paymentMethod)}'
                                            ' · ${formatLocalDate(item.paidAt)}',
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                                  color:
                                                      colors.onSurfaceVariant,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          if (page.totalPages > 1)
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: AppSpacing.sm,
                              children: [
                                Text(
                                  '${page.page + 1} / ${page.totalPages}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: _page > 0
                                          ? () => setState(() => _page--)
                                          : null,
                                      icon: const Icon(Icons.chevron_left),
                                    ),
                                    IconButton(
                                      onPressed: _page + 1 < page.totalPages
                                          ? () => setState(() => _page++)
                                          : null,
                                      icon: const Icon(Icons.chevron_right),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                        ],
                      ),
              AsyncValue(:final error?, hasValue: false) => ErrorBanner(
                message: error is Failure
                    ? error.message
                    : l10n.errGeneric,
                actions: [
                  TextButton(
                    onPressed: () =>
                        ref.invalidate(paymentGroupListProvider(_page)),
                    child: Text(l10n.commonRetry),
                  ),
                ],
              ),
              _ => const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                child: Center(child: CircularProgressIndicator()),
              ),
            },
            const SizedBox(height: AppSpacing.md),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.commonClose),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
