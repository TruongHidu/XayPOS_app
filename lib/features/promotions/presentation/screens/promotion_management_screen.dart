import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/app_search_field.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../core/ui/widgets/filter_panel_button.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_sliver_columns.dart';
import '../../../../core/ui/widgets/section_header.dart';
import '../../../reports/domain/entities/report_date.dart';
import '../../domain/entities/promotion_entities.dart';
import '../../domain/entities/promotion_enums.dart';
import '../../domain/entities/promotion_inputs.dart';
import '../widgets/promotion_card.dart';
import '../widgets/promotion_detail_dialog.dart';
import '../widgets/promotion_form_dialog.dart';
import '../widgets/promotion_labels.dart';
import '../widgets/promotion_status_dialog.dart';

/// App bar refresh button mounted by `shell_sections.dart`.
class PromotionRefreshAction extends ConsumerWidget {
  const PromotionRefreshAction({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!AccessPolicy.canPromotions(
      ref.watch(currentSessionProvider),
      'PROMOTION_VIEW',
    )) {
      return const SizedBox.shrink();
    }
    final loading = ref.watch(
      promotionListControllerProvider.select((c) => c.loading),
    );
    return IconButton(
      tooltip: context.l10n.commonRefresh,
      onPressed: loading
          ? null
          : () => ref.read(promotionListControllerProvider).refresh(),
      icon: const Icon(Icons.refresh),
    );
  }
}

class PromotionManagementScreen extends ConsumerStatefulWidget {
  const PromotionManagementScreen({super.key});

  @override
  ConsumerState<PromotionManagementScreen> createState() =>
      _PromotionManagementScreenState();
}

