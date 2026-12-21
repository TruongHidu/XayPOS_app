import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/section_header.dart';
import '../../../../core/ui/widgets/stat_tile.dart';
import '../../../qr_order/presentation/widgets/qr_inbox_visibility.dart';
import '../../../reports/presentation/controllers/daily_report_controller.dart';
import '../../../reports/presentation/widgets/report_kpi_card.dart';

/// The owner's first look at the day: what came in so far and what needs
/// attention right now. Each figure opens the screen that deals with it, and
/// each part shows only to someone allowed to open that screen.
class OverviewScreen extends ConsumerStatefulWidget {
  const OverviewScreen({super.key});

  @override
  ConsumerState<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends ConsumerState<OverviewScreen> {
  bool _refreshing = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) _refreshCounts();
    });
  }

  /// Counts that only load on demand elsewhere (sidebar open, own screen).
  /// Opening the page keeps a recent count; pull-to-refresh always asks.
  Future<void> _refreshCounts({bool force = false}) async {
    final session = ref.read(authControllerProvider).state.session;
    final lowStock = ref.read(inventoryLowStockCountProvider);
    final takeaway = ref.read(takeawayCountRefresherProvider);
    await Future.wait([
      if (AccessPolicy.canViewInventoryAlerts(session))
        force ? lowStock.load() : lowStock.refreshIfStale(),
      if (AccessPolicy.canTakeawayOrders(session))
        force ? takeaway.refresh() : takeaway.refreshIfStale(),
    ]);
  }

  Future<void> _refresh() async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    final session = ref.read(authControllerProvider).state.session;
    try {
      await Future.wait([
        ref.read(dailyReportControllerProvider).refresh(),
        if (AccessPolicy.canOrderWorkspace(session))
          ref.read(orderServiceContextProvider).refresh(),
        _refreshCounts(force: true),
      ]);
    } finally {
      if (mounted) setState(() => _refreshing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(currentSessionProvider);
    final report = ref.watch(dailyReportControllerProvider);
    final qrAllowed = AccessPolicy.canHandleQrRequests(session);
    final lowStockAllowed = AccessPolicy.canViewInventoryAlerts(session);

    // What needs doing now goes first: QR requests waiting, stock running out.
    final qrWaiting =
        qrAllowed &&
        (ref.watch(qrInboxProvider.select((inbox) => inbox.pending.isNotEmpty)) ||
            ref.watch(
              qrTakeawayInboxProvider.select((inbox) => inbox.pending.isNotEmpty),
            ));
    final lowStock =
        lowStockAllowed &&
        (ref.watch(inventoryLowStockCountProvider.select((c) => c.count)) ??
                0) >
            0;
    final rows = <(bool, Widget)>[
      if (AccessPolicy.canOrderWorkspace(session)) (false, const _TablesRow()),
      if (AccessPolicy.canTakeawayOrders(session))
        (false, const _TakeawayRow()),
      if (qrAllowed) (qrWaiting, const _QrRow()),
      if (lowStockAllowed) (lowStock, const _LowStockRow()),
    ];
    final ordered = [
      for (final (urgent, row) in rows)
        if (urgent) row,
      for (final (urgent, row) in rows)
        if (!urgent) row,
    ];

    final body = LayoutBuilder(
      builder: (context, box) {
        final width = box.maxWidth;
        // Landscape tablets: the day's figures left, what is going on right.
        final split = width >= AppBreakpoints.expanded && ordered.isNotEmpty;
        final gutter = AppSpacing.pageGutter(width);
        final today = _Today(
          restaurant: session?.authenticatedUser.restaurantName,
          updatedAt: report.data?.meta.generatedAt,
          // The first load shows the skeleton; the spinner is for a refresh.
          refreshing: _refreshing,
          onRefresh: _refresh,
        );
        final l10n = context.l10n;
        final revenue = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              l10n.overviewTodayRevenue,
              trailing: TextButton(
                onPressed: () => context.go(AppRoutes.dailyRevenue),
                child: Text(l10n.overviewViewDetail),
              ),
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            ),
            _Revenue(
              report: report,
              layout: split
                  ? _RevenueLayout.grid
                  : width >= AppBreakpoints.medium
                  ? _RevenueLayout.row
                  : _RevenueLayout.phone,
            ),
          ],
        );
        final live = ordered.isEmpty
            ? null
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeader(
                    l10n.overviewLiveNow,
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  ),
                  _LiveGroup(rows: ordered),
                ],
              );

        return RefreshIndicator(
          onRefresh: _refresh,
          // Every row keeps its live data while the page is open; a lazy list
          // would drop rows scrolled out of view and reload them on return.
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              gutter,
              AppSpacing.md,
              gutter,
              AppSpacing.xxxl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                today,
                const SizedBox(height: AppSpacing.sm),
                if (split)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: revenue),
                      const SizedBox(width: AppSpacing.xxl),
                      SizedBox(width: 420, child: live),
                    ],
                  )
                else ...[
                  revenue,
                  if (live != null) ...[
                    const SizedBox(height: AppSpacing.xl),
                    live,
                  ],
                ],
              ],
            ),
          ),
        );
      },
    );
    // The QR queue polls only while someone who can act on it is looking.
    return qrAllowed ? QrInboxVisibility(child: body) : body;
  }
}

