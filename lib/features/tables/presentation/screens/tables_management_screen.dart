import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/app_search_field.dart';
import '../../../../core/ui/widgets/filter_panel_button.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/table_entities.dart';
import '../widgets/table_dialogs.dart';
import '../widgets/table_area_picker.dart';
import '../widgets/table_area_form.dart';
import '../widgets/restaurant_table_form.dart';
import '../widgets/table_details.dart';
import '../widgets/table_navigation.dart';
import '../../../../app/theme/app_tokens.dart';

class TablesManagementScreen extends ConsumerWidget {
  const TablesManagementScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canTables(session, 'TABLE_VIEW')) {
      return Center(child: Text(context.l10n.tableNoViewPermission));
    }
    return const DefaultTabController(length: 2, child: _Workspace());
  }
}

/// Tabs, lists and the "+" button, which adds a table or an area depending on
/// the open tab. The screen title lives in the app bar, so no heading here.
class _Workspace extends ConsumerWidget {
  const _Workspace();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final tabs = DefaultTabController.of(context);
    final canCreate = AccessPolicy.canTables(
      ref.watch(currentSessionProvider),
      'TABLE_CREATE',
    );
    return Scaffold(
      floatingActionButton: !canCreate
          ? null
          : ListenableBuilder(
              listenable: tabs,
              builder: (context, _) => tabs.index == 0
                  ? FloatingActionButton(
                      key: const ValueKey('tables-create-action'),
                      heroTag: 'tables-create-action',
                      tooltip: l10n.tableAddTable,
                      onPressed: () => _createTable(context, ref),
                      child: const Icon(Icons.add),
                    )
                  : FloatingActionButton(
                      key: const ValueKey('areas-create-action'),
                      heroTag: 'areas-create-action',
                      tooltip: l10n.tableAddArea,
                      onPressed: () => _createArea(context, ref),
                      child: const Icon(Icons.add),
                    ),
            ),
      body: Column(
        children: [
          TabBar(
            tabs: [
              Tab(
                icon: const Icon(Icons.table_restaurant_outlined),
                text: l10n.tableTabTables,
              ),
              Tab(
                icon: const Icon(Icons.layers_outlined),
                text: l10n.tableTabAreas,
              ),
            ],
          ),
          const Expanded(
            child: TabBarView(children: [_TablesTab(), _AreasTab()]),
          ),
        ],
      ),
    );
  }
}

Future<void> _createTable(BuildContext context, WidgetRef ref) =>
    showTableDialog(
      context,
      ref,
      permission: 'TABLE_CREATE',
      child: const RestaurantTableForm(),
    );

Future<void> _createArea(BuildContext context, WidgetRef ref) =>
    showTableDialog(
      context,
      ref,
      permission: 'TABLE_CREATE',
      child: const TableAreaForm(),
    );

/// Opens the whole history of table sessions, from the app bar.
///
/// Labelled at normal text sizes; an icon with a tooltip once the text is
/// large enough that the label would crowd the title.
class TablesHistoryAction extends ConsumerWidget {
  const TablesHistoryAction({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (!AccessPolicy.canTables(
      ref.watch(currentSessionProvider),
      'TABLE_VIEW',
    )) {
      return const SizedBox.shrink();
    }
    void open() => showTableDialog(
      context,
      ref,
      permission: 'TABLE_VIEW',
      child: const TableSessionHistory(tableId: ''),
    );
    if (MediaQuery.textScalerOf(context).scale(14) >= 21) {
      return IconButton(
        tooltip: l10n.tableSessionHistoryShort,
        onPressed: open,
        icon: const Icon(Icons.history),
      );
    }
    return TextButton.icon(
      onPressed: open,
      icon: const Icon(Icons.history),
      label: Text(l10n.tableSessionHistoryShort),
    );
  }
}

/// Search and filter scroll away with the list and float back on a small
/// scroll up, so a short phone keeps its height for the tables.
class _ListHeader extends StatelessWidget {
  const _ListHeader({required this.search, required this.filter});
  final Widget search, filter;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Theme.of(context).scaffoldBackgroundColor,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: SearchFilterRow(search: search, filter: filter),
    ),
  );
}

