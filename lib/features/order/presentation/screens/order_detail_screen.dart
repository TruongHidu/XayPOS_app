import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/app_network_image.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/policies/order_access_policy.dart';
import '../../domain/policies/order_table_policy.dart';
import '../../../tables/domain/entities/table_entities.dart';
import '../../../tables/presentation/widgets/table_merge_dialog.dart';
import '../../../tables/presentation/widgets/table_transfer_dialog.dart';
import '../widgets/order_append_navigation.dart';
import '../widgets/order_labels.dart';
import '../widgets/order_line_actions.dart';
import '../widgets/order_ingredient_dialog.dart';
import '../widgets/order_mutation_forms.dart';
import '../widgets/order_payment_dialog.dart';
import '../widgets/order_price_breakdown.dart';
import '../widgets/order_promotion_dialog.dart';
import '../widgets/order_widgets.dart';
import '../widgets/payment_group_detail_dialog.dart';
import '../../../../app/theme/app_tokens.dart';

class OrderDetailScreen extends ConsumerWidget {
  const OrderDetailScreen({
    super.key,
    required this.id,
    this.initialOrder,
    this.tableName,
    this.isOrderCreateFlow = false,
    this.showBackButton = true,
  });

  final String id;
  final OrderDetail? initialOrder;
  final String? tableName;
  final bool isOrderCreateFlow;

  /// False when the surrounding app bar already provides the way back.
  final bool showBackButton;

  Future<void> _form(
    BuildContext context,
    WidgetRef ref,
    OrderDetail order,
    OrderFormAction action, {
    OrderLine? line,
  }) => showOrderDialog<void>(
    context,
    ref,
    permission: action == OrderFormAction.cancel
        ? 'ORDER_CANCEL'
        : action == OrderFormAction.cancelLine
        ? OrderAccessPolicy.lineCancelPermission(order)
        : 'ORDER_UPDATE',
    child: OrderMutationForm(order: order, action: action, line: line),
  );

