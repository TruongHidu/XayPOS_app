import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/policies/order_access_policy.dart';
import 'order_labels.dart';
import 'order_payment_dialog.dart';
import 'order_widgets.dart';

/// Shown right after a takeaway order is sent: the counter usually takes
/// payment next, or starts the next customer's order.
class TakeawaySubmittedView extends ConsumerWidget {
  const TakeawaySubmittedView({
    super.key,
    required this.order,
    this.onCreateAnother,
  });
  final OrderDetail order;
  final VoidCallback? onCreateAnother;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    // Seeded with the created order, so this only re-reads after a change
    // such as recording the payment.
    final c = ref.watch(orderDetailProvider(order.id));
    c.seed(order);
    final live = c.order ?? order;
    final s = live.summary;
    final session = ref.watch(currentSessionProvider);
    final router = GoRouter.maybeOf(context);
    final draft = s.status == OrderStatus.open;
    final done = s.status == OrderStatus.completed;
    final canPay = OrderAccessPolicy.canPay(
      live,
      AccessPolicy.canRecordOrderPayment(session),
    );
    final canFinish = OrderAccessPolicy.canServeAndComplete(
      live,
      AccessPolicy.canCompleteOrder(session, takeaway: true),
    );
    final toBoard = AccessPolicy.canTakeawayOrders(session);
    void openDetail() =>
        router?.push('/app/takeaway/${Uri.encodeComponent(live.id)}');
    final name = s.customerName?.trim();
    final paid = s.paymentStatus == OrderPaymentStatus.paid;

    return Material(
      color: AppColors.grey50,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
              child: Row(
                children: [
                  IconButton(
                    tooltip: l10n.commonBack,
                    icon: const Icon(Icons.chevron_left),
                    onPressed: router == null
                        ? null
                        : () => router.go(
                            toBoard ? '/app/takeaway' : '/app/order-create',
                          ),
                  ),
                  Expanded(
                    child: Text(
                      l10n.orderLabelServiceTakeaway,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.grey900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Icon(
                          draft
                              ? Icons.edit_note
                              : done
                              ? Icons.task_alt
                              : Icons.check_circle,
                          size: 56,
                          color: draft ? AppColors.warning : AppColors.success,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          draft
                              ? l10n.orderTakeawayDraftCreated
                              : done
                              ? l10n.orderTakeawayOrderCompleted
                              : l10n.orderTakeawaySentToKitchen,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s.orderCode,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (name != null && name.isNotEmpty)
                          Text(
                            l10n.orderCustomerPrefix(name),
                            textAlign: TextAlign.center,
                          ),
                        const SizedBox(height: 8),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Chip(label: Text(orderStatusLabel(l10n, s.status))),
                            Chip(
                              label: Text(
                                orderPaymentStatusLabel(l10n, s.paymentStatus),
                              ),
                              backgroundColor: paid
                                  ? AppColors.successSoft
                                  : AppColors.warningSoft,
                            ),
                            Text(
                              orderMoney(
                                BigInt.from(s.totalAmount.minorUnits),
                                currency: s.currencyCode,
                              ),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: OrderPalette.primary,
                              ),
                            ),
                          ],
                        ),
                        if (draft)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              l10n.orderTakeawayDraftNotice,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        const SizedBox(height: 20),
                        if (canPay)
                          _Action(
                            primary: true,
                            icon: Icons.payments_outlined,
                            label: l10n.orderTakeawayPayNow,
                            onPressed: () =>
                                showOrderPaymentDialog(context, ref, live),
                          ),
                        if (canFinish)
                          _Action(
                            primary: true,
                            icon: Icons.task_alt,
                            label: l10n.orderTakeawayActionComplete,
                            onPressed: () =>
                                showOrderCompletionDialog(context, ref, live),
                          ),
                        if (draft && router != null)
                          _Action(
                            primary: true,
                            icon: Icons.open_in_new,
                            label: l10n.orderTakeawayOpenToConfirm,
                            onPressed: openDetail,
                          ),
                        if (onCreateAnother != null)
                          _Action(
                            icon: Icons.add,
                            label: l10n.orderTakeawayCreateAnother,
                            onPressed: onCreateAnother!,
                          ),
                        if (toBoard && router != null)
                          _Action(
                            icon: Icons.shopping_bag_outlined,
                            label: l10n.orderTakeawayBackToBoard,
                            onPressed: () => router.go('/app/takeaway'),
                          ),
                        if (router != null && !draft)
                          TextButton(
                            onPressed: openDetail,
                            child: Text(l10n.orderViewDetail),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.primary = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    const style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size.fromHeight(48)),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: primary
          ? FilledButton.icon(
              style: style,
              onPressed: onPressed,
              icon: Icon(icon),
              label: Text(label),
            )
          : OutlinedButton.icon(
              style: style,
              onPressed: onPressed,
              icon: Icon(icon),
              label: Text(label),
            ),
    );
  }
}
