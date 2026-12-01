import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/anchored_overlay.dart';
import '../../../order/domain/entities/order_entities.dart' show ServiceType;
import '../../domain/entities/report_date.dart';
import '../../domain/entities/report_enums.dart';
import '../../domain/entities/report_filters.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/ui/widgets/section_header.dart';

/// Applies the summary draft filter and pushes it to the tabs that have
/// already been opened, so unopened tabs keep loading lazily.
void applyReportFilters(WidgetRef ref) {
  final summaryCtrl = ref.read(reportSummaryControllerProvider);
  summaryCtrl.applyFilters();
  _syncChildReports(ref, summaryCtrl.appliedFilter);
}

void resetReportFilters(WidgetRef ref) {
  final summaryCtrl = ref.read(reportSummaryControllerProvider);
  summaryCtrl.resetToDefaults();
  _syncChildReports(ref, summaryCtrl.appliedFilter);
}

void _syncChildReports(WidgetRef ref, ReportRangeFilter parentFilter) {
  final topItemsCtrl = ref.read(topItemsReportControllerProvider);
  if (topItemsCtrl.hasRequested) {
    topItemsCtrl.updateParentFilter(parentFilter);
  }
  final ordersCtrl = ref.read(reportOrdersControllerProvider);
  if (ordersCtrl.hasRequested) {
    ordersCtrl.updateParentFilter(parentFilter);
  }
}

/// App bar action that opens the report filters as an overlay panel.
class ReportFilterAction extends ConsumerWidget {
  const ReportFilterAction({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final appliedFilter = ref.watch(
      reportSummaryControllerProvider.select((c) => c.appliedFilter),
    );
    final isFiltered =
        appliedFilter != ReportRangeFilter(range: ReportDateRange.last7Days());

    return IconButton(
      tooltip: l10n.reportFilterTitle,
      onPressed: () => _openOverlay(context, ref),
      icon: Badge(
        isLabelVisible: isFiltered,
        smallSize: 8,
        child: const Icon(Icons.filter_alt_outlined),
      ),
    );
  }

  Future<void> _openOverlay(BuildContext context, WidgetRef ref) =>
      openReportFilters(context, ref);
}

/// Opens the report filters: a bottom sheet on phones, the panel anchored
/// to [context] on wider screens. Used by the app bar action and by the
/// filter summary above the tabs.
Future<void> openReportFilters(BuildContext context, WidgetRef ref) async {
  final phone = MediaQuery.sizeOf(context).width < 600;
  final Future<bool?> opened = phone
      ? showModalBottomSheet<bool>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          useSafeArea: true,
          builder: (sheet) => Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(sheet).bottom,
            ),
            child: const SingleChildScrollView(child: ReportFilterPanel()),
          ),
        )
      : showAnchoredPanel<bool>(
          anchorContext: context,
          barrierLabel: context.l10n.reportFilterCloseBarrier,
          child: const ReportFilterPanel(),
        );
  final applied = await opened;

  // Dismissed without applying: drop the unapplied draft changes.
  if (applied != true && context.mounted) {
    ref.read(reportSummaryControllerProvider).resetDraftToApplied();
  }
}

/// Filter form shown inside the overlay. Pops `true` once filters are applied.
class ReportFilterPanel extends ConsumerWidget {
  const ReportFilterPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final presets = <(String, ReportDateRange Function())>[
      (l10n.reportPresetToday, ReportDateRange.today),
      (l10n.reportPresetYesterday, ReportDateRange.yesterday),
      (l10n.reportPresetLast7Days, ReportDateRange.last7Days),
      (l10n.reportPresetLast30Days, ReportDateRange.last30Days),
      (l10n.reportPresetThisMonth, ReportDateRange.thisMonth),
    ];
    final summaryCtrl = ref.watch(reportSummaryControllerProvider);
    final draft = summaryCtrl.draftFilter;
    final range = draft.range;
    final isLoading = summaryCtrl.isAnyLoading || summaryCtrl.isAnyRefreshing;

    return OverlayPanel(
      title: l10n.reportFilterTitle,
      onRefresh: isLoading ? null : summaryCtrl.refreshAll,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionLabel(l10n.reportFilterDateRange),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final (label, preset) in presets)
                ChoiceChip(
                  label: Text(label),
                  selected: range == preset(),
                  onSelected: (selected) {
                    if (selected) summaryCtrl.setDraftRange(preset());
                  },
                ),
            ],
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            icon: const Icon(Icons.date_range, size: 18),
            label: Text(
              l10n.reportFilterDateRangeValue(
                range.fromDate.formatDisplay(),
                range.toDate.formatDisplay(),
                range.daysCount,
              ),
            ),
            onPressed: () =>
                _pickRange(context, range, summaryCtrl.setDraftRange),
          ),
          const SizedBox(height: 20),
          _SectionLabel(l10n.marginServiceTypeLabel),
          const SizedBox(height: 8),
          DropdownButtonFormField<ServiceType?>(
            value: draft.serviceType,
            isExpanded: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
            ),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.commonAll)),
              DropdownMenuItem(
                value: ServiceType.dineIn,
                child: Text(l10n.reportServiceDineInFull),
              ),
              DropdownMenuItem(
                value: ServiceType.takeaway,
                child: Text(l10n.orderLabelServiceTakeaway),
              ),
            ],
            onChanged: summaryCtrl.setDraftServiceType,
          ),
          const SizedBox(height: 16),
          _SectionLabel(l10n.reportFilterChannelLabel),
          const SizedBox(height: 8),
          DropdownButtonFormField<ReportSourceChannel?>(
            value: draft.sourceChannel,
            isExpanded: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              isDense: true,
            ),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.commonAll)),
              DropdownMenuItem(
                value: ReportSourceChannel.cashier,
                child: Text(l10n.reportSourceCashier),
              ),
              DropdownMenuItem(
                value: ReportSourceChannel.waiter,
                child: Text(l10n.reportSourceWaiterAlt),
              ),
              DropdownMenuItem(
                value: ReportSourceChannel.qrStatic,
                child: Text(l10n.reportSourceQrStatic),
              ),
              DropdownMenuItem(
                value: ReportSourceChannel.qrTable,
                child: Text(l10n.reportSourceQrTableAlt),
              ),
            ],
            onChanged: summaryCtrl.setDraftSourceChannel,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    resetReportFilters(ref);
                    Navigator.of(context).pop(true);
                  },
                  child: Text(l10n.commonReset),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  icon: isLoading
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.filter_alt, size: 18),
                  label: Text(l10n.commonApply),
                  onPressed: isLoading
                      ? null
                      : () {
                          applyReportFilters(ref);
                          Navigator.of(context).pop(true);
                        },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _pickRange(
    BuildContext context,
    ReportDateRange range,
    ValueChanged<ReportDateRange> onRangeChanged,
  ) async {
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: DateTimeRange(
        start: range.fromDate.toDateTime(),
        end: range.toDate.toDateTime(),
      ),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    final newRange = ReportDateRange(
      fromDate: ReportDate.fromDateTime(picked.start),
      toDate: ReportDate.fromDateTime(picked.end),
    );
    if (newRange.daysCount > 366) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.reportFilterMaxDaysError),
            backgroundColor: AppColors.danger,
          ),
        );
      }
      return;
    }
    onRangeChanged(newRange);
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => SectionHeader(
    text,
    size: SectionHeaderSize.label,
    padding: EdgeInsets.zero,
  );
}
