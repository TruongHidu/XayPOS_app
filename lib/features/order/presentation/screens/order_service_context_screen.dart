import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/formatters/elapsed.dart';
import '../../../../core/ui/widgets/elapsed_text.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../tables/domain/entities/table_entities.dart';
import '../../../qr_order/domain/entities/qr_request.dart';
import '../../../qr_order/presentation/widgets/qr_request_inbox.dart';
import '../../../qr_order/presentation/widgets/qr_inbox_visibility.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/entities/order_table_workspace.dart';
import '../controllers/takeaway_orders_controller.dart';
import '../widgets/order_widgets.dart';

class OrderServiceContextScreen extends ConsumerWidget {
  const OrderServiceContextScreen({super.key});

  Future<void> _select(
    BuildContext context,
    WidgetRef ref,
    RestaurantTable table,
  ) async {
    final controller = ref.read(orderServiceContextProvider);
    final result = await controller.selectTable(table.id);
    if (!context.mounted || !controller.current) return;
    if (result case Success(value: final selection)) {
      switch (selection) {
        case ViewTableOrder(order: final order):
          final label =
              table.currentSession?.isMerged == true &&
                  table.currentSession?.displayTableLabel != null
              ? table.currentSession!.displayTableLabel!
              : table.name;
          await context.push(
            '/app/order-create/bill/${Uri.encodeComponent(order.id)}?tableName=${Uri.encodeQueryComponent(label)}',
          );
        case ComposeTableOrder(context: final target):
          await context.push(
            '/app/order-create?tableId=${Uri.encodeQueryComponent(target.tableId!)}',
          );
      }
      if (context.mounted && controller.current) await controller.refresh();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(orderServiceContextProvider);
    final qr = ref.watch(qrInboxProvider);
    final takeawayQr = ref.watch(qrTakeawayInboxProvider);
    final session = ref.watch(currentSessionProvider);
    final menuAllowed = AccessPolicy.canMenu(session, 'MENU_VIEW');
    // Each part shows only to someone who can use it, instead of a notice.
    final qrAllowed = AccessPolicy.canHandleQrRequests(session);
    final canGroupPay = AccessPolicy.canCreatePaymentGroup(session);
    final qrPendingTotal = qr.pending.length + takeawayQr.pending.length;
    final qrFailure = qr.failure ?? takeawayQr.failure;
    final qrArrivals = qr.arrivals + takeawayQr.arrivals;
    // Filters scroll away with the tables and float back on a small scroll
    // up, so a short phone or large text keeps room for the tables. Opaque,
    // so cards never show through it while it floats over them.
    final header = ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (c.tableAccess) ...[
            Row(
              children: [
                for (final filter in [
                  (null, l10n.orderOccupancyAll),
                  (true, l10n.orderOccupancyInUse),
                  (false, l10n.orderOccupancyAvailable),
                ])
                  Expanded(
                    child: _OccupancyTab(
                      key: ValueKey('table-filter-${filter.$1}'),
                      label: filter.$2,
                      // Counts follow the loaded snapshot; hide them until then.
                      count: c.loading && c.countWhere(null) == 0
                          ? null
                          : c.countWhere(filter.$1),
                      selected: c.query.occupied == filter.$1,
                      onTap: c.selecting
                          ? null
                          : () => c.filter(
                              occupied: filter.$1,
                              areaId: c.query.areaId,
                            ),
                    ),
                  ),
              ],
            ),
            const Divider(height: 1),
          ],
          if (qrAllowed || canGroupPay)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 12,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (qrAllowed)
                      OutlinedButton.icon(
                        onPressed: () => showQrRequestInbox(
                          context,
                          ref,
                          tableNames: {
                            for (final table in c.tables) table.id: table.name,
                          },
                        ),
                        icon: Icon(
                          qrFailure == null
                              ? Icons.qr_code_2
                              : Icons.sync_problem,
                        ),
                        label: Text(l10n.orderQrRequestsCount(qrPendingTotal)),
                      ),
                    if (canGroupPay)
                      OutlinedButton.icon(
                        key: const ValueKey('order-context-group-pay-btn'),
                        onPressed: () => context.push(AppRoutes.paymentGroupNew),
                        icon: const Icon(Icons.payments_outlined),
                        label: Text(l10n.paymentGroupActionButton),
                      ),
                    if (qrAllowed && qrFailure != null)
                      StatusBadge(
                        label: l10n.orderQrNotSynced,
                        tone: AppTone.warning,
                        icon: Icons.sync_problem,
                      ),
                    if (qrAllowed && qrArrivals > 0 && qrFailure == null)
                      StatusBadge(
                        label: l10n.orderQrNewArrivals(qrArrivals),
                        tone: AppTone.info,
                        dot: true,
                      ),
                  ],
                ),
              ),
            ),
          if (c.tableAccess)
            SizedBox(
              height:
                  58 + (MediaQuery.textScalerOf(context).scale(14) - 14) * 2,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(l10n.orderAllAreas),
                      selected: c.query.areaId == null,
                      onSelected: c.selecting
                          ? null
                          : (_) => c.filter(occupied: c.query.occupied),
                    ),
                  ),
                  for (final area in c.areas)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(area.name),
                        selected: c.query.areaId == area.id,
                        onSelected: c.selecting
                            ? null
                            : (_) => c.filter(
                                occupied: c.query.occupied,
                                areaId: area.id,
                              ),
                      ),
                    ),
                ],
              ),
            ),
          // Cards stay visible but locked without the menu; say why once.
          if (!menuAllowed && (c.takeawayAllowed || c.dineInAllowed))
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(l10n.orderMenuNoPermission),
            ),
          OrderFailurePanel(failure: c.areasFailure, retry: c.loadAreas),
          OrderFailurePanel(failure: c.failure, retry: c.refresh),
          OrderFailurePanel(
            failure: c.billsFailure,
            retry: c.load,
            label: l10n.orderReloadBills,
          ),
        ],
      ),
    );
    final body = Column(
      children: [
        // Outside the scroll view: a table picked while scrolled down still
        // shows that it is loading.
        if (c.loading || c.billsLoading || c.selecting)
          const LinearProgressIndicator(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: c.refresh,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final tables = c.tables;
                final takeaway = c.takeawayAllowed;
                final scaled14 = MediaQuery.textScalerOf(context).scale(14);
                final extraText = (scaled14 - 14).clamp(0.0, 20.0);
                final hasQr = qrAllowed && qrPendingTotal > 0;
                final hasMerged = tables.any(
                  (t) => t.currentSession?.isMerged == true,
                );
                return CustomScrollView(
                  key: const ValueKey('order-table-grid'),
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverFloatingHeader(child: header),
                    SliverPadding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      sliver: SliverGrid.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: hasQr && scaled14 > 22
                              ? (constraints.maxWidth / 320).floor().clamp(1, 6)
                              : constraints.maxWidth < 300
                              ? 1
                              : constraints.maxWidth < 600
                              ? 2
                              : (constraints.maxWidth / 200).floor().clamp(
                                  3,
                                  6,
                                ),
                          crossAxisSpacing: AppSpacing.md,
                          mainAxisSpacing: AppSpacing.md,
                          mainAxisExtent:
                              208 +
                              extraText * 13 +
                              (hasQr ? 60 + extraText * 3 : 0) +
                              (hasMerged ? 36 + extraText * 3 : 0),
                        ),
                        itemCount: tables.length + (takeaway ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (takeaway && index == 0) {
                            final takeawayQrCount = qrAllowed
                                ? takeawayQr.pending.length
                                : 0;
                            return _TakeawayCard(
                              menuAllowed: menuAllowed,
                              qrRequests: takeawayQrCount,
                              onQrTap: takeawayQrCount == 0
                                  ? null
                                  : () => showQrRequestInbox(
                                      context,
                                      ref,
                                      entryType: QrEntryType.restaurant,
                                    ),
                            );
                          }
                          final table = tables[index - (takeaway ? 1 : 0)];
                          final tile = c.tile(table);
                          final qrRequests = qrAllowed
                              ? qr
                                    .forTable(
                                      table.id,
                                      table.currentSession?.id,
                                    )
                                    .length
                              : 0;
                          final hasUnconfirmedOrder =
                              tile.order?.status == OrderStatus.open;
                          final subtitle = switch (tile.billState) {
                            TableBillState.noSession =>
                              l10n.orderOccupancyAvailable,
                            TableBillState.noOrder =>
                              l10n.orderTableInUseNoOrder,
                            TableBillState.inconsistent =>
                              l10n.orderTableInconsistent,
                            TableBillState.ready when hasUnconfirmedOrder =>
                              l10n.orderTableUnconfirmed,
                            _ => l10n.orderTableInUse,
                          };
                          final billAmount =
                              tile.billState == TableBillState.ready
                              ? orderMoney(
                                  BigInt.from(
                                    tile.order!.totalAmount.minorUnits,
                                  ),
                                  currency: tile.order!.currencyCode,
                                )
                              : null;
                          final amountNote = switch (tile.billState) {
                            TableBillState.loading => l10n.orderLoadingBill,
                            TableBillState.unknown => l10n.orderBillUnavailable,
                            TableBillState.forbidden =>
                              l10n.orderNoPermissionViewOrder,
                            TableBillState.inconsistent => '—',
                            _ => null,
                          };
                          void openTableQr() => showQrRequestInbox(
                            context,
                            ref,
                            tableId: table.id,
                            tableNames: {table.id: table.name},
                            entryType: QrEntryType.table,
                            onOpenTable: c.canSelect(table)
                                ? () => _select(context, ref, table)
                                : null,
                          );
                          return OrderContextCard(
                            key: ValueKey('order-table-${table.id}'),
                            name: table.name,
                            code: table.code,
                            hasOrder: tile.order != null,
                            hasUnconfirmedOrder: hasUnconfirmedOrder,
                            guests: table.currentSession?.guestCount,
                            seatedSince: table.currentSession?.openedAt,
                            mergedLabel: table.currentSession?.isMerged == true
                                ? table.currentSession!.displayTableLabel
                                : null,
                            isPrimaryTable:
                                table.currentSession?.primaryTable ?? true,
                            qrRequests: qrRequests,
                            onQrTap: qrRequests == 0 ? null : openTableQr,
                            subtitle: table.area?.active == false
                                ? l10n.orderAreaInactiveSuffix(subtitle)
                                : subtitle,
                            amount: billAmount,
                            amountNote: amountNote,
                            onTap: qrRequests > 0
                                ? openTableQr
                                : c.canSelect(table)
                                ? () => _select(context, ref, table)
                                : null,
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        if (c.tableAccess &&
            !c.loading &&
            c.failure == null &&
            c.tables.isEmpty)
          EmptyState(
            icon: Icons.table_restaurant_outlined,
            message: l10n.orderNoMatchingTables,
          ),
      ],
    );
    // Polling the QR queue is only worth it for someone who can act on it.
    return qrAllowed ? QrInboxVisibility(child: body) : body;
  }
}

/// Entry to takeaway orders: shows how many are in progress and opens the
/// takeaway board; the "+" button still starts a new order in one tap.
class _TakeawayCard extends ConsumerWidget {
  const _TakeawayCard({
    required this.menuAllowed,
    this.qrRequests = 0,
    this.onQrTap,
  });
  final bool menuAllowed;
  final int qrRequests;
  final VoidCallback? onQrTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final session = ref.watch(currentSessionProvider);
    final canView = AccessPolicy.canTakeawayOrders(session);
    final counts = canView
        ? ref.watch(
            takeawayOrdersProvider.select(
              (board) => board.hasLoaded
                  ? (
                      board.activeCount,
                      board.stage(TakeawayStage.waiting).length,
                    )
                  : null,
            ),
          )
        : null;
    void create() => context.push('/app/order-create?serviceType=TAKEAWAY');
    final onTap = canView
        ? () => context.push('/app/takeaway')
        : menuAllowed
        ? create
        : null;
    final activeCount = counts?.$1 ?? 0;
    final waitingCount = counts?.$2 ?? 0;
    final hasActive = activeCount > 0;
    final orangeTone = context.tone(AppTone.orange);
    final warningTone = context.tone(AppTone.warning);
    final background = hasActive ? orangeTone.background : colors.surface;
    final borderColor = hasActive
        ? (waitingCount > 0 ? warningTone.foreground : orangeTone.foreground)
              .withValues(alpha: 0.38)
        : orangeTone.foreground.withValues(alpha: 0.24);
    final foreground = hasActive
        ? orangeTone.foreground
        : colors.onSurfaceVariant;
    final actionColor = orangeTone.foreground;
    final statusLabel = counts == null
        ? null
        : waitingCount > 0
        ? l10n.orderTakeawayStatusWaiting
        : hasActive
        ? l10n.orderTakeawayStatusInProgress
        : l10n.orderTakeawayStatusEmpty;
    final statusColors = counts == null
        ? null
        : waitingCount > 0
        ? ToneColors(
            foreground: warningTone.foreground,
            background: colors.surface,
            border: warningTone.border,
          )
        : hasActive
        ? ToneColors(
            foreground: orangeTone.foreground,
            background: colors.surface,
            border: orangeTone.foreground.withValues(alpha: 0.25),
          )
        : ToneColors(
            foreground: colors.onSurfaceVariant,
            background: colors.surfaceContainer,
            border: colors.outlineVariant,
          );
    final showCreateButton = canView && menuAllowed;
    final hasChildButtons = showCreateButton || qrRequests > 0;
    return Semantics(
      button: true,
      enabled: onTap != null,
      excludeSemantics: !hasChildButtons,
      label: !hasChildButtons
          ? [
              l10n.orderLabelServiceTakeaway,
              if (counts != null)
                activeCount == 0
                    ? l10n.orderTakeawayNoneWaiting
                    : l10n.orderTakeawayWaitingCount(activeCount),
            ].join(', ')
          : null,
      child: Material(
        color: background,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.lgAll,
          side: BorderSide(color: borderColor, width: hasActive ? 1.5 : 1),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: hasActive ? colors.surface : orangeTone.background,
                      borderRadius: AppRadius.mdAll,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.xs,
                        AppSpacing.xs,
                        AppSpacing.sm,
                        AppSpacing.xs,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: hasActive
                                  ? orangeTone.background
                                  : colors.surface,
                              borderRadius: AppRadius.smAll,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(AppSpacing.xs),
                              child: Icon(
                                Icons.shopping_bag_outlined,
                                size: 18,
                                color: orangeTone.foreground,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Flexible(
                            child: Text(
                              l10n.orderLabelServiceTakeaway,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: orangeTone.foreground,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (qrRequests > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: _QrBadgeButton(
                      buttonKey: const ValueKey('takeaway-qr-requests'),
                      count: qrRequests,
                      onPressed: onQrTap,
                    ),
                  ),
                const Spacer(),
                if (counts != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            l10n.orderTakeawayQuantityPrefix,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: foreground,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: hasActive
                                  ? colors.surface
                                  : colors.surfaceContainer,
                              borderRadius: AppRadius.smAll,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: 2,
                              ),
                              child: Text(
                                '$activeCount',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: hasActive
                                      ? colors.primary
                                      : colors.onSurface,
                                  fontWeight: FontWeight.w800,
                                  height: 1.1,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            l10n.orderTakeawayOrderUnit,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: foreground,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const Spacer(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (statusLabel != null && statusColors != null)
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: StatusBadge(
                            label: statusLabel,
                            dot: true,
                            colors: statusColors,
                            maxLines: 1,
                          ),
                        ),
                      )
                    else
                      const Spacer(),
                    if (showCreateButton)
                      IconButton(
                        key: const ValueKey('takeaway-create'),
                        tooltip: l10n.orderCreateTakeawayTooltip,
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        onPressed: create,
                        icon: Icon(
                          Icons.add_circle_outline,
                          color: actionColor,
                        ),
                      ),
                    if (onTap == null)
                      Icon(
                        Icons.lock_outline,
                        size: 16,
                        color: foreground,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OrderContextCard extends StatelessWidget {
  const OrderContextCard({
    super.key,
    required this.name,
    this.code,
    this.hasOrder = false,
    this.hasUnconfirmedOrder = false,
    this.guests,
    this.seatedSince,
    this.mergedLabel,
    this.isPrimaryTable = true,
    this.qrRequests = 0,
    this.onQrTap,
    this.subtitle,
    this.amount,
    this.amountNote,
    this.onTap,
  });
  final String name;
  final String? code;
  final bool hasOrder;
  final bool hasUnconfirmedOrder;

  /// Guests and opening time of the table's serving session, if any.
  final int? guests;
  final DateTime? seatedSince;
  final String? mergedLabel;
  final bool isPrimaryTable;
  final int qrRequests;
  final VoidCallback? onQrTap;
  final String? subtitle;

  /// Ready bill total (e.g. "150.000 VND"), rendered inside the total pill.
  final String? amount;

  /// Non-monetary bill status (loading / unavailable / forbidden).
  final String? amountNote;
  final VoidCallback? onTap;

  /// Waiting for confirmation stands out most, then a running bill; a free
  /// table stays quiet so busy tables are found at a glance.
  AppTone get _tone => hasUnconfirmedOrder
      ? AppTone.warning
      : hasOrder
      ? AppTone.success
      : AppTone.neutral;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final tone = context.tone(_tone);
    final successTone = context.tone(AppTone.success);
    final hasActiveOrder = hasOrder || hasUnconfirmedOrder;
    final isOccupiedNoOrder = !hasActiveOrder && seatedSince != null;
    final background = hasActiveOrder
        ? tone.background
        : isOccupiedNoOrder
        ? Color.lerp(colors.surface, successTone.background, 0.35)!
        : colors.surface;
    final borderColor = hasActiveOrder
        ? tone.foreground.withValues(alpha: 0.34)
        : isOccupiedNoOrder
        ? successTone.border
        : colors.outline.withValues(alpha: 0.38);
    final primaryFg = hasActiveOrder
        ? tone.foreground
        : isOccupiedNoOrder
        ? successTone.foreground
        : colors.onSurface;
    final mutedFg = hasActiveOrder
        ? tone.foreground.withValues(alpha: 0.84)
        : isOccupiedNoOrder
        ? successTone.foreground
        : colors.onSurfaceVariant;
    final badgeColors = hasActiveOrder
        ? ToneColors(
            foreground: tone.foreground,
            background: colors.surface,
            border: tone.border,
          )
        : isOccupiedNoOrder
        ? ToneColors(
            foreground: successTone.foreground,
            background: colors.surface,
            border: successTone.border,
          )
        : ToneColors(
            foreground: colors.onSurfaceVariant,
            background: colors.surfaceContainer,
            border: colors.outlineVariant,
          );
    final codeBg = hasActiveOrder || isOccupiedNoOrder
        ? colors.surface.withValues(alpha: 0.85)
        : colors.surfaceContainerHighest;
    final codeFg = hasActiveOrder || isOccupiedNoOrder
        ? primaryFg
        : colors.onSurface;
    final trimmedCode = code?.trim() ?? '';
    final showCode =
        trimmedCode.isNotEmpty &&
        trimmedCode.toLowerCase() != name.trim().toLowerCase();
    final hasBottomBox = amount != null || amountNote != null;
    return Semantics(
      button: true,
      enabled: onTap != null,
      excludeSemantics: qrRequests == 0,
      label: qrRequests == 0
          ? [
              name,
              if (showCode) trimmedCode,
              subtitle,
              if (guests != null) l10n.orderGuestsCount(guests!),
              if (mergedLabel != null && mergedLabel!.trim().isNotEmpty)
                l10n.tableMergeMergedWith(mergedLabel!),
              if (seatedSince != null)
                l10n.orderSeatedDuration(
                  formatElapsed(DateTime.now().difference(seatedSince!)),
                ),
              if (amount != null) l10n.orderTotalPrefix(amount!),
              amountNote,
            ].whereType<String>().join(', ')
          : null,
      child: Material(
        color: background,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.lgAll,
          side: BorderSide(
            color: borderColor,
            width: hasActiveOrder || isOccupiedNoOrder ? 1.5 : 1.2,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (subtitle != null || showCode)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (subtitle != null)
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: StatusBadge(
                              label: subtitle!,
                              dot: true,
                              colors: badgeColors,
                              maxLines: 2,
                            ),
                          ),
                        )
                      else
                        const Spacer(),
                      if (showCode) ...[
                        const SizedBox(width: AppSpacing.xs),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 64),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: codeBg,
                              borderRadius: AppRadius.smAll,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              child: Text(
                                trimmedCode,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: codeFg,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: primaryFg,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                if (seatedSince != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  _SeatedInfo(
                    guests: guests,
                    since: seatedSince!,
                    color: mutedFg,
                  ),
                ],
                if (mergedLabel != null && mergedLabel!.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: StatusBadge(
                      label: isPrimaryTable
                          ? mergedLabel!
                          : '${mergedLabel!} · ${l10n.tableMergeSecondaryBadge}',
                      tone: AppTone.info,
                      icon: Icons.link,
                      maxLines: 1,
                    ),
                  ),
                ],
                if (qrRequests > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: _QrBadgeButton(
                      buttonKey: const ValueKey('table-qr-requests'),
                      count: qrRequests,
                      onPressed: onQrTap,
                    ),
                  ),
                const Spacer(),
                if (amount != null) ...[
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.orderCardTotalLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: primaryFg,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (onTap == null)
                        Icon(
                          Icons.lock_outline,
                          size: 16,
                          color: mutedFg,
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: AppRadius.smAll,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 6,
                      ),
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            amount!,
                            maxLines: 1,
                            style: theme.textTheme.money.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ] else if (amountNote != null) ...[
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: AppRadius.smAll,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 6,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              amountNote!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (onTap == null) ...[
                            const SizedBox(width: AppSpacing.xs),
                            Icon(
                              Icons.lock_outline,
                              size: 16,
                              color: colors.onSurfaceVariant,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ] else if (!hasBottomBox && onTap == null)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Icon(
                      Icons.lock_outline,
                      size: 16,
                      color: mutedFg,
                    ),
                  )
                else if (!hasBottomBox && !hasActiveOrder && !isOccupiedNoOrder)
                  Align(
                    alignment: Alignment.centerRight,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.surfaceContainer,
                        borderRadius: AppRadius.smAll,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Icon(
                          Icons.table_restaurant_outlined,
                          size: 18,
                          color: colors.outline,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shared QR request count pill used on both table cards and the takeaway card.
class _QrBadgeButton extends StatelessWidget {
  const _QrBadgeButton({
    required this.buttonKey,
    required this.count,
    required this.onPressed,
  });
  final Key buttonKey;
  final int count;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final infoTone = context.tone(AppTone.info);
    return Align(
      alignment: Alignment.centerLeft,
      child: TextButton(
        key: buttonKey,
        style: TextButton.styleFrom(
          foregroundColor: infoTone.foreground,
          backgroundColor: infoTone.background,
          minimumSize: const Size(0, 36),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: AppRadius.pillAll,
          ),
        ),
        onPressed: onPressed,
        child: Text(
          context.l10n.orderQrNewCountBadge(count),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelMedium?.copyWith(
            color: infoTone.foreground,
          ),
        ),
      ),
    );
  }
}

/// One of the "Tất cả / Sử dụng / Còn trống" filters: the chosen one is
/// marked by weight, colour and an underline, not by text colour alone.
class _OccupancyTab extends StatelessWidget {
  const _OccupancyTab({
    super.key,
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final int? count;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final color = selected ? colors.primary : colors.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? colors.primary : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          alignment: Alignment.center,
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6,
            runSpacing: 2,
            children: [
              Text(
                label,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              if (count != null)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: selected
                        ? colors.primary.withValues(alpha: 0.12)
                        : colors.surfaceContainer,
                    borderRadius: AppRadius.pillAll,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 1,
                    ),
                    child: Text(
                      '$count',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w700,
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

/// "6 khách · 45 phút" for a table in use; the time moves on by itself with
/// the shared minute clock instead of a timer per table.
class _SeatedInfo extends StatelessWidget {
  const _SeatedInfo({
    required this.guests,
    required this.since,
    required this.color,
  });
  final int? guests;
  final DateTime since;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    // One line, so the card height stays predictable at large text.
    return Row(
      key: const ValueKey('table-seated-info'),
      children: [
        Icon(Icons.schedule, size: 14, color: color),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: MinuteTickerBuilder(
            builder: (context, now) {
              final elapsed = now.difference(since);
              final seated = formatElapsed(
                elapsed.isNegative ? Duration.zero : elapsed,
              );
              return Text(
                guests == null
                    ? seated
                    : l10n.orderSeatedGuestsAndTime(guests!, seated),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(color: color),
              );
            },
          ),
        ),
      ],
    );
  }
}