/// "Hôm nay, 19/11/2026 · Cập nhật 11:50", the restaurant, and refresh.
class _Today extends StatelessWidget {
  const _Today({
    required this.restaurant,
    required this.updatedAt,
    required this.refreshing,
    required this.onRefresh,
  });
  final String? restaurant;

  /// When the server built today's figures; null until they load.
  final DateTime? updatedAt;
  final bool refreshing;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final at = updatedAt?.toLocal();
    String two(int v) => v.toString().padLeft(2, '0');
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: l10n.overviewTodayPrefix,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    TextSpan(text: formatLocalDate(DateTime.now())),
                    if (at != null)
                      TextSpan(
                        text: l10n.overviewUpdatedAt(
                          '${two(at.hour)}:${two(at.minute)}',
                        ),
                      ),
                  ],
                ),
                style: muted,
              ),
              if (restaurant != null && restaurant!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(
                    children: [
                      Icon(
                        Icons.storefront_outlined,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Flexible(child: Text(restaurant!, style: muted)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        IconButton(
          tooltip: l10n.commonRefresh,
          onPressed: refreshing ? null : onRefresh,
          icon: refreshing
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh),
        ),
      ],
    );
  }
}

enum _RevenueLayout {
  /// "Tiền đã thu" large, the other three in one row below.
  phone,

  /// Four tiles in a row (portrait tablets).
  row,

  /// Two by two, beside the live column (landscape tablets).
  grid,
}

class _Revenue extends StatelessWidget {
  const _Revenue({required this.report, required this.layout});
  final DailyReportController report;
  final _RevenueLayout layout;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final envelope = report.data;
    if (envelope == null) {
      if (report.failure != null && !report.isLoading) {
        return _Problem(
          message: report.failure!.message,
          busy: report.isLoading,
          onRetry: report.refresh,
        );
      }
      return const ListSkeleton(count: 4, height: 96, minColumnWidth: 220);
    }
    final data = envelope.data;
    final phone = layout == _RevenueLayout.phone;
    final small = phone ? StatTileSize.compact : StatTileSize.regular;
    final collected = ReportKpiCard.money(
      title: l10n.overviewCollectedAmount,
      money: data.collections.collectedAmount,
      icon: Icons.account_balance_wallet_outlined,
      color: AppColors.info,
      secondaryText: l10n.overviewSuccessfulPayments(
        data.collections.successfulPaymentCount,
      ),
      size: phone ? StatTileSize.large : StatTileSize.regular,
    );
    final others = [
      ReportKpiCard.count(
        title: l10n.overviewCompletedOrders,
        count: data.orders.completedOrderCount,
        icon: Icons.check_circle_outline,
        color: AppColors.success,
        unit: l10n.overviewOrderUnit,
        secondaryText: l10n.overviewCreatedOrders(
          data.orders.createdOrderCount,
        ),
        size: small,
      ),
      ReportKpiCard.money(
        title: l10n.overviewAvgOrderValue,
        money: data.orders.averageCompletedOrderValue,
        icon: Icons.trending_up,
        color: AppColors.primary,
        size: small,
      ),
      ReportKpiCard.count(
        title: l10n.overviewCancelledOrders,
        count: data.orders.cancelledOrderCount,
        icon: Icons.cancel_outlined,
        color: data.orders.cancelledOrderCount > 0
            ? AppColors.danger
            : Theme.of(context).colorScheme.onSurfaceVariant,
        unit: l10n.overviewOrderUnit,
        size: small,
      ),
    ];
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return switch (layout) {
      // Large text drops the small tiles to two, then one, per row.
      _RevenueLayout.phone => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          collected,
          ResponsiveColumns(
            minColumnWidth: 96 * scale.clamp(1.0, 3.0),
            maxColumns: 3,
            spacing: 0,
            children: others,
          ),
        ],
      ),
      _RevenueLayout.row => ResponsiveColumns(
        minColumnWidth: 150 * scale.clamp(1.0, 3.0),
        maxColumns: 4,
        spacing: 0,
        children: [collected, ...others],
      ),
      _RevenueLayout.grid => ResponsiveColumns(
        minColumnWidth: 220 * scale.clamp(1.0, 3.0),
        maxColumns: 2,
        spacing: 0,
        children: [collected, ...others],
      ),
    };
  }
}

