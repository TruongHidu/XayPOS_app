import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../order/domain/entities/order_entities.dart';
import '../../domain/entities/report_enums.dart';
import '../../domain/entities/report_order_row.dart';
import '../../domain/entities/report_page.dart';
import '../../../../app/theme/app_tokens.dart';

class ReportOrdersTable extends StatelessWidget {
  final ReportPage<ReportOrderRow> page;
  final String currencyCode;
  final ReportDateBasis dateBasis;
  final OrderStatus? status;
  final OrderPaymentStatus? paymentStatus;
  final ReportOrderSortBy sortBy;
  final ReportSortDirection direction;
  final bool canViewOrderDetail;
  final ValueChanged<ReportDateBasis> onDateBasisChanged;
  final ValueChanged<OrderStatus?> onStatusChanged;
  final ValueChanged<OrderPaymentStatus?> onPaymentStatusChanged;
  final ValueChanged<ReportOrderSortBy> onSortByChanged;
  final VoidCallback onToggleDirection;
  final VoidCallback onLoadMore;
  final String? loadMoreFailure;

  const ReportOrdersTable({
    super.key,
    required this.page,
    required this.currencyCode,
    required this.dateBasis,
    required this.status,
    required this.paymentStatus,
    required this.sortBy,
    required this.direction,
    required this.canViewOrderDetail,
    required this.onDateBasisChanged,
    required this.onStatusChanged,
    required this.onPaymentStatusChanged,
    required this.onSortByChanged,
    required this.onToggleDirection,
    required this.onLoadMore,
    this.loadMoreFailure,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isMobile = MediaQuery.sizeOf(context).width < 800;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Controls header
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 8,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.fact_check_outlined,
                      size: 22,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.marginOrdersCardTitle(currencyCode),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    // Date Basis Selector
                    DropdownButton<ReportDateBasis>(
                      value: dateBasis,
                      items: [
                        DropdownMenuItem(
                          value: ReportDateBasis.created,
                          child: Text(l10n.reportBasisCreated),
                        ),
                        DropdownMenuItem(
                          value: ReportDateBasis.completed,
                          child: Text(l10n.reportBasisCompleted),
                        ),
                        DropdownMenuItem(
                          value: ReportDateBasis.cancelled,
                          child: Text(l10n.reportBasisCancelled),
                        ),
                        DropdownMenuItem(
                          value: ReportDateBasis.paid,
                          child: Text(l10n.reportBasisPaid),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) onDateBasisChanged(val);
                      },
                    ),
                    // Status Filter (disabled/locked if dateBasis is completed or cancelled)
                    DropdownButton<OrderStatus?>(
                      value: status,
                      hint: Text(l10n.reportOrderStatusAll),
                      items: _buildStatusDropdownItems(l10n),
                      onChanged:
                          (dateBasis == ReportDateBasis.completed ||
                              dateBasis == ReportDateBasis.cancelled)
                          ? null
                          : onStatusChanged,
                    ),
                    // Payment Status Filter
                    DropdownButton<OrderPaymentStatus?>(
                      value: paymentStatus,
                      hint: Text(l10n.reportPaymentStatusAll),
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(l10n.reportPaymentStatusAll),
                        ),
                        DropdownMenuItem(
                          value: OrderPaymentStatus.unpaid,
                          child: Text(l10n.reportPaymentUnpaid),
                        ),
                        DropdownMenuItem(
                          value: OrderPaymentStatus.partiallyPaid,
                          child: Text(l10n.reportPaymentPartial),
                        ),
                        DropdownMenuItem(
                          value: OrderPaymentStatus.paid,
                          child: Text(l10n.reportPaymentPaidFull),
                        ),
                        DropdownMenuItem(
                          value: OrderPaymentStatus.partiallyRefunded,
                          child: Text(l10n.reportPaymentPartialRefund),
                        ),
                        DropdownMenuItem(
                          value: OrderPaymentStatus.refunded,
                          child: Text(l10n.reportPaymentRefunded),
                        ),
                      ],
                      onChanged: onPaymentStatusChanged,
                    ),
                    // Sort By Dropdown
                    DropdownButton<ReportOrderSortBy>(
                      value: sortBy,
                      items: [
                        DropdownMenuItem(
                          value: ReportOrderSortBy.reportEventAt,
                          child: Text(l10n.reportSortEventAt),
                        ),
                        DropdownMenuItem(
                          value: ReportOrderSortBy.totalAmount,
                          child: Text(l10n.reportSortTotalAmount),
                        ),
                      ],
                      onChanged: (val) {
                        if (val != null) onSortByChanged(val);
                      },
                    ),
                    // Direction toggle
                    IconButton.outlined(
                      tooltip: direction == ReportSortDirection.desc
                          ? l10n.reportSortDescTooltip
                          : l10n.reportSortAscTooltip,
                      icon: Icon(
                        direction == ReportSortDirection.desc
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        size: 18,
                      ),
                      onPressed: onToggleDirection,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Content
            if (page.content.isEmpty)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 40),
                alignment: Alignment.center,
                child: Text(
                  l10n.reportOrdersEmpty,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              )
            else if (isMobile)
              _buildMobileList(context)
            else
              _buildDesktopTable(context),

