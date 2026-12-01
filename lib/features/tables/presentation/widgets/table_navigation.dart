import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/table_entities.dart';
import 'table_dialogs.dart';
import 'table_actions.dart';
import 'table_area_form.dart';
import 'restaurant_table_form.dart';
import 'table_session_form.dart';
import 'table_details.dart';

Future<void> tableAction(
  BuildContext context,
  WidgetRef ref,
  String action,
  RestaurantTable row,
) async {
  if (action == 'history') {
    await showTableDialog(
      context,
      ref,
      permission: 'TABLE_VIEW',
      child: TableSessionHistory(tableId: row.id),
    );
    return;
  }
  if (action == 'detail') {
    await showTableDialog(
      context,
      ref,
      permission: 'TABLE_VIEW',
      child: TableDetails(id: row.id),
    );
    return;
  }
  if (action == 'qr') {
    await showTableDialog(
      context,
      ref,
      permission: 'TABLE_UPDATE',
      child: TableQrDialog(id: row.id, code: row.code),
    );
    return;
  }
  final c = ref.read(restaurantTableControllerProvider);
  final result = await c.getDetail(row.id);
  if (!context.mounted) return;
  if (result case Error(failure: final f)) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(f.message)));
    return;
  }
  final b = (result as Success<RestaurantTable>).value;
  final l10n = context.l10n;
  final permission = action == 'open' ? 'TABLE_OPEN' : 'TABLE_UPDATE';
  final Widget child = switch (action) {
    'edit' => RestaurantTableForm(initial: b),
    'area' => TableAreaAssignment(initial: b),
    'open' => TableSessionForm(table: b),
    'delete' => TableConfirmation<RestaurantTable>(
      title: l10n.tableDeleteConfirmTitle,
      permission: permission,
      initial: b,
      describe: (v) => l10n.tableDeleteConfirmBody(v.code, v.name),
      reload: () => c.getDetail(b.id),
      submit: (v) async {
        final r = await c.delete(v);
        return switch (r) {
          Success() => const Success(null),
          Error(failure: final f) => Error(f),
        };
      },
    ),
    _ => TableConfirmation<RestaurantTable>(
      title: b.status == TableStatus.available
          ? l10n.tableDisableTitle
          : l10n.tableEnableTitle,
      permission: permission,
      initial: b,
      describe: (v) => l10n.tableToggleStatusBody(
        v.code,
        b.status == TableStatus.available
            ? l10n.tableStatusInactiveLower
            : l10n.tableStatusActiveLower,
      ),
      reload: () => c.getDetail(b.id),
      submit: (v) => c.setStatus(
        v,
        b.status == TableStatus.available
            ? TableStatus.inactive
            : TableStatus.available,
      ),
    ),
  };
  await showTableDialog(context, ref, permission: permission, child: child);
}

Future<void> areaAction(
  BuildContext context,
  WidgetRef ref,
  String action,
  TableArea row,
) async {
  final c = ref.read(tableAreaControllerProvider);
  final result = await c.getDetail(row.id);
  if (!context.mounted) return;
  if (result case Error(failure: final f)) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(f.message)));
    return;
  }
  final b = (result as Success<TableArea>).value;
  final l10n = context.l10n;
  final permission = action == 'detail' ? 'TABLE_VIEW' : 'TABLE_UPDATE';
  final Widget child = switch (action) {
    'detail' => TableFormLayout(
      title: b.name,
      busy: false,
      onSubmit: null,
      showSubmit: false,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusBadge(
            label: b.active
                ? l10n.settingsStatusActive
                : l10n.settingsStatusInactive,
            tone: b.active ? AppTone.success : AppTone.neutral,
            icon: b.active
                ? Icons.check_circle_outline
                : Icons.pause_circle_outline,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(b.description ?? l10n.tableNoDescription),
        const SizedBox(height: AppSpacing.sm),
        TableInfoRow(
          icon: Icons.format_list_numbered,
          label: l10n.tableDisplayOrder,
          value: '${b.displayOrder}',
        ),
        TableInfoRow(
          icon: Icons.event_outlined,
          label: l10n.tableCreatedLabel,
          value: tableDate(b.createdAt),
        ),
        TableInfoRow(
          icon: Icons.update,
          label: l10n.settingsTransferUpdatedLabel,
          value: tableDate(b.updatedAt),
        ),
      ],
    ),
    'edit' => TableAreaForm(initial: b),
    'delete' => TableConfirmation<TableArea>(
      title: l10n.tableDeleteAreaTitle,
      permission: permission,
      initial: b,
      describe: (v) => l10n.tableDeleteAreaBody(v.name),
      reload: () => c.getDetail(b.id),
      submit: (v) async {
        final r = await c.delete(v);
        return switch (r) {
          Success() => const Success(null),
          Error(failure: final f) => Error(f),
        };
      },
    ),
    _ => TableConfirmation<TableArea>(
      title: b.active ? l10n.tableDisableAreaTitle : l10n.tableEnableAreaTitle,
      permission: permission,
      initial: b,
      describe: (v) => b.active
          ? l10n.tableDisableAreaBody(v.name)
          : l10n.tableEnableAreaBody(v.name),
      reload: () => c.getDetail(b.id),
      submit: (v) => c.setStatus(v, !b.active),
    ),
  };
  await showTableDialog(context, ref, permission: permission, child: child);
}