class _Problem extends StatelessWidget {
  const _Problem({
    required this.message,
    required this.busy,
    required this.onRetry,
  });
  final String message;
  final bool busy;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final danger = context.tone(AppTone.danger);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: danger.background,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: danger.border),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
        ),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: danger.foreground),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                l10n.overviewRevenueLoadFailed(message),
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: danger.foreground),
              ),
            ),
            TextButton(
              onPressed: busy ? null : onRetry,
              child: Text(l10n.commonRetry),
            ),
          ],
        ),
      ),
    );
  }
}

/// The live figures as one list: a glance reads all of them.
class _LiveGroup extends StatelessWidget {
  const _LiveGroup({required this.rows});
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, row) in rows.indexed) ...[
          if (i > 0) const Divider(height: 1),
          row,
        ],
      ],
    ),
  );
}

/// A live figure that opens the screen where it is dealt with. [alert]
/// tints the row when the figure asks for action.
class _LiveRow extends StatelessWidget {
  const _LiveRow({
    required this.rowKey,
    required this.icon,
    required this.label,
    required this.value,
    required this.hint,
    required this.route,
    this.alert,
  });
  final String rowKey;
  final IconData icon;
  final String label;

  /// Null while the figure is still loading.
  final String? value;
  final String hint;
  final String route;
  final AppTone? alert;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final large = MediaQuery.sizeOf(context).width >= AppBreakpoints.expanded;
    final tone = context.tone(alert ?? AppTone.primary);
    final accent = alert == null ? null : tone.foreground;
    return Semantics(
      button: true,
      label: '$label: ${value ?? l10n.overviewLoadingValue}. $hint',
      excludeSemantics: true,
      child: Material(
        key: ValueKey('overview-$rowKey'),
        color: alert == null ? colors.surface : tone.background,
        child: InkWell(
          onTap: () => context.go(route),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: large ? 80 : 72),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: alert == null
                        ? tone.background
                        : colors.surface,
                    child: Icon(icon, color: tone.foreground),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: accent,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          hint,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    value ?? '—',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: accent ?? colors.onSurface,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TablesRow extends ConsumerWidget {
  const _TablesRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final tables = ref.watch(orderServiceContextProvider);
    final occupancy = tables.occupancy;
    final known =
        tables.tableAccess && !(tables.loading && occupancy.total == 0);
    return _LiveRow(
      rowKey: 'tables',
      icon: Icons.table_restaurant_outlined,
      label: l10n.overviewServingTables,
      value: !tables.tableAccess
          ? l10n.overviewNoPermission
          : known
          ? '${occupancy.occupied}/${occupancy.total}'
          : null,
      hint: l10n.overviewOpenOrderMap,
      route: AppRoutes.orderCreate,
    );
  }
}

class _TakeawayRow extends ConsumerWidget {
  const _TakeawayRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final count = ref.watch(takeawayCountProvider);
    return _LiveRow(
      rowKey: 'takeaway',
      icon: Icons.shopping_bag_outlined,
      label: l10n.overviewTakeawayWaiting,
      value: count?.toString(),
      hint: l10n.overviewOpenTakeawayBoard,
      route: AppRoutes.takeaway,
    );
  }
}

class _QrRow extends ConsumerWidget {
  const _QrRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final tableInbox = ref.watch(qrInboxProvider);
    final takeawayInbox = ref.watch(qrTakeawayInboxProvider);
    final pending = tableInbox.pending.length + takeawayInbox.pending.length;
    final hasFailure = tableInbox.failure != null || takeawayInbox.failure != null;
    return _LiveRow(
      rowKey: 'qr',
      icon: Icons.qr_code_2,
      label: l10n.overviewQrPending,
      value: hasFailure && pending == 0 ? '—' : '$pending',
      hint: hasFailure
          ? l10n.overviewNotSynced
          : l10n.overviewApproveInOrder,
      route: AppRoutes.orderCreate,
      alert: pending > 0 ? AppTone.warning : null,
    );
  }
}

class _LowStockRow extends ConsumerWidget {
  const _LowStockRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final count = ref.watch(
      inventoryLowStockCountProvider.select((counter) => counter.count),
    );
    return _LiveRow(
      rowKey: 'low-stock',
      icon: Icons.inventory_2_outlined,
      label: l10n.overviewLowStockIngredients,
      value: count?.toString(),
      hint: l10n.overviewOpenLowStockList,
      route: AppRoutes.inventoryLowStock,
      alert: (count ?? 0) > 0 ? AppTone.danger : null,
    );
  }
}