/// Room under the last row so the "+" button never covers it.
const _fabClearance = 88.0;

class _TablesTab extends ConsumerStatefulWidget {
  const _TablesTab();
  @override
  ConsumerState<_TablesTab> createState() => _TablesTabState();
}

class _TablesTabState extends ConsumerState<_TablesTab> {
  late final _search = TextEditingController(
    text: ref.read(restaurantTableControllerProvider).query.q,
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _clearAll() {
    final c = ref.read(restaurantTableControllerProvider);
    _search.clear();
    c.selectedArea = null;
    c.setQuery(
      c.query.copyWith(
        q: '',
        areaId: () => null,
        status: () => null,
        occupied: () => null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = ref.watch(restaurantTableControllerProvider);
    final filtered =
        c.query.q.isNotEmpty ||
        c.query.areaId != null ||
        c.query.status != null ||
        c.query.occupied != null;
    return RefreshIndicator(
      onRefresh: c.load,
      child: CustomScrollView(
        key: const PageStorageKey('tables-list'),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFloatingHeader(
            child: _ListHeader(
              search: AppSearchField(
                controller: _search,
                hintText: l10n.tableSearchHint,
                onChanged: c.search,
              ),
              filter: FilterPanelButton(
                listenable: c,
                title: l10n.tableFilterTitle,
                onRefresh: c.load,
                activeCount: () => [
                  c.query.areaId,
                  c.query.status,
                  c.query.occupied,
                ].where((value) => value != null).length,
                onClear: () {
                  c.filterArea(null);
                  c.setQuery(
                    c.query.copyWith(status: () => null, occupied: () => null),
                  );
                },
                filters: () => [
                  OutlinedButton.icon(
                    onPressed: () async {
                      final result = await pickTableArea(
                        context,
                        ref,
                        activeOnly: false,
                      );
                      if (context.mounted && result != null) {
                        c.filterArea(result.area);
                      }
                    },
                    icon: const Icon(Icons.layers_outlined),
                    label: Text(
                      c.selectedArea?.name ?? l10n.tableAllAreas,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  DropdownButtonFormField<bool?>(
                    key: ValueKey(('table-occupied', c.query.occupied)),
                    isExpanded: true,
                    value: c.query.occupied,
                    decoration: tableField(l10n.tableServiceStatusLabel),
                    items: [
                      DropdownMenuItem(value: null, child: Text(l10n.tableAll)),
                      DropdownMenuItem(
                        value: true,
                        child: Text(l10n.tableOccupied),
                      ),
                      DropdownMenuItem(
                        value: false,
                        child: Text(l10n.tableEmpty),
                      ),
                    ],
                    onChanged: (v) =>
                        c.setQuery(c.query.copyWith(occupied: () => v)),
                  ),
                  DropdownButtonFormField<TableStatus?>(
                    key: ValueKey(('table-status', c.query.status)),
                    isExpanded: true,
                    value: c.query.status,
                    decoration: tableField(l10n.tableStatusFilterLabel),
                    items: [
                      DropdownMenuItem(value: null, child: Text(l10n.tableAll)),
                      DropdownMenuItem(
                        value: TableStatus.available,
                        child: Text(l10n.tableStatusActiveShort),
                      ),
                      DropdownMenuItem(
                        value: TableStatus.inactive,
                        child: Text(l10n.settingsStatusInactive),
                      ),
                    ],
                    onChanged: (v) =>
                        c.setQuery(c.query.copyWith(status: () => v)),
                  ),
                  DropdownButtonFormField<String>(
                    key: ValueKey(('table-sort', c.query.sortBy)),
                    isExpanded: true,
                    value: c.query.sortBy,
                    decoration: tableField(l10n.tableSortByLabel),
                    items: [
                      for (final e in {
                        'displayOrder': l10n.tableSortDisplayOrder,
                        'name': l10n.tableNameLabel,
                        'code': l10n.tableCodeLabel,
                        'capacity': l10n.tableCapacityLabel,
                        'createdAt': l10n.tableSortCreatedAt,
                        'updatedAt': l10n.settingsTransferUpdatedLabel,
                      }.entries)
                        DropdownMenuItem(value: e.key, child: Text(e.value)),
                    ],
                    onChanged: (v) => c.setQuery(c.query.copyWith(sortBy: v)),
                  ),
                  DropdownButtonFormField<String>(
                    key: ValueKey(('table-direction', c.query.direction)),
                    isExpanded: true,
                    value: c.query.direction,
                    decoration: tableField(l10n.tableSortDisplayOrder),
                    items: [
                      DropdownMenuItem(
                        value: 'asc',
                        child: Text(l10n.tableSortDirectionAsc),
                      ),
                      DropdownMenuItem(
                        value: 'desc',
                        child: Text(l10n.tableSortDirectionDesc),
                      ),
                    ],
                    onChanged: (v) =>
                        c.setQuery(c.query.copyWith(direction: v)),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              _fabClearance,
            ),
            sliver: SliverList.list(
              children: [
                LoadingStrip(loading: c.loading),
                TableFailurePanel(failure: c.failure, onReload: c.load),
                if (c.loading && !c.hasLoaded)
                  const ListSkeleton(
                    minColumnWidth: 150,
                    maxColumns: 5,
                    height: 132,
                  ),
                if (c.hasLoaded && c.rows.isEmpty)
                  filtered
                      ? EmptyState(
                          icon: Icons.search_off,
                          message: c.query.q.isEmpty
                              ? l10n.tableEmptyFilter
                              : l10n.tableEmptySearch(c.query.q),
                          hint: l10n.tableEmptySearchHint,
                          action: OutlinedButton(
                            onPressed: _clearAll,
                            child: Text(l10n.tableClearSearchAndFilter),
                          ),
                        )
                      : EmptyState(
                          icon: Icons.table_restaurant_outlined,
                          message: l10n.tableEmptyList,
                          hint: l10n.tableEmptyListHint,
                          action: c.can('TABLE_CREATE')
                              ? FilledButton.icon(
                                  onPressed: () => _createTable(context, ref),
                                  icon: const Icon(Icons.add),
                                  label: Text(l10n.tableAddTable),
                                )
                              : null,
                        ),
                ResponsiveColumns(
                  maxColumns: 5,
                  minColumnWidth: 150,
                  spacing: AppSpacing.md,
                  children: [
                    for (final t in c.rows)
                      _TableCard(key: ValueKey(t.id), table: t),
                  ],
                ),
                if (c.rows.isNotEmpty)
                  EndlessListFooter(
                    hasMore: c.hasMore,
                    failureMessage: c.endless.failure?.message,
                    endLabel: l10n.tableFooterAllShown(c.totalElements),
                    onLoadMore: c.loadMore,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// How a table reads at a glance: a word and an icon, not only the colour of
/// the strip on top.
(String, AppTone, IconData) tableServiceState(
  RestaurantTable table, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  final session = table.currentSession;
  if (table.status == TableStatus.inactive) {
    return (
      t.settingsStatusInactive,
      AppTone.neutral,
      Icons.pause_circle_outline,
    );
  }
  if (table.occupied) {
    return (
      session == null
          ? t.tableOccupied
          : t.tableOccupiedWithGuests(session.guestCount),
      AppTone.warning,
      Icons.groups_outlined,
    );
  }
  return (t.tableEmpty, AppTone.success, Icons.check_circle_outline);
}

class _TableCard extends ConsumerWidget {
  const _TableCard({super.key, required this.table});
  final RestaurantTable table;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final (label, tone, icon) = tableServiceState(table, l10n);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: InkWell(
        onTap: () => tableAction(context, ref, 'detail', table),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ColoredBox(
              color: context.tone(tone).foreground,
              child: const SizedBox(height: 4),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.xs,
                AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.xs),
                          child: Text(
                            table.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      TableActionMenu(table: table),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: Text(
                      '${table.code} · ${table.area?.name ?? l10n.tableUnassignedArea}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: muted,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Icon(
                        Icons.event_seat_outlined,
                        size: 16,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Flexible(
                        child: Text(
                          l10n.tableCardCapacity(table.capacity),
                          style: muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: StatusBadge(
                      label: label,
                      tone: tone,
                      icon: icon,
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AreasTab extends ConsumerStatefulWidget {
  const _AreasTab();
  @override
  ConsumerState<_AreasTab> createState() => _AreasTabState();
}

class _AreasTabState extends ConsumerState<_AreasTab> {
  final _opening = <String>{};
  late final _search = TextEditingController(
    text: ref.read(tableAreaControllerProvider).query.q,
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _run(String action, TableArea area) async {
    setState(() => _opening.add(area.id));
    try {
      await areaAction(context, ref, action, area);
    } finally {
      if (mounted) setState(() => _opening.remove(area.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = ref.watch(tableAreaControllerProvider);
    final filtered = c.query.q.isNotEmpty || c.query.active != null;
    return RefreshIndicator(
      onRefresh: c.load,
      child: CustomScrollView(
        key: const PageStorageKey('areas-list'),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFloatingHeader(
            child: _ListHeader(
              search: AppSearchField(
                controller: _search,
                hintText: l10n.tableSearchAreaHint,
                onChanged: c.search,
              ),
              filter: FilterPanelButton(
                listenable: c,
                title: l10n.tableAreaFilterTitle,
                onRefresh: c.load,
                activeCount: () => c.query.active == null ? 0 : 1,
                onClear: () => c.setQuery(c.query.copyWith(active: () => null)),
                filters: () => [
                  DropdownButtonFormField<bool?>(
                    key: ValueKey(('area-active', c.query.active)),
                    isExpanded: true,
                    value: c.query.active,
                    decoration: tableField(l10n.settingsRestaurantStatus),
                    items: [
                      DropdownMenuItem(value: null, child: Text(l10n.tableAll)),
                      DropdownMenuItem(
                        value: true,
                        child: Text(l10n.tableStatusActiveShort),
                      ),
                      DropdownMenuItem(
                        value: false,
                        child: Text(l10n.settingsStatusInactive),
                      ),
                    ],
                    onChanged: (v) =>
                        c.setQuery(c.query.copyWith(active: () => v)),
                  ),
                  DropdownButtonFormField<String>(
                    key: ValueKey(('area-sort', c.query.sortBy)),
                    isExpanded: true,
                    value: c.query.sortBy,
                    decoration: tableField(l10n.tableSortByLabel),
                    items: [
                      for (final e in {
                        'displayOrder': l10n.tableSortDisplayOrder,
                        'name': l10n.tableAreaName,
                        'createdAt': l10n.tableSortCreatedAt,
                        'updatedAt': l10n.settingsTransferUpdatedLabel,
                      }.entries)
                        DropdownMenuItem(value: e.key, child: Text(e.value)),
                    ],
                    onChanged: (v) => c.setQuery(c.query.copyWith(sortBy: v)),
                  ),
                  DropdownButtonFormField<String>(
                    key: ValueKey(('area-direction', c.query.direction)),
                    isExpanded: true,
                    value: c.query.direction,
                    decoration: tableField(l10n.tableSortDisplayOrder),
                    items: [
                      DropdownMenuItem(
                        value: 'asc',
                        child: Text(l10n.tableSortDirectionAsc),
                      ),
                      DropdownMenuItem(
                        value: 'desc',
                        child: Text(l10n.tableSortDirectionDesc),
                      ),
                    ],
                    onChanged: (v) =>
                        c.setQuery(c.query.copyWith(direction: v)),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              _fabClearance,
            ),
            sliver: SliverList.list(
              children: [
                LoadingStrip(loading: c.loading),
                TableFailurePanel(failure: c.failure, onReload: c.load),
                if (c.loading && !c.hasLoaded) const ListSkeleton(height: 80),
                if (c.hasLoaded && c.rows.isEmpty)
                  filtered
                      ? EmptyState(
                          icon: Icons.search_off,
                          message: c.query.q.isEmpty
                              ? l10n.tableAreaEmptyFilter
                              : l10n.tableAreaEmptySearch(c.query.q),
                          hint: l10n.tableAreaEmptySearchHint,
                          action: OutlinedButton(
                            onPressed: () {
                              _search.clear();
                              c.setQuery(
                                c.query.copyWith(q: '', active: () => null),
                              );
                            },
                            child: Text(l10n.tableClearSearchAndFilter),
                          ),
                        )
                      : EmptyState(
                          icon: Icons.layers_outlined,
                          message: l10n.tableAreaEmptyList,
                          hint: l10n.tableAreaEmptyListHint,
                          action: c.can('TABLE_CREATE')
                              ? FilledButton.icon(
                                  onPressed: () => _createArea(context, ref),
                                  icon: const Icon(Icons.add),
                                  label: Text(l10n.tableAddArea),
                                )
                              : null,
                        ),
                if (c.rows.isNotEmpty)
                  // One compact list instead of a card per area.
                  Card(
                    margin: EdgeInsets.zero,
                    elevation: 0,
                    clipBehavior: Clip.antiAlias,
                    color: Theme.of(context).colorScheme.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.mdAll,
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                    ),
                    child: Column(
                      children: [
                        for (final (index, a) in c.rows.indexed) ...[
                          if (index > 0) const Divider(height: 1),
                          _AreaRow(
                            key: ValueKey(a.id),
                            area: a,
                            busy:
                                _opening.contains(a.id) ||
                                c.pending('area:${a.id}'),
                            canUpdate: c.can('TABLE_UPDATE'),
                            onAction: (action) => _run(action, a),
                          ),
                        ],
                      ],
                    ),
                  ),
                if (c.rows.isNotEmpty)
                  EndlessListFooter(
                    hasMore: c.hasMore,
                    failureMessage: c.endless.failure?.message,
                    endLabel: l10n.tableAreaFooterAllShown(c.totalElements),
                    onLoadMore: c.loadMore,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AreaRow extends StatelessWidget {
  const _AreaRow({
    super.key,
    required this.area,
    required this.busy,
    required this.canUpdate,
    required this.onAction,
  });
  final TableArea area;
  final bool busy, canUpdate;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final danger = TextStyle(color: colors.error);
    return InkWell(
      onTap: busy ? null : () => onAction('detail'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.xs,
          AppSpacing.sm,
        ),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: SizedBox.square(
                dimension: 40,
                child: Icon(
                  Icons.layers_outlined,
                  size: 22,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    area.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (area.description != null)
                    Text(
                      area.description!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: muted,
                    ),
                  Text(
                    l10n.tableAreaDisplayOrderPrefix(area.displayOrder),
                    style: muted,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  StatusBadge(
                    label: area.active
                        ? l10n.settingsStatusActive
                        : l10n.settingsStatusInactive,
                    tone: area.active ? AppTone.success : AppTone.neutral,
                    icon: area.active
                        ? Icons.check_circle_outline
                        : Icons.pause_circle_outline,
                  ),
                ],
              ),
            ),
            PopupMenuButton<String>(
              tooltip: l10n.tableActionsFor(area.name),
              enabled: !busy,
              onSelected: onAction,
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: 'detail',
                  child: Text(l10n.tableDetailShort),
                ),
                if (canUpdate) ...[
                  PopupMenuItem(value: 'edit', child: Text(l10n.commonEdit)),
                  PopupMenuItem(
                    value: 'status',
                    child: Text(
                      area.active
                          ? l10n.tableDisableAreaAction
                          : l10n.tableEnableAreaAction,
                    ),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text(l10n.tableDeleteShort, style: danger),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
