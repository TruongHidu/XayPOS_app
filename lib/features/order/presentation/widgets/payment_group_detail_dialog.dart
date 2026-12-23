import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../tables/presentation/controllers/table_events.dart';
import '../../domain/entities/payment_group.dart';
import '../../domain/use_cases/payment_group_use_cases.dart';
import 'payment_group_receipt_body.dart';

Future<void> showPaymentGroupDetailDialog(
  BuildContext context,
  WidgetRef ref, {
  required String groupId,
}) {
  final session = ref.read(authControllerProvider).state.session;
  if (!AccessPolicy.canViewPaymentGroups(session)) return Future.value();
  return showDialog<void>(
    context: context,
    builder: (_) => PaymentGroupDetailDialog(groupId: groupId),
  );
}

class PaymentGroupDetailDialog extends ConsumerStatefulWidget {
  const PaymentGroupDetailDialog({super.key, required this.groupId});

  final String groupId;

  @override
  ConsumerState<PaymentGroupDetailDialog> createState() =>
      _PaymentGroupDetailDialogState();
}

class _PaymentGroupDetailDialogState
    extends ConsumerState<PaymentGroupDetailDialog> {
  bool _completing = false;
  Failure? _completeFailure;
  CompletePaymentGroupResult? _completed;

  Future<void> _completeAll(PaymentGroupDetail detail) async {
    setState(() {
      _completing = true;
      _completeFailure = null;
    });
    final res = await CompletePaymentGroupOrders(
      ref.read(paymentGroupRepositoryProvider),
    )(detail.id);
    if (!mounted) return;
    switch (res) {
      case Success(value: final value):
        final sessions = <String>{
          for (final o in value.orders)
            if (o.tableSessionId != null) o.tableSessionId!,
        };
        final orderEvents = ref.read(orderEventsProvider);
        for (final o in value.orders) {
          orderEvents.emit(o.orderId, o.tableSessionId);
        }
        ref
            .read(tableEventsProvider)
            .emit(
              TableChange(
                TableChangeKind.refresh,
                '',
                relatedTableIds: sessions,
              ),
            );
        ref.invalidate(paymentGroupDetailProvider(widget.groupId));
        setState(() {
          _completing = false;
          _completed = value;
        });
      case Error(failure: final f):
        setState(() {
          _completing = false;
          _completeFailure = f;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final session = ref.watch(currentSessionProvider);
    final canComplete = AccessPolicy.canCompletePaymentGroupOrders(session);
    final async = ref.watch(paymentGroupDetailProvider(widget.groupId));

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
                    l10n.paymentGroupDetailTitle,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: l10n.commonClose,
                  onPressed: _completing
                      ? null
                      : () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (_completing) const LinearProgressIndicator(),
            switch (async) {
              AsyncValue(hasValue: true, value: final PaymentGroupDetail detail) =>
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_completed != null) ...[
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: context.tone(AppTone.success).background,
                          borderRadius: AppRadius.mdAll,
                          border: Border.all(
                            color: context.tone(AppTone.success).border,
                          ),
                        ),
                        child: Text(
                          l10n.paymentGroupCompletedBanner(
                            _completed!.completedOrderCount,
                          ),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: context.tone(AppTone.success).foreground,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    if (_completeFailure != null) ...[
                      ErrorBanner(message: _completeFailure!.message),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                    PaymentGroupReceiptBody(detail: detail),
                    if (canComplete &&
                        _completed == null &&
                        detail.hasUncompletedOrders) ...[
                      const SizedBox(height: AppSpacing.sm),
                      FilledButton.icon(
                        key: const ValueKey('pg-detail-complete-btn'),
                        onPressed: _completing
                            ? null
                            : () => _completeAll(detail),
                        icon: const Icon(Icons.task_alt),
                        label: Text(l10n.paymentGroupCompleteOrdersButton),
                      ),
                    ],
                  ],
                ),
              AsyncValue(:final error?, hasValue: false) => ErrorBanner(
                message: error is Failure
                    ? error.message
                    : l10n.errGeneric,
                actions: [
                  TextButton(
                    onPressed: () => ref.invalidate(
                      paymentGroupDetailProvider(widget.groupId),
                    ),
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
                onPressed: _completing
                    ? null
                    : () => Navigator.of(context).pop(),
                child: Text(l10n.commonClose),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