class _PromotionManagementScreenState
    extends ConsumerState<PromotionManagementScreen> {
  late final TextEditingController _searchController = TextEditingController(
    text: ref.read(promotionListControllerProvider).query.q,
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<T?> _showScopedDialog<T>({
    required AppSession session,
    required String permission,
    required Widget child,
  }) {
    final initialScope = AccessPolicy.promotionScope(session);
    return showDialog<T>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => Consumer(
        builder: (context, ref, _) {
          final current = ref.watch(currentSessionProvider);
          final allowed = AccessPolicy.canPromotions(current, permission);
          if (AccessPolicy.promotionScope(current) != initialScope || !allowed) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (dialogContext.mounted) Navigator.of(dialogContext).pop();
            });
            return const SizedBox.shrink();
          }
          return child;
        },
      ),
    );
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openCreate(AppSession session) async {
    final controller = ref.read(promotionListControllerProvider);
    final created = await _showScopedDialog<PromotionDetail>(
      session: session,
      permission: 'PROMOTION_MANAGE',
      child: PromotionFormDialog(
        onCreate: controller.create,
        onUpdate: controller.update,
      ),
    );
    if (created != null && mounted) {
      _showSnack(context.l10n.promotionCreateSuccess);
    }
  }

  Future<void> _handleAction(
    AppSession session,
    PromotionSummary summary,
    PromotionCardAction action,
  ) async {
    final controller = ref.read(promotionListControllerProvider);
    final canManage = AccessPolicy.canPromotions(session, 'PROMOTION_MANAGE');

    switch (action) {
      case PromotionCardAction.detail:
        final detailResult = await controller.loadDetail(summary.id);
        if (!mounted) return;
        switch (detailResult) {
          case Success(value: final detail):
            await _showScopedDialog<void>(
              session: session,
              permission: 'PROMOTION_VIEW',
              child: PromotionDetailDialog(
                promotion: detail,
                canManage: canManage,
                onAction: (next) => _handleAction(session, detail, next),
              ),
            );
          case Error(failure: final f):
            _showSnack(f.message);
        }
      case PromotionCardAction.edit:
        if (!canManage || !summary.isEditable) return;
        final detailResult = await controller.loadDetail(summary.id);
        if (!mounted) return;
        switch (detailResult) {
          case Success(value: final detail):
            if (!detail.isEditable) {
              _showSnack(context.l10n.errPromotionArchived);
              return;
            }
            final saved = await _showScopedDialog<PromotionDetail>(
              session: session,
              permission: 'PROMOTION_MANAGE',
              child: PromotionFormDialog(
                initial: detail,
                onCreate: controller.create,
                onUpdate: controller.update,
                onReloadLatest: controller.loadDetail,
              ),
            );
            if (saved != null && mounted) {
              _showSnack(context.l10n.promotionSaveSuccess);
            }
          case Error(failure: final f):
            _showSnack(f.message);
        }
      case PromotionCardAction.pause:
        await _changeStatus(session, summary, PromotionStatus.paused);
      case PromotionCardAction.activate:
        await _changeStatus(session, summary, PromotionStatus.active);
      case PromotionCardAction.archive:
        await _changeStatus(session, summary, PromotionStatus.archived);
    }
  }

  Future<void> _changeStatus(
    AppSession session,
    PromotionSummary summary,
    PromotionStatus targetStatus,
  ) async {
    if (!AccessPolicy.canPromotions(session, 'PROMOTION_MANAGE')) return;
    final confirmed = await confirmPromotionStatusChange(
      context,
      promotion: summary,
      targetStatus: targetStatus,
    );
    if (!confirmed || !mounted) return;

    final controller = ref.read(promotionListControllerProvider);
    final result = await controller.changeStatus(
      summary.id,
      ChangePromotionStatusInput(
        expectedVersion: summary.version,
        status: targetStatus,
      ),
    );
    if (!mounted) return;
    switch (result) {
      case Success():
        _showSnack(context.l10n.promotionStatusUpdateSuccess);
      case Error(failure: final f):
        _showSnack(f.message);
    }
  }

  Future<void> _pickActiveOnDate() async {
    final controller = ref.read(promotionListControllerProvider);
    final initial =
        (controller.query.activeOnDate ?? ReportDate.today()).toDateTime();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    controller.setActiveOnDateFilter(ReportDate.fromDateTime(picked));
  }

  List<Widget> _buildFilterControls() {
    final l10n = context.l10n;
    final controller = ref.read(promotionListControllerProvider);
    final query = controller.query;
    return [
      SectionHeader(
        l10n.promotionFilterStatus,
        size: SectionHeaderSize.label,
        padding: EdgeInsets.zero,
      ),
      Wrap(
        spacing: AppSpacing.xs,
        runSpacing: AppSpacing.xs,
        children: [
          ChoiceChip(
            label: Text(l10n.promotionFilterAll),
            selected: query.status == null,
            onSelected: (_) => controller.setStatusFilter(null),
          ),
          for (final status in PromotionStatus.values)
            ChoiceChip(
              label: Text(promotionStatusLabel(l10n, status)),
              selected: query.status == status,
              onSelected: (_) => controller.setStatusFilter(status),
            ),
        ],
      ),
      SectionHeader(
        l10n.promotionFilterDiscountType,
        size: SectionHeaderSize.label,
        padding: EdgeInsets.zero,
      ),
      Wrap(
        spacing: AppSpacing.xs,
        runSpacing: AppSpacing.xs,
        children: [
          ChoiceChip(
            label: Text(l10n.promotionFilterAll),
            selected: query.discountType == null,
            onSelected: (_) => controller.setDiscountTypeFilter(null),
          ),
          for (final type in DiscountType.values)
            ChoiceChip(
              label: Text(discountTypeLabel(l10n, type)),
              selected: query.discountType == type,
              onSelected: (_) => controller.setDiscountTypeFilter(type),
            ),
        ],
      ),
      SectionHeader(
        l10n.promotionFilterActiveOnDate,
        size: SectionHeaderSize.label,
        padding: EdgeInsets.zero,
      ),
      Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _pickActiveOnDate,
              icon: const Icon(Icons.event_outlined, size: 18),
              label: Text(
                query.activeOnDate == null
                    ? l10n.promotionFilterAnyDate
                    : query.activeOnDate!.toDisplayString(),
              ),
            ),
          ),
          if (query.activeOnDate != null) ...[
            const SizedBox(width: AppSpacing.xs),
            IconButton(
              tooltip: l10n.commonClearFilter,
              onPressed: () => controller.setActiveOnDateFilter(null),
              icon: const Icon(Icons.close),
            ),
          ],
        ],
      ),
      SectionHeader(
        l10n.promotionFilterSortBy,
        size: SectionHeaderSize.label,
        padding: EdgeInsets.zero,
      ),
      DropdownButtonFormField<PromotionSortBy>(
        value: query.sortBy,
        isExpanded: true,
        items: [
          for (final sortBy in PromotionSortBy.values)
            DropdownMenuItem(
              value: sortBy,
              child: Text(promotionSortByLabel(l10n, sortBy)),
            ),
        ],
        onChanged: (value) {
          if (value != null) controller.setSort(value, query.direction);
        },
      ),
      SegmentedButton<PromotionSortDirection>(
        segments: [
          ButtonSegment(
            value: PromotionSortDirection.desc,
            label: Text(l10n.promotionSortDesc),
            icon: const Icon(Icons.arrow_downward, size: 16),
          ),
          ButtonSegment(
            value: PromotionSortDirection.asc,
            label: Text(l10n.promotionSortAsc),
            icon: const Icon(Icons.arrow_upward, size: 16),
          ),
        ],
        selected: {query.direction},
        onSelectionChanged: (selected) =>
            controller.setSort(query.sortBy, selected.first),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canPromotions(session, 'PROMOTION_VIEW')) {
      return Center(
        child: EmptyState(
          icon: Icons.lock_outline,
          message: l10n.promotionNoViewPermission,
        ),
      );
    }

    final controller = ref.watch(promotionListControllerProvider);
    final canManage = AccessPolicy.canPromotions(session, 'PROMOTION_MANAGE');
    final gutter = AppSpacing.pageGutter(MediaQuery.sizeOf(context).width);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canManage
          ? FloatingActionButton(
              key: const ValueKey('promotion-create-fab'),
              tooltip: l10n.promotionCreateTooltip,
              onPressed: controller.submitting
                  ? null
                  : () => _openCreate(session!),
              child: const Icon(Icons.add),
            )
          : null,
      body: Column(
        children: [
          LoadingStrip(loading: controller.loading || controller.submitting),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.refresh,
              child: CustomScrollView(
                key: const PageStorageKey('promotion-management-list'),
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      gutter,
                      AppSpacing.md,
                      gutter,
                      AppSpacing.sm,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: SearchFilterRow(
                        search: AppSearchField(
                          fieldKey: const ValueKey('promotion-search-field'),
                          controller: _searchController,
                          hintText: l10n.promotionSearchHint,
                          maxLength: 100,
                          debounce: AppDurations.normal,
                          onChanged: controller.setSearchQuery,
                        ),
                        filter: FilterPanelButton(
                          listenable: controller,
                          title: l10n.promotionFilterTitle,
                          activeCount: () => controller.query.activeFilterCount,
                          filters: _buildFilterControls,
                          onClear: controller.clearFilters,
                          onRefresh: controller.refresh,
                        ),
                      ),
                    ),
                  ),
                  if (controller.failure != null && controller.items.isNotEmpty)
                    SliverPadding(
                      padding: EdgeInsets.symmetric(
                        horizontal: gutter,
                        vertical: AppSpacing.xs,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: ErrorBanner(
                          message: controller.failure!.message,
                          actions: [RetryButton(onPressed: controller.refresh)],
                        ),
                      ),
                    ),
                  if (!controller.initialized && controller.loading)
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: gutter),
                      sliver: const SliverToBoxAdapter(
                        child: ListSkeleton(height: 148, minColumnWidth: 320),
                      ),
                    )
                  else if (controller.failure != null &&
                      controller.items.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: ErrorState(
                        message: controller.failure!.message,
                        onRetry: controller.loadInitial,
                      ),
                    )
                  else if (controller.items.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyState(
                        icon: Icons.local_offer_outlined,
                        message: controller.hasFilters
                            ? l10n.promotionEmptyFilteredTitle
                            : l10n.promotionEmptyTitle,
                        hint: controller.hasFilters
                            ? l10n.promotionEmptyFilteredHint
                            : l10n.promotionEmptyHint,
                        action: controller.hasFilters
                            ? TextButton(
                                onPressed: () {
                                  _searchController.clear();
                                  controller.clearAllFiltersAndSearch();
                                },
                                child: Text(l10n.commonClearFilter),
                              )
                            : canManage
                            ? FilledButton.icon(
                                onPressed: () => _openCreate(session!),
                                icon: const Icon(Icons.add),
                                label: Text(l10n.promotionCreateTitle),
                              )
                            : null,
                      ),
                    )
                  else ...[
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        gutter,
                        AppSpacing.xs,
                        gutter,
                        AppSpacing.sm,
                      ),
                      sliver: ResponsiveSliverColumns(
                        minColumnWidth: 320,
                        maxColumns: 3,
                        spacing: AppSpacing.md,
                        itemCount: controller.items.length,
                        itemBuilder: (context, index) {
                          final item = controller.items[index];
                          return PromotionCard(
                            key: ValueKey('promotion-card-${item.id}'),
                            promotion: item,
                            canManage: canManage,
                            onTap: () => _handleAction(
                              session!,
                              item,
                              PromotionCardAction.detail,
                            ),
                            onAction: (action) =>
                                _handleAction(session!, item, action),
                          );
                        },
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(gutter, 0, gutter, 88),
                      sliver: SliverToBoxAdapter(
                        child: EndlessListFooter(
                          hasMore: controller.hasMore,
                          endLabel: l10n.promotionEndOfList(
                            controller.totalElements,
                          ),
                          failureMessage: controller.loadMoreFailure?.message,
                          onLoadMore: controller.loadMore,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
