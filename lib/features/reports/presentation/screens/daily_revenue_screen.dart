import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../controllers/daily_report_controller.dart';
import '../providers/report_providers.dart';
import '../widgets/completed_orders_breakdown_card.dart';
import '../widgets/report_filter_bar.dart';
import '../widgets/report_kpi_card.dart';
import '../widgets/report_kpi_grid.dart';
import '../../../../app/theme/app_tokens.dart';

class DailyRevenueScreen extends ConsumerWidget {
  const DailyRevenueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(dailyReportControllerProvider);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Bar: Title & Meta Info
              _buildHeader(context, controller),
              const SizedBox(height: 16),

              // Filter Bar
              DailyReportFilterBar(
                selectedDate: controller.draftFilter.date,
                currencyCode: controller.draftFilter.currencyCode,
                serviceType: controller.draftFilter.serviceType,
                sourceChannel: controller.draftFilter.sourceChannel,
                onDateChanged: controller.setDraftDate,
                onCurrencyChanged: controller.setDraftCurrencyCode,
                onServiceTypeChanged: controller.setDraftServiceType,
                onSourceChannelChanged: controller.setDraftSourceChannel,
                onApply: controller.applyFilters,
                onReset: controller.resetToDefaults,
                onRefresh: controller.refresh,
                isLoading: controller.isLoading || controller.isRefreshing,
              ),
              const SizedBox(height: 16),

              if (controller.isRefreshing)
                const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: LinearProgressIndicator(),
                ),

              // Error State
              if (controller.failure != null && controller.data == null)
                _buildErrorCard(context, controller)
              // Loading State (Initial)
              else if (controller.isLoading && controller.data == null)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 80),
                  child: Center(child: CircularProgressIndicator()),
                )
              // Data Content
              else if (controller.data != null) ...[
                _buildKpiGrid(context, controller),
                const SizedBox(height: 16),
                CompletedOrdersBreakdownCard(
                  ordersSummary: controller.data!.data.orders,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, DailyReportController controller) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final meta = controller.data?.meta;

    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 8,
      children: [
        // The app bar already says "Doanh thu ngày".
        Text(
          l10n.reportDailySubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
        if (meta != null)
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              Chip(
                avatar: const Icon(Icons.public, size: 16),
                label: Text(meta.timezone),
                visualDensity: VisualDensity.compact,
              ),
              Chip(
                avatar: const Icon(Icons.monetization_on_outlined, size: 16),
                label: Text(meta.currencyCode),
                visualDensity: VisualDensity.compact,
              ),
              Chip(
                avatar: const Icon(Icons.schedule, size: 16),
                label: Text(l10n.reportGeneratedAt(_formatTime(meta.generatedAt))),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildKpiGrid(BuildContext context, DailyReportController controller) {
    final l10n = context.l10n;
    final data = controller.data!.data;

    final kpis = [
      ReportKpiCard.money(
        title: l10n.overviewCollectedAmount,
        money: data.collections.collectedAmount,
        icon: Icons.account_balance_wallet_outlined,
        color: AppColors.info,
        tooltip: l10n.reportCollectedTooltipDaily,
        secondaryText: l10n.overviewSuccessfulPayments(
          data.collections.successfulPaymentCount,
        ),
      ),
      ReportKpiCard.money(
        title: l10n.reportCompletedSalesTitle,
        money: data.orders.completedOrderSalesAmount,
        icon: Icons.point_of_sale_outlined,
        color: AppColors.accentOrange,
        tooltip: l10n.reportCompletedSalesTooltipDaily,
        secondaryText: l10n.reportCompletedCountText(
          data.orders.completedOrderCount,
        ),
      ),
      ReportKpiCard.count(
        title: l10n.overviewCompletedOrders,
        count: data.orders.completedOrderCount,
        icon: Icons.check_circle_outline,
        color: AppColors.success,
        unit: l10n.overviewOrderUnit,
        tooltip: l10n.reportCompletedOrdersTooltip,
        secondaryText: l10n.reportCreatedCancelledDaily(
          data.orders.createdOrderCount,
          data.orders.cancelledOrderCount,
        ),
      ),
      ReportKpiCard.money(
        title: l10n.reportAvgCompletedOrderTitle,
        money: data.orders.averageCompletedOrderValue,
        icon: Icons.trending_up,
        color: AppColors.accentViolet,
        tooltip: l10n.reportAvgCompletedOrderTooltip,
        secondaryText: l10n.reportPaidOrdersCount(data.collections.paidOrderCount),
      ),
    ];

    return ReportKpiGrid(children: kpis);
  }

  Widget _buildErrorCard(
    BuildContext context,
    DailyReportController controller,
  ) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final fail = controller.failure!;

    return Card(
      color: AppColors.dangerSoft,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: AppColors.dangerBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.danger),
            const SizedBox(height: 12),
            Text(
              l10n.reportDailyLoadFailed,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.dangerStrong,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              fail.message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.dangerStrong),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: const Icon(Icons.refresh, size: 18),
              label: Text(l10n.commonRetry),
              onPressed: controller.refresh,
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