/// The table's "⋮": a sheet with the actions grouped by what they are for,
/// serving first and deleting last, instead of a popup over the card.
class TableActionMenu extends ConsumerStatefulWidget {
  const TableActionMenu({super.key, required this.table});
  final RestaurantTable table;
  @override
  ConsumerState<TableActionMenu> createState() => _TableActionMenuState();
}

class _TableActionMenuState extends ConsumerState<TableActionMenu> {
  bool _opening = false;

  Future<void> _open() async {
    final t = widget.table;
    final c = ref.read(restaurantTableControllerProvider);
    setState(() => _opening = true);
    try {
      final action = await showModalBottomSheet<String>(
        context: context,
        useSafeArea: true,
        showDragHandle: true,
        isScrollControlled: true,
        builder: (_) => _TableActionSheet(
          table: t,
          canOpen: c.can('TABLE_OPEN') && t.canOpen,
          canUpdate: c.can('TABLE_UPDATE'),
        ),
      );
      if (action != null && mounted) {
        await tableAction(context, ref, action, t);
      }
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.table;
    // One card per table: watch only this table's busy flag, not the whole
    // controller, so a change elsewhere does not rebuild every card's menu.
    final busy = ref.watch(
      restaurantTableControllerProvider.select(
        (c) => c.pending('table:${t.id}'),
      ),
    );
    // Viewers open details by tapping the table and history from there, so
    // a menu with nothing they can change is left out.
    final c = ref.read(restaurantTableControllerProvider);
    if (!c.can('TABLE_OPEN') && !c.can('TABLE_UPDATE')) {
      return const SizedBox.shrink();
    }
    return IconButton(
      tooltip: context.l10n.tableActionsFor(t.name),
      onPressed: _opening || busy ? null : _open,
      icon: const Icon(Icons.more_vert),
    );
  }
}

class _TableActionSheet extends StatelessWidget {
  const _TableActionSheet({
    required this.table,
    required this.canOpen,
    required this.canUpdate,
  });
  final RestaurantTable table;
  final bool canOpen, canUpdate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final t = table;
    final occupiedReason = l10n.tableOccupiedActionDisabled;
    Widget item(
      String value,
      IconData icon,
      String label, {
      bool enabled = true,
      bool danger = false,
    }) {
      final color = danger && enabled ? colors.error : null;
      return ListTile(
        enabled: enabled,
        leading: Icon(icon, color: color),
        title: Text(label, style: TextStyle(color: color)),
        subtitle: enabled ? null : Text(occupiedReason),
        onTap: () => Navigator.of(context).pop(value),
      );
    }

    Widget heading(String label) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xs,
      ),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(
          color: colors.onSurfaceVariant,
        ),
      ),
    );

    final available = t.status == TableStatus.available;
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      children: [
        ListTile(
          title: Text(
            t.name,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text(
            '${t.code} · ${t.area?.name ?? l10n.tableUnassignedArea} · '
            '${t.occupied ? l10n.tableOccupied : l10n.tableEmpty}',
          ),
        ),
        const Divider(height: 1),
        heading(l10n.tableSectionServing),
        if (canOpen)
          item('open', Icons.play_circle_outline, l10n.tableOpenSessionTitle),
        item('history', Icons.history, l10n.tableSessionHistoryShort),
        heading(l10n.tableSectionConfig),
        item('detail', Icons.info_outline, l10n.tableDetailTitle),
        if (canUpdate) ...[
          item('edit', Icons.edit_outlined, l10n.tableEditInfo),
          item(
            'area',
            Icons.layers_outlined,
            l10n.tableAssignOrClearArea,
            enabled: !t.occupied,
          ),
          item('qr', Icons.qr_code_2, l10n.tableManageQrShort),
          const Divider(),
          item(
            'status',
            available ? Icons.pause_circle_outline : Icons.play_arrow_outlined,
            available ? l10n.tableDisableAction : l10n.tableEnableAction,
            enabled: !t.occupied,
          ),
          item(
            'delete',
            Icons.delete_outline,
            l10n.tableDeleteAction,
            enabled: !t.occupied,
            danger: true,
          ),
        ],
      ],
    );
  }
}
