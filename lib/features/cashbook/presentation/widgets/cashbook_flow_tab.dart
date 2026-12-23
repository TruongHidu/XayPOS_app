import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart' show currentSessionProvider;
import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../inventory/presentation/widgets/stock_widgets.dart'
    show stockDetailLocation;
import '../../../order/presentation/widgets/payment_group_detail_dialog.dart';
import '../../domain/entities/cashbook_enums.dart';
import '../../domain/entities/cashbook_records.dart';
import '../controllers/cashbook_flow_controller.dart';
import '../providers/cashbook_providers.dart';
import '../../../../app/theme/app_tokens.dart';
import 'cashbook_common.dart';
import 'cashbook_entries_table.dart';
import 'cashbook_format.dart';
import 'cashbook_series_chart.dart';
import 'cashbook_summary_cards.dart';
import 'expense_detail_dialog.dart';

/// Effective cash flow: criteria first (they drive every figure below),
/// then the totals, the trend and finally the rows themselves.
class CashbookFlowTab extends ConsumerWidget {
  const CashbookFlowTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(cashbookFlowProvider);
    final categories = ref.watch(cashbookCategoriesProvider).value;
    final session = ref.watch(currentSessionProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FlowCriteria(controller: c, categories: categories ?? const []),
        const SizedBox(height: 16),
        CashbookPanelView(
          panel: c.summary,
          onRetry: c.loadSummary,
          placeholderHeight: 150,
          builder: (value) => CashbookSummaryCards(
            summary: value.data,
            currency: value.meta.currencyCode,
          ),
        ),
        const SizedBox(height: 16),
        CashbookPanelView(
          panel: c.series,
          onRetry: c.loadSeries,
          placeholderHeight: 280,
          builder: (value) => CashbookSeriesChart(
            points: value.data,
            currency: value.meta.currencyCode,
            granularity: c.granularity,
            onGranularity: c.setGranularity,
            loading: c.series.loading,
          ),
        ),
        const SizedBox(height: 16),
        CashbookCard(
          title: l10n.cashbookEntriesCardTitle,
          subtitle: l10n.cashbookEntriesCardSubtitle,
          icon: Icons.receipt_long_outlined,
          child: CashbookPanelView(
            panel: c.entries,
            onRetry: c.loadEntries,
            builder: (value) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CashbookEntriesTable(
                  page: value.data,
                  timezone: value.meta.timezone,
                  sortBy: c.filter.sortBy,
                  direction: c.filter.direction,
                  onSort: c.setSort,
                  onOpen: (entry) => _open(context, ref, entry, session),
                  sourceLink: (entry) => _link(context, ref, entry, session),
                ),
                if (value.data.isNotEmpty)
                  EndlessListFooter(
                    hasMore: value.data.hasNextPage,
                    failureMessage: c.endless.failure?.message,
                    endLabel: l10n.cashbookEntriesShowingAll(
                      value.data.totalElements,
                    ),
                    onLoadMore: c.loadMoreEntries,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _open(
    BuildContext context,
    WidgetRef ref,
    CashbookEntry entry,
    AppSession? session,
  ) {
    if (entry.sourceType == CashbookSourceType.expenseVoucher) {
      showExpenseDetailDialog(context, expenseId: entry.sourceId);
      return;
    }
    _link(context, ref, entry, session)?.open?.call();
  }

  /// Opening a source still needs that screen's own permission.
  CashbookSourceLink? _link(
    BuildContext context,
    WidgetRef ref,
    CashbookEntry entry,
    AppSession? session,
  ) {
    final l10n = context.l10n;
    if (entry.paymentGroupId != null) {
      final label = entry.paymentGroupCode ?? l10n.paymentGroupBadge;
      final canViewGroup = AccessPolicy.canViewPaymentGroups(session);
      if (canViewGroup) {
        return (
          label: label,
          open: () => showPaymentGroupDetailDialog(
            context,
            ref,
            groupId: entry.paymentGroupId!,
          ),
        );
      }
      if (entry.orderId != null && AccessPolicy.canOrders(session, 'ORDER_VIEW')) {
        return (
          label: label,
          open: () => context.push(
            '/app/orders/${Uri.encodeComponent(entry.orderId!)}',
          ),
        );
      }
      return (label: label, open: null);
    }
    if (entry.orderId != null) {
      final label = entry.orderCode ?? l10n.cashbookSourceOrderFallback;
      return (
        label: label,
        open: AccessPolicy.canOrders(session, 'ORDER_VIEW')
            ? () => context.push(
                '/app/orders/${Uri.encodeComponent(entry.orderId!)}',
              )
            : null,
      );
    }
    if (entry.stockDocumentId != null) {
      return (
        label: entry.sourceDocumentCode ?? l10n.cashbookSourceReceiptFallback,
        open: AccessPolicy.canInventory(session, 'INVENTORY_VIEW')
            ? () => context.push(stockDetailLocation(entry.stockDocumentId!))
            : null,
      );
    }
    return null;
  }
}

/// What the rows and figures below are filtered by. Phones keep one row:
/// Tất cả / Thu / Chi, then category and method in a sheet, search behind
/// an icon. Wider screens show every control at once.
class _FlowCriteria extends StatefulWidget {
  const _FlowCriteria({required this.controller, required this.categories});
  final CashbookFlowController controller;
  final List<CashbookCategory> categories;

  @override
  State<_FlowCriteria> createState() => _FlowCriteriaState();
}

class _FlowCriteriaState extends State<_FlowCriteria> {
  bool _searchOpen = false;

  List<CashbookCategory> get _typed => [
    for (final category in widget.categories)
      if (widget.controller.filter.type == null ||
          category.type == widget.controller.filter.type)
        category,
  ];

  Widget _type(AppLocalizations l10n) {
    final c = widget.controller;
    return SegmentedButton<CashbookEntryType?>(
      key: const ValueKey('cashbook-flow-type'),
      showSelectedIcon: false,
      segments: [
        ButtonSegment(value: null, label: Text(l10n.commonAll)),
        ButtonSegment(
          value: CashbookEntryType.income,
          icon: const Icon(Icons.south_west, size: 16),
          label: Text(l10n.cashbookEntryIncome),
        ),
        ButtonSegment(
          value: CashbookEntryType.expense,
          icon: const Icon(Icons.north_east, size: 16),
          label: Text(l10n.cashbookEntryExpense),
        ),
      ],
      selected: {c.filter.type},
      onSelectionChanged: (value) => c.setType(value.first),
    );
  }

  Widget _category(AppLocalizations l10n, {double? width}) {
    final c = widget.controller;
    return CashbookDropdown<String>(
      label: l10n.cashbookCategoryLabel,
      width: width ?? 200,
      value: c.filter.categoryCode,
      items: [
        (null, l10n.cashbookAllCategories),
        for (final category in _typed) (category.code, category.name),
      ],
      onChanged: c.setCategory,
    );
  }

  Widget _method(AppLocalizations l10n, {double width = 170}) {
    final c = widget.controller;
    return CashbookDropdown<CashbookPaymentMethod>(
      label: l10n.cashbookMethodLabel,
      width: width,
      value: c.filter.paymentMethod,
      items: [
        (null, l10n.commonAll),
        for (final m in CashbookPaymentMethod.values)
          (m, cashbookPaymentMethodLabel(m, l10n)),
      ],
      onChanged: c.setPaymentMethod,
    );
  }

  Widget _search(AppLocalizations l10n) => CashbookSearchField(
    initial: widget.controller.queryText,
    hint: l10n.cashbookSearchHint,
    onChanged: widget.controller.setQuery,
  );

  Widget? _clear(AppLocalizations l10n) => widget.controller.filter.hasCriteria
      ? TextButton.icon(
          onPressed: widget.controller.clearCriteria,
          icon: const Icon(Icons.filter_alt_off_outlined),
          label: Text(l10n.cashbookClearFilterBtn),
        )
      : null;

  /// Category and method in a sheet; a choice applies at once.
  Future<void> _openSheet() => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheet) {
      final l10n = sheet.l10n;
      return ListenableBuilder(
        listenable: widget.controller,
        builder: (sheet, _) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.xxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.cashbookFilterEntriesTitle,
                style: Theme.of(sheet).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              _category(l10n, width: double.infinity),
              const SizedBox(height: AppSpacing.md),
              _method(l10n, width: double.infinity),
              const SizedBox(height: AppSpacing.lg),
              FilledButton(
                onPressed: () => Navigator.of(sheet).pop(),
                child: Text(l10n.cashbookDoneBtn),
              ),
            ],
          ),
        ),
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final phone = MediaQuery.sizeOf(context).width < 600;
    final clear = _clear(l10n);
    if (!phone) {
      return Wrap(
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.md,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _type(l10n),
          SizedBox(width: 260, child: _search(l10n)),
          _category(l10n),
          _method(l10n),
          ?clear,
        ],
      );
    }
    final filter = widget.controller.filter;
    final active =
        (filter.categoryCode != null ? 1 : 0) +
        (filter.paymentMethod != null ? 1 : 0);
    final showSearch = _searchOpen || widget.controller.queryText.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: _type(l10n)),
            IconButton(
              tooltip: l10n.cashbookSearchEntriesTooltip,
              onPressed: () => setState(() => _searchOpen = !_searchOpen),
              icon: Icon(showSearch ? Icons.search_off : Icons.search),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              key: const ValueKey('cashbook-criteria-sheet'),
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48)),
              onPressed: _openSheet,
              icon: Badge(
                isLabelVisible: active > 0,
                label: Text('$active'),
                child: const Icon(Icons.filter_list),
              ),
              label: Text(l10n.cashbookCategoryLabel),
            ),
            ?clear,
          ],
        ),
        if (showSearch) ...[
          const SizedBox(height: AppSpacing.sm),
          _search(l10n),
        ],
      ],
    );
  }
}