            if (page.content.isNotEmpty)
              EndlessListFooter(
                hasMore: page.hasNextPage,
                failureMessage: loadMoreFailure,
                endLabel: l10n.marginOrdersShowingAll(page.totalElements),
                onLoadMore: onLoadMore,
              ),
          ],
        ),
      ),
    );
  }

  List<DropdownMenuItem<OrderStatus?>> _buildStatusDropdownItems(
    AppLocalizations l10n,
  ) {
    if (dateBasis == ReportDateBasis.completed) {
      return [
        DropdownMenuItem(
          value: OrderStatus.completed,
          child: Text(l10n.reportStatusOnlyCompleted),
        ),
      ];
    }
    if (dateBasis == ReportDateBasis.cancelled) {
      return [
        DropdownMenuItem(
          value: OrderStatus.cancelled,
          child: Text(l10n.reportStatusOnlyCancelled),
        ),
      ];
    }
    return [
      DropdownMenuItem(value: null, child: Text(l10n.reportOrderStatusAll)),
      DropdownMenuItem(
        value: OrderStatus.open,
        child: Text(l10n.reportStatusOpenFull),
      ),
      DropdownMenuItem(
        value: OrderStatus.confirmed,
        child: Text(l10n.reportStatusConfirmed),
      ),
      DropdownMenuItem(
        value: OrderStatus.completed,
        child: Text(l10n.reportStatusCompleted),
      ),
      DropdownMenuItem(
        value: OrderStatus.cancelled,
        child: Text(l10n.reportStatusCancelled),
      ),
    ];
  }

  Widget _buildDesktopTable(BuildContext context) {
    final l10n = context.l10n;
    final eventLabel = _getEventLabel(l10n, dateBasis);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: [
          DataColumn(label: Text(l10n.reportColOrderCode)),
          DataColumn(label: Text(l10n.reportColType)),
          DataColumn(label: Text(l10n.reportColChannel)),
          DataColumn(label: Text(l10n.staffStatusLabel)),
          DataColumn(label: Text(l10n.reportColPayment)),
          DataColumn(label: Text(l10n.reportColTotalAmount), numeric: true),
          DataColumn(
            label: Text(l10n.reportColCollectedInRange),
            numeric: true,
          ),
          DataColumn(label: Text(eventLabel)),
          if (canViewOrderDetail)
            DataColumn(label: Text(l10n.reportColActions)),
        ],
        rows: page.content.map((row) {
          return DataRow(
            key: ValueKey(row.orderId),
            cells: [
              DataCell(
                Text(
                  row.orderCode,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              DataCell(Text(_formatServiceType(l10n, row.serviceType))),
              DataCell(Text(_formatSourceChannel(l10n, row.sourceChannel))),
              DataCell(_buildStatusBadge(l10n, row.status)),
              DataCell(_buildPaymentStatusBadge(l10n, row.paymentStatus)),
              DataCell(
                Text(
                  row.totalAmount.formatted,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              DataCell(
                Text(
                  row.collectedAmountInRange.formatted,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: row.collectedAmountInRange.minorUnits > BigInt.zero
                        ? AppColors.success
                        : null,
                  ),
                ),
              ),
              DataCell(Text(_formatDateTime(row.reportEventAt))),
              if (canViewOrderDetail)
                DataCell(
                  IconButton(
                    icon: const Icon(Icons.open_in_new, size: 18),
                    tooltip: l10n.reportViewOrderDetailTooltip,
                    onPressed: () {
                      context.push('/app/orders/${row.orderId}');
                    },
                  ),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMobileList(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final eventLabel = _getEventLabel(l10n, dateBasis);

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: page.content.length,
      separatorBuilder: (_, __) => const Divider(height: 16),
      itemBuilder: (context, index) {
        final row = page.content[index];

        return Column(
          key: ValueKey(row.orderId),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Long codes push the channel label to its own line.
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        row.orderCode,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '(${_formatServiceType(l10n, row.serviceType)} - ${_formatSourceChannel(l10n, row.sourceChannel)})',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
                if (canViewOrderDetail)
                  IconButton(
                    icon: const Icon(Icons.open_in_new, size: 18),
                    tooltip: l10n.reportViewOrderDetailTooltip,
                    onPressed: () {
                      context.push('/app/orders/${row.orderId}');
                    },
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _buildStatusBadge(l10n, row.status),
                _buildPaymentStatusBadge(l10n, row.paymentStatus),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.reportMobileTotalOrder(row.totalAmount.formatted),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.reportMobileCollectedInRange(
                          row.collectedAmountInRange.formatted,
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color:
                              row.collectedAmountInRange.minorUnits >
                                  BigInt.zero
                              ? AppColors.success
                              : theme.colorScheme.outline,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    '$eventLabel:\n${_formatDateTime(row.reportEventAt)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatusBadge(AppLocalizations l10n, OrderStatus status) {
    Color bg;
    Color fg;
    String text;

    switch (status) {
      case OrderStatus.open:
        bg = AppColors.infoSoft;
        fg = AppColors.infoStrong;
        text = l10n.reportStatusOpen;
      case OrderStatus.confirmed:
        bg = AppColors.warningSoft;
        fg = AppColors.warning;
        text = l10n.reportStatusConfirmed;
      case OrderStatus.preparing:
        bg = AppColors.accentOrangeSoft;
        fg = AppColors.accentOrange;
        text = l10n.reportStatusPreparing;
      case OrderStatus.ready:
        bg = AppColors.accentCyanSoft;
        fg = AppColors.accentCyan;
        text = l10n.reportStatusReady;
      case OrderStatus.served:
        bg = AppColors.accentIndigoSoft;
        fg = AppColors.accentIndigo;
        text = l10n.reportStatusServed;
      case OrderStatus.completed:
        bg = AppColors.successTint;
        fg = AppColors.success;
        text = l10n.reportStatusCompleted;
      case OrderStatus.cancelled:
        bg = AppColors.dangerSoft;
        fg = AppColors.danger;
        text = l10n.reportStatusCancelled;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.smAll,
        border: Border.all(color: fg.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildPaymentStatusBadge(
    AppLocalizations l10n,
    OrderPaymentStatus paymentStatus,
  ) {
    Color bg;
    Color fg;
    String text;

    switch (paymentStatus) {
      // Warning, as on the takeaway board: money still to collect.
      case OrderPaymentStatus.unpaid:
        bg = AppColors.warningSoft;
        fg = AppColors.warning;
        text = l10n.reportPaymentUnpaid;
      case OrderPaymentStatus.partiallyPaid:
        bg = AppColors.accentOrangeSoft;
        fg = AppColors.accentOrange;
        text = l10n.reportPayBadgePartial;
      case OrderPaymentStatus.paid:
        bg = AppColors.success.withValues(alpha: 0.12);
        fg = AppColors.success;
        text = l10n.reportPayBadgePaid;
      case OrderPaymentStatus.partiallyRefunded:
        bg = AppColors.accentVioletSoft;
        fg = AppColors.accentViolet;
        text = l10n.reportPayBadgePartialRefund;
      case OrderPaymentStatus.refunded:
        bg = AppColors.accentVioletSoft;
        fg = AppColors.accentViolet;
        text = l10n.reportPaymentRefunded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadius.smAll,
        border: Border.all(color: fg.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  String _getEventLabel(AppLocalizations l10n, ReportDateBasis basis) {
    switch (basis) {
      case ReportDateBasis.created:
        return l10n.reportEventCreated;
      case ReportDateBasis.completed:
        return l10n.reportEventCompleted;
      case ReportDateBasis.cancelled:
        return l10n.reportEventCancelled;
      case ReportDateBasis.paid:
        return l10n.reportEventPaid;
    }
  }

  String _formatServiceType(AppLocalizations l10n, ServiceType type) {
    switch (type) {
      case ServiceType.dineIn:
        return l10n.reportServiceDineInFull;
      case ServiceType.takeaway:
        return l10n.orderLabelServiceTakeaway;
    }
  }

  String _formatSourceChannel(
    AppLocalizations l10n,
    ReportSourceChannel? channel,
  ) {
    if (channel == null) return '-';
    switch (channel) {
      case ReportSourceChannel.cashier:
        return l10n.reportSourceCashier;
      case ReportSourceChannel.waiter:
        return l10n.reportSourceWaiterAlt;
      case ReportSourceChannel.qrStatic:
        return l10n.reportSourceQrStatic;
      case ReportSourceChannel.qrTable:
        return l10n.reportSourceQrTableAlt;
    }
  }

  String _formatDateTime(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final y = dt.year;
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$d/$m/$y $h:$min';
  }
}
