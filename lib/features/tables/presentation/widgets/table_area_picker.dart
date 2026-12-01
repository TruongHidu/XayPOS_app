import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/table_entities.dart';
import 'table_dialogs.dart';

class AreaSelection {
  const AreaSelection(this.area);
  final TableAreaSummary? area;
}

Future<AreaSelection?> pickTableArea(
  BuildContext context,
  WidgetRef ref, {
  required bool activeOnly,
}) => showTableDialog<AreaSelection>(
  context,
  ref,
  permission: 'TABLE_VIEW',
  child: TableAreaPicker(activeOnly: activeOnly),
);

class TableAreaPicker extends ConsumerWidget {
  const TableAreaPicker({super.key, required this.activeOnly});
  final bool activeOnly;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(tableAreaSelectorProvider(activeOnly));
    return TableFormLayout(
      title: l10n.tablePickAreaTitle,
      busy: false,
      onSubmit: null,
      showSubmit: false,
      children: [
        TextField(
          onChanged: c.search,
          decoration: tableField(l10n.tableSearchAreaHint),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, const AreaSelection(null)),
          child: Text(activeOnly ? l10n.tableNoArea : l10n.tableAllAreas),
        ),
        if (c.loading) const LinearProgressIndicator(),
        TableFailurePanel(failure: c.failure, onReload: c.load),
        if (c.hasLoaded && c.rows.isEmpty) Text(l10n.tableNoMatchingArea),
        for (final area in c.rows)
          ListTile(
            title: Text(area.name),
            subtitle: Text(
              area.active
                  ? l10n.settingsStatusActive
                  : l10n.settingsStatusInactive,
            ),
            onTap: () => Navigator.pop(
              context,
              AreaSelection(
                TableAreaSummary(
                  id: area.id,
                  name: area.name,
                  active: area.active,
                ),
              ),
            ),
          ),
        TablePagination(
          page: c.query.page,
          pages: c.totalPages,
          total: c.totalElements,
          onPage: c.setPage,
        ),
      ],
    );
  }
}

class TablePagination extends StatelessWidget {
  const TablePagination({
    super.key,
    required this.page,
    required this.pages,
    required this.total,
    required this.onPage,
  });
  final int page, pages, total;
  final ValueChanged<int> onPage;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        IconButton(
          tooltip: l10n.tablePrevPage,
          onPressed: page > 0 ? () => onPage(page - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Text(l10n.tablePageSummary(pages == 0 ? 0 : page + 1, pages, total)),
        IconButton(
          tooltip: l10n.tableNextPage,
          onPressed: page + 1 < pages ? () => onPage(page + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}
