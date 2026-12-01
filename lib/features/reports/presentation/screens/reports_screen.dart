import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/stat_tile.dart';
import '../../../order/domain/entities/order_entities.dart' show ServiceType;
import '../../domain/entities/report_enums.dart';
import '../widgets/report_filter_panel.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../controllers/report_orders_controller.dart';
import '../controllers/report_summary_controller.dart';
import '../controllers/top_items_report_controller.dart';
import '../widgets/completed_orders_breakdown_card.dart';
import '../widgets/payment_methods_card.dart';
import '../widgets/report_kpi_card.dart';
import '../widgets/report_kpi_grid.dart';
import '../widgets/report_orders_table.dart';
import '../widgets/revenue_series_chart.dart';
import '../widgets/top_items_table.dart';
import '../../../../app/theme/app_tokens.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  // Tabs load lazily on first open; later filter changes are pushed by
  // applyReportFilters once a tab has requested data.
  void _onTabChanged() {
    final parentFilter = ref
        .read(reportSummaryControllerProvider)
        .appliedFilter;
    final topItemsCtrl = ref.read(topItemsReportControllerProvider);
    final ordersCtrl = ref.read(reportOrdersControllerProvider);

    if (_tabController.index == 1 && !topItemsCtrl.hasRequested) {
      topItemsCtrl.updateParentFilter(parentFilter);
    } else if (_tabController.index == 2 && !ordersCtrl.hasRequested) {
      ordersCtrl.updateParentFilter(parentFilter);
    }
  }

  @override
  Widget build(BuildContext context) {
    final summaryCtrl = ref.watch(reportSummaryControllerProvider);
    final topItemsCtrl = ref.watch(topItemsReportControllerProvider);
    final ordersCtrl = ref.watch(reportOrdersControllerProvider);

    final meta =
        summaryCtrl.summaryData?.meta ??
        summaryCtrl.seriesData?.meta ??
        summaryCtrl.paymentsData?.meta;

    final session = ref.watch(currentSessionProvider);
    final canViewOrder =
        session != null && AccessPolicy.canOrders(session, 'ORDER_VIEW');

    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Pinned tab bar; filters live in the app bar overlay.
          Material(
            color: theme.colorScheme.surface,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
              ),
              child: TabBar(
                controller: _tabController,
                // Three equal tabs show every label; very large text scrolls.
                isScrollable:
                    MediaQuery.textScalerOf(context).scale(14) >= 14 * 1.5,
                tabs: [
                  Tab(
                    icon: const Icon(Icons.dashboard_outlined),
                    text: l10n.marginTabOverview,
                  ),
                  Tab(
                    icon: const Icon(Icons.emoji_events_outlined),
                    text: l10n.reportTabTopItems,
                  ),
                  Tab(
                    icon: const Icon(Icons.fact_check_outlined),
                    text: l10n.marginTabOrders,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 2,
            child: summaryCtrl.isAnyRefreshing
                ? const LinearProgressIndicator(minHeight: 2)
                : null,
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await Future.wait([
                  summaryCtrl.refreshAll(),
                  if (topItemsCtrl.hasRequested) topItemsCtrl.refresh(),
                  if (ordersCtrl.hasRequested) ordersCtrl.refresh(),
                ]);
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(
                  AppSpacing.pageGutter(MediaQuery.sizeOf(context).width),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Applied period and filters, then the report's meta
                    _buildHeader(context, summaryCtrl, meta),
                    const SizedBox(height: 16),

                    // Tab Contents
                    AnimatedBuilder(
                      animation: _tabController,
                      builder: (context, _) {
                        switch (_tabController.index) {
                          case 0:
                            return _buildOverviewTab(
                              context,
                              summaryCtrl,
                              meta?.currencyCode ?? 'VND',
                            );
                          case 1:
                            return _buildTopItemsTab(
                              context,
                              topItemsCtrl,
                              meta?.currencyCode ?? 'VND',
                            );
                          case 2:
                            return _buildOrdersTab(
                              context,
                              ordersCtrl,
                              meta?.currencyCode ?? 'VND',
                              canViewOrder,
                            );
                          default:
                            return const SizedBox.shrink();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// The applied period and filters in one bar that opens the filters,
  /// then the time zone, currency and when the report was built.
  Widget _buildHeader(
    BuildContext context,
    ReportSummaryController summaryCtrl,
    dynamic meta,
  ) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final filter = summaryCtrl.appliedFilter;
    final range = filter.range;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final serviceLabel = switch (filter.serviceType) {
      ServiceType.dineIn => l10n.orderLabelServiceDineIn,
      ServiceType.takeaway => l10n.orderLabelServiceTakeaway,
      null => l10n.reportAllServiceTypes,
    };
    final channelLabel = switch (filter.sourceChannel) {
      ReportSourceChannel.cashier => l10n.reportSourceCashier,
      ReportSourceChannel.waiter => l10n.reportSourceWaiter,
      ReportSourceChannel.qrStatic => l10n.reportSourceQrStatic,
      ReportSourceChannel.qrTable => l10n.reportSourceQrTable,
      null => l10n.reportAllChannels,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          key: const ValueKey('report-filter-summary'),
          color: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.mdAll,
            side: BorderSide(color: colors.outline),
          ),
          child: InkWell(
            borderRadius: AppRadius.mdAll,
            onTap: () => openReportFilters(context, ref),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: context.tone(AppTone.primary).background,
                      child: Icon(
                        Icons.date_range,
                        size: 20,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text:
                                      '${range.fromDate.formatDisplay()} - ${range.toDate.formatDisplay()}',
                                ),
                                TextSpan(
                                  text: l10n.reportDaysCountDot(range.daysCount),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          Text('$serviceLabel · $channelLabel', style: muted),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Icon(Icons.tune, size: 20, color: colors.primary),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      l10n.reportFilterBtn,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (meta != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Text(
              [
                meta.timezone as String,
                meta.currencyCode as String,
                if (meta.generatedAt != null)
                  l10n.reportGeneratedAt(
                    _formatTime(meta.generatedAt! as DateTime),
                  ),
              ].join(' · '),
              style: muted,
            ),
          ),
      ],
    );
  }

  Widget _buildOverviewTab(
    BuildContext context,
    ReportSummaryController summaryCtrl,
    String currencyCode,
  ) {
    final l10n = context.l10n;
    final width = MediaQuery.sizeOf(context).width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Panel 1: Summary Overview KPIs
        if (summaryCtrl.summaryFailure != null &&
            summaryCtrl.summaryData == null)
          _buildPanelError(
            title: l10n.reportErrLoadSummary,
            message: summaryCtrl.summaryFailure!.message,
            onRetry: summaryCtrl.retrySummary,
          )
        else if (summaryCtrl.summaryLoading && summaryCtrl.summaryData == null)
          const ListSkeleton(count: 4, height: 112, minColumnWidth: 150)
        else if (summaryCtrl.summaryData != null) ...[
          _buildKpis(summaryCtrl.summaryData!.data),
          const SizedBox(height: 16),
        ],

        // Panel 2 & 3: Revenue Series Chart & Payment Methods
        if (width >= 1000)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: _buildSeriesPanel(context, summaryCtrl, currencyCode),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 4,
                child: _buildPaymentMethodsPanel(
                  context,
                  summaryCtrl,
                  currencyCode,
                ),
              ),
            ],
          )
        else ...[
          _buildSeriesPanel(context, summaryCtrl, currencyCode),
          const SizedBox(height: 16),
          _buildPaymentMethodsPanel(context, summaryCtrl, currencyCode),
        ],

        if (summaryCtrl.summaryData != null) ...[
          const SizedBox(height: 16),
          CompletedOrdersBreakdownCard(
            ordersSummary: summaryCtrl.summaryData!.data.orders,
          ),
        ],
      ],
    );
  }

  Widget _buildKpis(dynamic data) {
    final l10n = context.l10n;
    final phone = MediaQuery.sizeOf(context).width < 600;
    final size = phone ? StatTileSize.compact : StatTileSize.regular;
    final kpis = [
      ReportKpiCard.money(
        title: l10n.overviewCollectedAmount,
        money: data.collections.collectedAmount,
        icon: Icons.account_balance_wallet_outlined,
        color: AppColors.info,
        tooltip: l10n.reportCollectedTooltipRange,
        secondaryText: l10n.overviewSuccessfulPayments(
          data.collections.successfulPaymentCount as int,
        ),
        size: size,
      ),
      ReportKpiCard.money(
        title: l10n.reportCompletedSalesTitle,
        money: data.orders.completedOrderSalesAmount,
        icon: Icons.point_of_sale_outlined,
        color: AppColors.accentOrange,
        tooltip: l10n.reportCompletedSalesTooltipRange,
        secondaryText: l10n.reportCompletedCountText(
          data.orders.completedOrderCount as int,
        ),
        size: size,
      ),
      ReportKpiCard.count(
        title: l10n.overviewCompletedOrders,
        count: data.orders.completedOrderCount,
        icon: Icons.check_circle_outline,
        color: AppColors.success,
        unit: l10n.overviewOrderUnit,
        tooltip: l10n.reportCompletedOrdersTooltip,
        secondaryText: l10n.reportCreatedCancelledRange(
          data.orders.createdOrderCount as int,
          data.orders.cancelledOrderCount as int,
        ),
        size: size,
      ),
      ReportKpiCard.money(
        title: l10n.reportAvgCompletedOrderTitle,
        money: data.orders.averageCompletedOrderValue,
        icon: Icons.trending_up,
        color: AppColors.accentViolet,
        tooltip: l10n.reportAvgCompletedOrderTooltip,
        secondaryText: l10n.reportPaidOrdersCount(
          data.collections.paidOrderCount as int,
        ),
        size: size,
      ),
    ];

    if (!phone) return ReportKpiGrid(children: kpis);
    // Phones read the four figures at a glance, two by two; large text
    // drops to one per row.
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return ResponsiveColumns(
      minColumnWidth: 140 * scale.clamp(1.0, 3.0),
      maxColumns: 2,
      spacing: 0,
      children: kpis,
    );
  }

  Widget _buildSeriesPanel(
    BuildContext context,
    ReportSummaryController summaryCtrl,
    String currencyCode,
  ) {
    final l10n = context.l10n;
    if (summaryCtrl.seriesFailure != null && summaryCtrl.seriesData == null) {
      return _buildPanelError(
        title: l10n.reportErrLoadSeries,
        message: summaryCtrl.seriesFailure!.message,
        onRetry: summaryCtrl.retrySeries,
      );
    }
    if (summaryCtrl.seriesLoading && summaryCtrl.seriesData == null) {
      return const ListSkeleton(count: 1, height: 320, maxColumns: 1);
    }
    if (summaryCtrl.seriesData == null) return const SizedBox.shrink();

    return RevenueSeriesChart(
      points: summaryCtrl.seriesData!.data,
      currencyCode: currencyCode,
      granularity: summaryCtrl.granularity,
      onGranularityChanged: summaryCtrl.setGranularity,
      showCollected: summaryCtrl.showCollectedSeries,
      showCompleted: summaryCtrl.showCompletedSeries,
      onToggleCollected: summaryCtrl.toggleShowCollected,
      onToggleCompleted: summaryCtrl.toggleShowCompleted,
      isTableView: summaryCtrl.isSeriesTableView,
      onToggleTableView: summaryCtrl.toggleSeriesTableView,
    );
  }

  Widget _buildPaymentMethodsPanel(
    BuildContext context,
    ReportSummaryController summaryCtrl,
    String currencyCode,
  ) {
    final l10n = context.l10n;
    if (summaryCtrl.paymentsFailure != null &&
        summaryCtrl.paymentsData == null) {
      return _buildPanelError(
        title: l10n.reportErrLoadPayments,
        message: summaryCtrl.paymentsFailure!.message,
        onRetry: summaryCtrl.retryPayments,
      );
    }
    if (summaryCtrl.paymentsLoading && summaryCtrl.paymentsData == null) {
      return const ListSkeleton(count: 1, height: 200, maxColumns: 1);
    }
    if (summaryCtrl.paymentsData == null) return const SizedBox.shrink();

    return PaymentMethodsCard(
      rows: summaryCtrl.paymentsData!.data,
      currencyCode: currencyCode,
    );
  }

  Widget _buildTopItemsTab(
    BuildContext context,
    TopItemsReportController topItemsCtrl,
    String currencyCode,
  ) {
    final l10n = context.l10n;
    if (topItemsCtrl.failure != null && topItemsCtrl.data == null) {
      return _buildPanelError(
        title: l10n.reportErrLoadTopItems,
        message: topItemsCtrl.failure!.message,
        onRetry: topItemsCtrl.retry,
      );
    }
    if (topItemsCtrl.isLoading && topItemsCtrl.data == null) {
      return const ListSkeleton(count: 4, height: 88, maxColumns: 1);
    }
    if (topItemsCtrl.data == null) {
      return const SizedBox.shrink();
    }

    return TopItemsTable(
      page: topItemsCtrl.data!.data,
      currencyCode: currencyCode,
      sortBy: topItemsCtrl.filter.sortBy,
      direction: topItemsCtrl.filter.direction,
      onSortByChanged: topItemsCtrl.setSortBy,
      onToggleDirection: topItemsCtrl.toggleSortDirection,
      onLoadMore: topItemsCtrl.loadMore,
      loadMoreFailure: topItemsCtrl.loadMoreFailure?.message,
    );
  }

  Widget _buildOrdersTab(
    BuildContext context,
    ReportOrdersController ordersCtrl,
    String currencyCode,
    bool canViewOrder,
  ) {
    final l10n = context.l10n;
    if (ordersCtrl.failure != null && ordersCtrl.data == null) {
      return _buildPanelError(
        title: l10n.reportErrLoadOrders,
        message: ordersCtrl.failure!.message,
        onRetry: ordersCtrl.retry,
      );
    }
    if (ordersCtrl.isLoading && ordersCtrl.data == null) {
      return const ListSkeleton(count: 4, height: 88, maxColumns: 1);
    }
    if (ordersCtrl.data == null) {
      return const SizedBox.shrink();
    }

    return ReportOrdersTable(
      page: ordersCtrl.data!.data,
      currencyCode: currencyCode,
      dateBasis: ordersCtrl.filter.dateBasis,
      status: ordersCtrl.filter.status,
      paymentStatus: ordersCtrl.filter.paymentStatus,
      sortBy: ordersCtrl.filter.sortBy,
      direction: ordersCtrl.filter.direction,
      canViewOrderDetail: canViewOrder,
      onDateBasisChanged: ordersCtrl.setDateBasis,
      onStatusChanged: ordersCtrl.setStatus,
      onPaymentStatusChanged: ordersCtrl.setPaymentStatus,
      onSortByChanged: ordersCtrl.setSortBy,
      onToggleDirection: ordersCtrl.toggleSortDirection,
      onLoadMore: ordersCtrl.loadMore,
      loadMoreFailure: ordersCtrl.loadMoreFailure?.message,
    );
  }

  Widget _buildPanelError({
    required String title,
    required String message,
    required VoidCallback onRetry,
  }) {
    final l10n = context.l10n;
    final danger = context.tone(AppTone.danger);
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: danger.background,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: danger.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          children: [
            Icon(Icons.error_outline, size: 36, color: danger.foreground),
            const SizedBox(height: AppSpacing.sm),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleSmall?.copyWith(
                color: danger.foreground,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: danger.foreground,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton.icon(
              icon: const Icon(Icons.refresh, size: 18),
              label: Text(l10n.commonRetry),
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    final s = dt.second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }
}