  void _handleBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else if (isOrderCreateFlow) {
      context.go('/app/order-create');
    } else {
      context.go('/app/orders');
    }
  }

  void _openAppend(
    BuildContext context,
    WidgetRef ref,
    OrderDetail order,
    String? currentTableName,
  ) {
    // One full-screen "Gọi thêm món" everywhere; the inline composer result
    // of Gọi món keeps its bill route.
    final router = GoRouter.maybeOf(context);
    if (router != null && isOrderCreateFlow) {
      final param = currentTableName != null
          ? '?tableName=${Uri.encodeQueryComponent(currentTableName)}'
          : '';
      context.push('/app/order-create/bill/${order.id}/add-items$param');
    } else {
      openOrderAppend(context, order.id, tableName: currentTableName);
    }
  }

  Future<void> _applyPromotion(
    BuildContext context,
    WidgetRef ref,
    OrderDetail order,
  ) async {
    final updated = await showOrderPromotionDialog(context, ref, order);
    if (updated != null && context.mounted) {
      final code = updated.appliedPromotion?.code;
      if (code != null) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(context.l10n.orderPromotionApplySuccess(code))),
          );
      }
    }
  }

  Future<void> _removePromotion(
    BuildContext context,
    WidgetRef ref,
    OrderDetail order,
  ) async {
    final applied = order.appliedPromotion;
    if (applied == null) return;
    final l10n = context.l10n;
    final confirmed = await confirmOrderAction(
      context,
      ref,
      'ORDER_APPLY_PROMOTION',
      l10n.orderPromotionRemoveTitle,
      l10n.orderPromotionRemoveMessage(applied.name, applied.code),
    );
    if (!confirmed || !context.mounted) return;
    final result = await ref
        .read(orderDetailProvider(order.id))
        .removePromotion(order.version);
    if (!context.mounted) return;
    if (result case Success()) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(l10n.orderPromotionRemoveSuccess)),
        );
    }
  }

  void _showProvisionalBill(
    BuildContext context,
    OrderDetail order,
    String? currentTableName,
  ) {
    final l10n = context.l10n;
    final s = order.summary;
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.orderProvisionalBillTitle),
        content: SizedBox(
          width: 400,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentTableName ?? s.orderCode,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  l10n.orderCodeAndStatus(
                    s.orderCode,
                    orderStatusLabel(l10n, s.status),
                  ),
                ),
                Text(l10n.orderTimePrefix(formatLocalDate(s.createdAt))),
                const Divider(),
                for (final line in order.items)
                  if (line.status != OrderItemStatus.cancelled)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${line.itemName} x ${line.quantity}',
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            orderMoney(
                              BigInt.from(line.lineTotal.minorUnits),
                              currency: s.currencyCode,
                            ),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                const Divider(),
                OrderPriceBreakdown(
                  order: order,
                  showTotal: true,
                  showPaymentSummary: false,
                  embedded: true,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.orderProvisionalBillDisclaimer,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.grey500,
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.commonClose),
          ),
        ],
      ),
    );
  }

  Widget _lineThumbnail(String? itemId) {
    final cached = itemId != null ? getCachedCatalogImage(itemId) : null;
    return ClipRRect(
      borderRadius: AppRadius.smAll,
      child: Container(
        width: 48,
        height: 48,
        color: AppColors.grey100,
        child: AppNetworkImage(
          url: cached,
          placeholder: const Icon(
            Icons.restaurant,
            color: OrderPalette.primary,
            size: 24,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(orderDetailProvider(id));
    if (initialOrder != null) c.seed(initialOrder!);
    final order = c.order;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canOrders(session, 'ORDER_VIEW') &&
        initialOrder == null) {
      return Center(child: Text(l10n.orderNoViewPermission));
    }
    if (order == null) {
      return Column(
        children: [
          if (c.loading) const LinearProgressIndicator(),
          OrderFailurePanel(failure: c.failure, retry: c.load),
          if (!c.loading && c.failure == null) Text(l10n.orderNoData),
        ],
      );
    }
    final s = order.summary;
    final append = ref.watch(orderAppendProvider(id));
    final settlement = ref.watch(orderSettlementProvider(id));
    final tableSessionId = s.serviceType == ServiceType.dineIn
        ? s.tableSessionId
        : null;
    if (tableSessionId != null) {
      ref.watch(orderTableTransferProvider(tableSessionId));
    }
    final transfer = tableSessionId == null
        ? null
        : ref.watch(tableTransferControllerProvider(tableSessionId));
    final currentSession = transfer?.currentSession;
    final currentTableName = currentSession != null
        ? (currentSession.isMerged
              ? currentSession.effectiveTableLabel
              : currentSession.tableName)
        : tableName;
    final canViewTables = AccessPolicy.canTables(session, 'TABLE_VIEW');
    final canTransferTables = AccessPolicy.canTables(session, 'TABLE_TRANSFER');
    final canMergeTables = AccessPolicy.canMergeTables(session);
    final canShowMerge =
        tableSessionId != null &&
        canViewTables &&
        canMergeTables &&
        currentSession?.status == TableSessionStatus.open;
    final canShowTransfer =
        tableSessionId != null &&
        canViewTables &&
        canTransferTables &&
        (transfer?.uncertain == true ||
            currentSession?.status == TableSessionStatus.open);
    final transferBlocked =
        transfer?.busy == true || transfer?.uncertain == true;
    final paymentGroupId =
        s.paymentStatus == OrderPaymentStatus.paid &&
            AccessPolicy.canViewPaymentGroups(session)
        ? ref.watch(orderPaymentGroupIdProvider(order.id)).value
        : null;
    final canAppend =
        !c.loading &&
        !c.busy &&
        !append.busy &&
        !settlement.busy &&
        !settlement.ownsMutationBlock &&
        !transferBlocked &&
        !c.requiresVerification &&
        !append.uncertain &&
        OrderAccessPolicy.canAppend(
          order,
          AccessPolicy.canAppendOrder(
            session,
            takeaway: s.serviceType == ServiceType.takeaway,
          ),
        );

    final displayTitle =
        currentTableName ??
        (s.serviceType == ServiceType.takeaway
            ? l10n.orderLabelServiceTakeaway
            : s.orderCode);

    return PopScope(
      canPop:
          !append.busy &&
          !append.uncertain &&
          !transferBlocked &&
          !settlement.busy &&
          !settlement.uncertain &&
          !settlement.paymentRecordedAwaitingRefresh,
      child: Material(
        color: AppColors.grey50,
        child: LayoutBuilder(
          builder: (context, screenConstraints) => Column(
            children: [
              // ── In-page Header matching Photo 2 ─────────────────
              SafeArea(
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                  child: Row(
                    children: [
                      if (showBackButton) ...[
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          tooltip: l10n.commonBack,
                          onPressed: () => _handleBack(context),
                        ),
                        const SizedBox(width: 4),
                      ] else
                        const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              displayTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Wrap(
                              spacing: 8,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                if (displayTitle != s.orderCode)
                                  Text(
                                    s.orderCode,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.grey700,
                                    ),
                                  ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: const BoxDecoration(
                                    color: AppColors.infoSoft,
                                    borderRadius: AppRadius.xsAll,
                                  ),
                                  child: Text(
                                    orderStatusLabel(l10n, s.status),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.infoStrong,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        s.paymentStatus ==
                                            OrderPaymentStatus.paid
                                        ? AppColors.successTint
                                        : AppColors.warningSoft,
                                    borderRadius: AppRadius.xsAll,
                                  ),
                                  child: Text(
                                    orderPaymentStatusLabel(
                                      l10n,
                                      s.paymentStatus,
                                    ),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color:
                                          s.paymentStatus ==
                                              OrderPaymentStatus.paid
                                          ? AppColors.success
                                          : AppColors.warning,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Overflow menu for authorized actions
                      if (c.editable ||
                          c.confirmable ||
                          c.cancellable ||
                          canShowMerge ||
                          canShowTransfer)
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert),
                          tooltip: l10n.orderMoreActions,
                          onSelected: (val) async {
                            switch (val) {
                              case 'edit':
                                await _form(
                                  context,
                                  ref,
                                  order,
                                  OrderFormAction.metadata,
                                );
                              case 'confirm':
                                await _form(
                                  context,
                                  ref,
                                  order,
                                  OrderFormAction.confirm,
                                );
                              case 'cancel':
                                await _form(
                                  context,
                                  ref,
                                  order,
                                  OrderFormAction.cancel,
                                );
                              case 'merge':
                                if (tableSessionId != null) {
                                  await showTableMergeDialog(
                                    context,
                                    ref,
                                    sessionId: tableSessionId,
                                    tableId: currentSession?.tableId,
                                  );
                                  if (context.mounted) {
                                    await ref
                                        .read(
                                          tableTransferControllerProvider(
                                            tableSessionId,
                                          ),
                                        )
                                        .loadSession();
                                  }
                                }
                              case 'transfer':
                                if (tableSessionId != null) {
                                  await showTableTransferDialog(
                                    context,
                                    ref,
                                    sessionId: tableSessionId,
                                  );
                                }
                            }
                          },
                          itemBuilder: (ctx) => [
                            if (c.editable)
                              PopupMenuItem(
                                value: 'edit',
                                child: Text(l10n.orderEditInfo),
                              ),
                            if (c.confirmable)
                              PopupMenuItem(
                                value: 'confirm',
                                child: Text(l10n.orderFormConfirmTitle),
                              ),
                            if (c.cancellable)
                              PopupMenuItem(
                                value: 'cancel',
                                child: Text(l10n.orderFormCancelTitle),
                              ),
                            if (canShowMerge)
                              PopupMenuItem(
                                value: 'merge',
                                enabled:
                                    !c.busy &&
                                    !c.requiresVerification &&
                                    !append.busy &&
                                    !append.uncertain &&
                                    !settlement.ownsMutationBlock &&
                                    !settlement.busy &&
                                    transfer?.busy != true,
                                child: Text(l10n.tableMergeTitle),
                              ),
                            if (canShowTransfer)
                              PopupMenuItem(
                                value: 'transfer',
                                enabled:
                                    !c.busy &&
                                    !c.requiresVerification &&
                                    !append.busy &&
                                    !append.uncertain &&
                                    !settlement.ownsMutationBlock &&
                                    !settlement.busy &&
                                    transfer?.busy != true,
                                child: Text(
                                  transfer?.uncertain == true
                                      ? l10n.orderTransferPending
                                      : l10n.orderTransferTable,
                                ),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),

              if (c.loading || c.busy || settlement.busy)
                const LinearProgressIndicator(),

              Expanded(
                child: Stack(
                  children: [
                    ListView(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
                      children: [
                        OrderFailurePanel(
                          failure: c.failure,
                          retry: c.can('ORDER_VIEW') && !c.busy ? c.load : null,
                        ),
                        if (append.uncertain) ...[
                          Text(l10n.orderAppendUncertainBanner),
                          OrderFailurePanel(
                            failure: append.failure,
                            retry: append.canRetry ? append.retry : null,
                            label: l10n.orderRecheckAppend,
                          ),
                        ],
                        if (transfer?.uncertain == true) ...[
                          Text(l10n.orderTransferUncertainBanner),
                          OrderFailurePanel(
                            failure: transfer!.failure,
                            retry: () => showTableTransferDialog(
                              context,
                              ref,
                              sessionId: tableSessionId!,
                            ),
                            label: l10n.orderReopenTransfer,
                          ),
                        ],

                        // ── Order metadata card ───────────────────────────
                        Card(
                          color: Colors.white,
                          elevation: 0,
                          shape: const RoundedRectangleBorder(
                            borderRadius: AppRadius.mdAll,
                            side: BorderSide(color: AppColors.grey200),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.info_outline,
                                      size: 16,
                                      color: AppColors.grey700,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        l10n.orderFormMetadataTitle,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                          color: AppColors.grey800,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 12,
                                  runSpacing: 4,
                                  children: [
                                    Text(
                                      l10n.orderServiceTypePrefix(
                                        serviceTypeLabel(l10n, s.serviceType),
                                      ),
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    Text(
                                      l10n.orderGuestCountPrefix(s.guestCount),
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    Text(
                                      l10n.orderCreatedPrefix(
                                        formatLocalDate(s.createdAt),
                                      ),
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    if (s.customerName != null)
                                      Text(
                                        l10n.orderCustomerPrefix(
                                          s.customerName!,
                                        ),
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    if (order.customerPhone != null)
                                      Text(
                                        l10n.orderPhonePrefix(
                                          order.customerPhone!,
                                        ),
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    if (s.tableSessionId != null)
                                      Text(
                                        l10n.orderSessionPrefix(
                                          s.tableSessionId!,
                                        ),
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                  ],
                                ),
                                if (order.note != null &&
                                    order.note!.isNotEmpty) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    l10n.orderNotePrefix(order.note!),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.warning,
                                    ),
                                  ),
                                ],
                                if (order.cancelReason != null) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    l10n.orderCancelReasonPrefix(
                                      order.cancelReason!,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.danger,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // ── Section Title: Saved Order Lines ─────────────
                        Padding(
                          padding: const EdgeInsets.only(left: 4, bottom: 8),
                          child: Text(
                            l10n.orderItemsListTitle(order.items.length),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),

                        // ── Saved lines cards ────────────────────────────
                        for (final line in order.items)
                          _SavedOrderLineCard(
                            order: order,
                            line: line,
                            thumbnail: _lineThumbnail(line.itemId),
                            editable:
                                c.editable &&
                                line.status == OrderItemStatus.pending,
                            cancellable: c.lineCancellable(line),
                            busy: c.busy,
                            onEdit: () => _form(
                              context,
                              ref,
                              order,
                              OrderFormAction.line,
                              line: line,
                            ),
                            onCancel: () => _form(
                              context,
                              ref,
                              order,
                              OrderFormAction.cancelLine,
                              line: line,
                            ),
                          ),

                        const SizedBox(height: AppSpacing.sm),

                        // ── Financial breakdown (hidden when plain bill) ─
                        OrderPriceBreakdown(
                          order: order,
                          trailingActions: [
                            if (c.canApplyPromotion &&
                                !c.loading &&
                                !c.busy &&
                                !append.busy &&
                                !append.uncertain &&
                                !settlement.busy &&
                                !settlement.ownsMutationBlock &&
                                !transferBlocked)
                              OutlinedButton.icon(
                                key: const ValueKey('order-apply-promotion-btn'),
                                onPressed: () =>
                                    _applyPromotion(context, ref, order),
                                icon: const Icon(
                                  Icons.local_offer_outlined,
                                  size: 18,
                                ),
                                label: Text(l10n.orderPromotionApplyBtn),
                              ),
                            if (c.canRemovePromotion &&
                                !c.loading &&
                                !c.busy &&
                                !append.busy &&
                                !append.uncertain &&
                                !settlement.busy &&
                                !settlement.ownsMutationBlock &&
                                !transferBlocked)
                              TextButton.icon(
                                key: const ValueKey(
                                  'order-remove-promotion-btn',
                                ),
                                style: TextButton.styleFrom(
                                  foregroundColor: context
                                      .tone(AppTone.danger)
                                      .foreground,
                                ),
                                onPressed: () =>
                                    _removePromotion(context, ref, order),
                                icon: const Icon(Icons.close, size: 18),
                                label: Text(l10n.orderPromotionRemoveBtn),
                              ),
                          ],
                        ),

                        const SizedBox(height: AppSpacing.md),

                        // ── Actions row (preserved for regression compatibility) ──
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (paymentGroupId != null)
                              OutlinedButton.icon(
                                key: const ValueKey(
                                  'order-detail-payment-group-link',
                                ),
                                onPressed: () => showPaymentGroupDetailDialog(
                                  context,
                                  ref,
                                  groupId: paymentGroupId,
                                ),
                                icon: const Icon(Icons.receipt_long, size: 18),
                                label: Text(l10n.paymentGroupViewGroupBill),
                              ),
                            if (c.editable)
                              OutlinedButton(
                                onPressed: c.busy
                                    ? null
                                    : () => _form(
                                        context,
                                        ref,
                                        order,
                                        OrderFormAction.metadata,
                                      ),
                                child: Text(l10n.orderEditInfo),
                              ),
                            if (append.uncertain)
                              OutlinedButton(
                                onPressed: c.busy
                                    ? null
                                    : () => openOrderAppend(
                                        context,
                                        order.id,
                                        tableName: tableName,
                                      ),
                                child: Text(l10n.orderOpenAppendCart),
                              ),
                            if (c.confirmable)
                              FilledButton(
                                onPressed: c.busy
                                    ? null
                                    : () => _form(
                                        context,
                                        ref,
                                        order,
                                        OrderFormAction.confirm,
                                      ),
                                child: Text(l10n.orderFormConfirmTitle),
                              ),
                            if (c.cancellable)
                              OutlinedButton(
                                onPressed: c.busy
                                    ? null
                                    : () => _form(
                                        context,
                                        ref,
                                        order,
                                        OrderFormAction.cancel,
                                      ),
                                child: Text(l10n.orderFormCancelTitle),
                              ),
                            if (!append.uncertain &&
                                AccessPolicy.canCreateOrder(
                                  session,
                                  takeaway:
                                      s.serviceType == ServiceType.takeaway,
                                ) &&
                                AccessPolicy.canMenu(session, 'MENU_VIEW') &&
                                (s.serviceType == ServiceType.takeaway ||
                                    !OrderTablePolicy.servingStatuses.contains(
                                          s.status,
                                        ) &&
                                        AccessPolicy.canTables(
                                          session,
                                          'TABLE_VIEW',
                                        )))
                              TextButton(
                                onPressed: () => context.push(
                                  s.serviceType == ServiceType.takeaway
                                      ? '/app/order-create?serviceType=TAKEAWAY'
                                      : '/app/order-create?tableSessionId=${Uri.encodeQueryComponent(s.tableSessionId!)}',
                                ),
                                child: Text(l10n.orderCreateNewOrder),
                              ),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                    if (canAppend && AccessPolicy.canMenu(session, 'MENU_VIEW'))
                      Positioned(
                        right: 16,
                        bottom: 16,
                        child: FloatingActionButton(
                          heroTag: 'order-append-$id',
                          tooltip: l10n.orderAppendTitle,
                          backgroundColor: OrderPalette.primary,
                          foregroundColor: Colors.white,
                          onPressed: () => _openAppend(
                            context,
                            ref,
                            order,
                            currentTableName,
                          ),
                          child: const Icon(Icons.add),
                        ),
                      ),
                  ],
                ),
              ),

              // ── Sticky bottom bar matching Photo 2 ───────────────
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: screenConstraints.maxHeight * .45,
                ),
                child: SingleChildScrollView(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 8,
                          offset: const Offset(0, -2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                    child: SafeArea(
                      top: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.xs,
                            children: [
                              Text(
                                l10n.orderTotalPrefix(
                                  orderMoney(
                                    BigInt.from(s.totalAmount.minorUnits),
                                    currency: s.currencyCode,
                                  ),
                                ),
                                style: Theme.of(context).textTheme.moneyLarge
                                    .copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                              ),
                              if (s.paidAmount.minorUnits > 0 &&
                                  s.paidAmount.minorUnits <
                                      s.totalAmount.minorUnits)
                                Text(
                                  l10n.orderRemainingLine(
                                    orderMoney(
                                      BigInt.from(
                                        s.totalAmount.minorUnits -
                                            s.paidAmount.minorUnits,
                                      ),
                                      currency: s.currencyCode,
                                    ),
                                  ),
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: context
                                            .tone(AppTone.warning)
                                            .foreground,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Wrap(
                            spacing: 12,
                            runSpacing: 8,
                            alignment: WrapAlignment.end,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              OutlinedButton(
                                onPressed: () => _showProvisionalBill(
                                  context,
                                  order,
                                  currentTableName,
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: OrderPalette.primary,
                                  side: const BorderSide(
                                    color: OrderPalette.primary,
                                  ),
                                ),
                                child: Text(l10n.orderProvisionalBillBtn),
                              ),
                              OrderSettlementActions(
                                order: order,
                                blocked:
                                    c.loading ||
                                    append.busy ||
                                    append.uncertain ||
                                    transferBlocked ||
                                    c.requiresVerification,
                              ),
                            ],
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
      ),
    );
  }
}

class _SavedOrderLineCard extends StatelessWidget {
  const _SavedOrderLineCard({
    required this.order,
    required this.line,
    required this.thumbnail,
    required this.editable,
    required this.cancellable,
    required this.busy,
    required this.onEdit,
    required this.onCancel,
  });

  final OrderDetail order;
  final OrderLine line;
  final Widget thumbnail;
  final bool editable;
  final bool cancellable;
  final bool busy;
  final VoidCallback onEdit;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final currency = order.summary.currencyCode;
    final cancelled = line.status == OrderItemStatus.cancelled;
    final lineTotal = orderMoney(
      BigInt.from(line.lineTotal.minorUnits),
      currency: currency,
    );
    final unitPrice = orderMoney(
      BigInt.from(line.unitPrice.minorUnits),
      currency: currency,
    );
    final nameText = Text(
      line.itemName,
      style: theme.textTheme.titleSmall?.copyWith(
        decoration: cancelled ? TextDecoration.lineThrough : null,
        color: cancelled ? colors.onSurfaceVariant : colors.onSurface,
      ),
    );
    final totalText = Text(
      lineTotal,
      style: theme.textTheme.money.copyWith(
        fontWeight: FontWeight.w700,
        decoration: cancelled ? TextDecoration.lineThrough : null,
        color: cancelled ? colors.onSurfaceVariant : colors.primary,
      ),
    );
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 20;
    return Card(
      color: colors.surface,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: OrderLineActions(
        order: order,
        line: line,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  thumbnail,
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (largeText) ...[
                          nameText,
                          const SizedBox(height: 2),
                          totalText,
                        ] else
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: nameText),
                              const SizedBox(width: AppSpacing.sm),
                              Flexible(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerRight,
                                  child: totalText,
                                ),
                              ),
                            ],
                          ),
                        const SizedBox(height: 2),
                        Text(
                          '${line.quantity} ${line.unit} × $unitPrice',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        if (line.discountAmount.minorUnits > 0) ...[
                          const SizedBox(height: 2),
                          Text(
                            l10n.orderLineDiscountNote(
                              orderMoney(
                                BigInt.from(line.discountAmount.minorUnits),
                                currency: currency,
                              ),
                            ),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: context.tone(AppTone.success).foreground,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        if (line.note != null && line.note!.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(
                            l10n.orderNotePrefix(line.note!),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: context.tone(AppTone.warning).foreground,
                            ),
                          ),
                        ],
                        if (line.cancelReason != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            l10n.orderCancelReasonPrefix(line.cancelReason!),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: context.tone(AppTone.danger).foreground,
                            ),
                          ),
                        ],
                        const SizedBox(height: AppSpacing.xs),
                        StatusBadge(
                          label: orderItemStatusLabel(l10n, line.status),
                          tone: cancelled ? AppTone.danger : AppTone.neutral,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                alignment: WrapAlignment.end,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  OrderIngredientsButton(order: order, line: line),
                  if (editable)
                    TextButton(
                      onPressed: busy ? null : onEdit,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                        ),
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(l10n.commonEdit),
                    ),
                  if (cancellable)
                    TextButton(
                      onPressed: busy ? null : onCancel,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                        ),
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        foregroundColor: context.tone(AppTone.danger).foreground,
                      ),
                      child: Text(l10n.orderCancelItem),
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
