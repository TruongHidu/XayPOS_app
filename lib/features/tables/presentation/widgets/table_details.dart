import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../../core/ui/widgets/qr_preview.dart';
import '../../domain/entities/table_entities.dart';
import '../controllers/table_controller.dart';
import 'table_dialogs.dart';
import 'table_actions.dart';
import 'table_area_picker.dart';
import 'table_navigation.dart';
import 'table_merge_dialog.dart';
import 'table_session_form.dart';
import 'table_transfer_dialog.dart';

class TableDetails extends ConsumerStatefulWidget {
  const TableDetails({super.key, required this.id});
  final String id;
  @override
  ConsumerState<TableDetails> createState() => _TableDetailsState();
}

class _TableDetailsState extends ConsumerState<TableDetails> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        ref.read(tableSessionControllerProvider(widget.id)).loadCurrent();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = ref.watch(tableDetailControllerProvider(widget.id)), t = c.value;
    final sessions = ref.watch(tableSessionControllerProvider(widget.id));
    final theme = Theme.of(context);
    return TableFormLayout(
      title: t == null ? l10n.tableDetailTitle : t.name,
      busy: false,
      onSubmit: null,
      showSubmit: false,
      children: [
        if (c.loading) const LinearProgressIndicator(),
        TableFailurePanel(failure: c.failure, onReload: c.load),
        if (t != null) ...[
          // The code apart from the title; the actions stay one tap away.
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.tableCodePrefix(t.code),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              TableActionMenu(table: t),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TableBadges(table: t),
          const SizedBox(height: AppSpacing.sm),
          TableInfoRow(
            icon: Icons.layers_outlined,
            label: l10n.tableAreaLabel,
            value: t.area?.name ?? l10n.tableUnassignedArea,
          ),
          TableInfoRow(
            icon: Icons.event_seat_outlined,
            label: l10n.tableCapacityLabel,
            value: l10n.tableCapacityPeople(t.capacity),
          ),
          TableInfoRow(
            icon: Icons.format_list_numbered,
            label: l10n.tableDisplayOrder,
            value: '${t.displayOrder}',
          ),
          TableInfoRow(
            icon: Icons.event_outlined,
            label: l10n.tableCreatedLabel,
            value: tableDate(t.createdAt),
          ),
          TableInfoRow(
            icon: Icons.update,
            label: l10n.settingsTransferUpdatedLabel,
            value: tableDate(t.updatedAt),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.tableCurrentSessionHeading,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (sessions.currentLoading) const LinearProgressIndicator(),
          TableFailurePanel(
            failure: sessions.currentFailure,
            onReload: sessions.loadCurrent,
          ),
          if (!sessions.currentLoading &&
              sessions.currentFailure == null &&
              sessions.current == null)
            Text(l10n.tableNoOpenSession),
          if (sessions.current != null)
            TableSessionCard(session: sessions.current!),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => showTableDialog(
                context,
                ref,
                permission: 'TABLE_VIEW',
                child: TableSessionHistory(tableId: widget.id),
              ),
              icon: const Icon(Icons.history),
              label: Text(l10n.tableViewSessionHistory),
            ),
          ),
        ],
      ],
    );
  }
}

/// Configured state and service state, each with a word and an icon.
class TableBadges extends StatelessWidget {
  const TableBadges({super.key, required this.table});
  final RestaurantTable table;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final available = table.status == TableStatus.available;
    final guests = table.currentSession?.guestCount;
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: [
        StatusBadge(
          label: available
              ? l10n.tableStatusActiveShort
              : l10n.settingsStatusInactive,
          tone: available ? AppTone.success : AppTone.neutral,
          icon: available
              ? Icons.check_circle_outline
              : Icons.pause_circle_outline,
        ),
        StatusBadge(
          label: table.occupied
              ? (guests == null
                    ? l10n.tableOccupied
                    : l10n.tableOccupiedWithGuests(guests))
              : l10n.tableEmpty,
          tone: table.occupied ? AppTone.warning : AppTone.info,
          icon: table.occupied
              ? Icons.groups_outlined
              : Icons.event_seat_outlined,
        ),
      ],
    );
  }
}

/// A label on the left and its value on the right, on a hairline.
class TableInfoRow extends StatelessWidget {
  const TableInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label, value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 40),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Row(
            children: [
              Icon(icon, size: 20, color: colors.onSurfaceVariant),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TableSessionCard extends ConsumerStatefulWidget {
  const TableSessionCard({super.key, required this.session});
  final TableSession session;
  @override
  ConsumerState<TableSessionCard> createState() => _TableSessionCardState();
}

class _TableSessionCardState extends ConsumerState<TableSessionCard> {
  bool _opening = false;
  Future<void> _action(String action) async {
    setState(() => _opening = true);
    try {
      final result = await ref
          .read(tableSessionControllerProvider(widget.session.tableId))
          .getDetail(widget.session.id);
      if (!mounted) return;
      if (result case Error(failure: final f)) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(f.message)));
        return;
      }
      final b = (result as Success<TableSession>).value;
      if (action == 'merge') {
        await showTableMergeDialog(
          context,
          ref,
          sessionId: b.id,
          tableId: b.tableId,
        );
        return;
      }
      if (action == 'transfer') {
        await showTableTransferDialog(context, ref, sessionId: b.id);
        return;
      }
      if (action == 'transferHistory') {
        await showTableDialog(
          context,
          ref,
          permission: 'TABLE_VIEW',
          child: TableTransferHistoryView(sessionId: b.id),
        );
        return;
      }
      await showTableDialog(
        context,
        ref,
        permission: action == 'detail'
            ? 'TABLE_VIEW'
            : action == 'cancel'
            ? 'TABLE_CLOSE'
            : 'TABLE_OPEN',
        child: action == 'detail'
            ? Builder(
                builder: (dialogContext) {
                  final l10n = dialogContext.l10n;
                  return TableFormLayout(
                    title: b.sessionCode,
                    busy: false,
                    onSubmit: null,
                    showSubmit: false,
                    children: [
                      ...sessionInfo(b, l10n),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (b.status == TableSessionStatus.open &&
                              ref
                                  .read(
                                    tableSessionControllerProvider(b.tableId),
                                  )
                                  .can('TABLE_MERGE'))
                            FilledButton.tonalIcon(
                              onPressed: () => showTableMergeDialog(
                                context,
                                ref,
                                sessionId: b.id,
                                tableId: b.tableId,
                              ),
                              icon: const Icon(Icons.link),
                              label: Text(l10n.tableMergeTitle),
                            ),
                          if (b.status == TableSessionStatus.open &&
                              ref
                                  .read(
                                    tableSessionControllerProvider(b.tableId),
                                  )
                                  .can('TABLE_TRANSFER'))
                            FilledButton.tonalIcon(
                              onPressed: () => showTableTransferDialog(
                                context,
                                ref,
                                sessionId: b.id,
                              ),
                              icon: const Icon(Icons.swap_horiz),
                              label: Text(l10n.tableTransfer),
                            ),
                          OutlinedButton.icon(
                            onPressed: () => showTableDialog(
                              context,
                              ref,
                              permission: 'TABLE_VIEW',
                              child: TableTransferHistoryView(sessionId: b.id),
                            ),
                            icon: const Icon(Icons.history),
                            label: Text(l10n.tableTransferHistory),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              )
            : TableSessionForm(session: b, cancel: action == 'cancel'),
      );
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = widget.session,
        c = ref.watch(tableSessionControllerProvider(s.tableId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...sessionInfo(s, l10n),
            Wrap(
              spacing: 8,
              children: [
                TextButton(
                  onPressed: _opening ? null : () => _action('detail'),
                  child: Text(l10n.tableSessionDetail),
                ),
                if (s.status == TableSessionStatus.open && c.can('TABLE_OPEN'))
                  TextButton(
                    onPressed: _opening || c.pending('session:${s.id}')
                        ? null
                        : () => _action('edit'),
                    child: Text(l10n.tableEditSession),
                  ),
                if (s.status == TableSessionStatus.open && c.can('TABLE_MERGE'))
                  TextButton.icon(
                    onPressed: _opening || c.pending('session:${s.id}')
                        ? null
                        : () => _action('merge'),
                    icon: const Icon(Icons.link),
                    label: Text(l10n.tableMergeTitle),
                  ),
                if (s.status == TableSessionStatus.open &&
                    c.can('TABLE_TRANSFER'))
                  TextButton.icon(
                    onPressed:
                        _opening ||
                            ref
                                .watch(tableEventsProvider)
                                .sessionTransferBlocked(s.id)
                        ? null
                        : () => _action('transfer'),
                    icon: const Icon(Icons.swap_horiz),
                    label: Text(l10n.tableTransfer),
                  ),
                TextButton(
                  onPressed: _opening ? null : () => _action('transferHistory'),
                  child: Text(l10n.tableTransferHistory),
                ),
                if (s.status == TableSessionStatus.open && c.can('TABLE_CLOSE'))
                  TextButton(
                    onPressed: _opening || c.pending('session:${s.id}')
                        ? null
                        : () => _action('cancel'),
                    child: Text(l10n.tableCancelMistakenOpen),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

List<Widget> sessionInfo(TableSession s, [AppLocalizations? l10n]) {
  final t = l10n ?? currentL10n;
  return [
    Text(
      s.isMerged ? s.effectiveTableLabel : '${s.tableCode} • ${s.tableName}',
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
    if (s.isMerged && s.tables.isNotEmpty)
      Text(
        t.tableMergeMergedWith(
          s.tables.map((e) => '${e.code} (${e.name})').join(', '),
        ),
      ),
    Text(s.sessionCode),
    Text(
      '${switch (s.status) {
        TableSessionStatus.open => t.tableSessionServing,
        TableSessionStatus.cancelled => t.orderLabelStatusCancelled,
        TableSessionStatus.closed => t.tableSessionClosed,
      }} • ${t.tableGuestsCount(s.guestCount)}',
    ),
    Text(t.tableOpenedAt(tableDate(s.openedAt))),
    if (s.note != null) Text(t.tableNotePrefix(s.note!)),
    if (s.closedAt != null) Text(t.tableClosedAt(tableDate(s.closedAt!))),
    if (s.cancelReason != null) Text(t.tableCancelReasonPrefix(s.cancelReason!)),
  ];
}

class TableSessionHistory extends ConsumerStatefulWidget {
  const TableSessionHistory({super.key, required this.tableId});
  final String tableId;
  @override
  ConsumerState<TableSessionHistory> createState() =>
      _TableSessionHistoryState();
}

class _TableSessionHistoryState extends ConsumerState<TableSessionHistory> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        ref.read(tableSessionControllerProvider(widget.tableId)).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = ref.watch(tableSessionControllerProvider(widget.tableId));
    return TableFormLayout(
      title: l10n.tableSessionHistoryTitle,
      busy: false,
      onSubmit: null,
      showSubmit: false,
      children: [
        DropdownButtonFormField<TableSessionStatus?>(
          isExpanded: true,
          value: c.query.sessionStatus,
          decoration: tableField(l10n.tableSessionStatusLabel),
          items: [
            DropdownMenuItem(value: null, child: Text(l10n.tableAll)),
            for (final s in TableSessionStatus.values)
              DropdownMenuItem(
                value: s,
                child: Text(switch (s) {
                  TableSessionStatus.open => l10n.tableSessionServing,
                  TableSessionStatus.cancelled =>
                    l10n.orderLabelStatusCancelled,
                  TableSessionStatus.closed => l10n.tableSessionClosed,
                }),
              ),
          ],
          onChanged: (v) =>
              c.setQuery(c.query.copyWith(sessionStatus: () => v)),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            TextButton(
              onPressed: () async {
                final range = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now().add(const Duration(days: 366)),
                );
                if (range != null && mounted) {
                  c.setQuery(
                    c.query.copyWith(
                      openedFrom: () => range.start,
                      openedTo: () => range.end
                          .add(const Duration(days: 1))
                          .subtract(const Duration(microseconds: 1)),
                    ),
                  );
                }
              },
              child: Text(
                c.query.openedFrom == null
                    ? l10n.tableFilterOpenDate
                    : '${tableDate(c.query.openedFrom!)} – ${tableDate(c.query.openedTo!)}',
              ),
            ),
            if (c.query.openedFrom != null)
              TextButton(
                onPressed: () => c.setQuery(
                  c.query.copyWith(
                    openedFrom: () => null,
                    openedTo: () => null,
                  ),
                ),
                child: Text(l10n.tableClearDateFilter),
              ),
            TextButton(
              onPressed: () => c.setQuery(
                c.query.copyWith(
                  direction: c.query.direction == 'desc' ? 'asc' : 'desc',
                ),
              ),
              child: Text(
                c.query.direction == 'desc'
                    ? l10n.tableNewestFirst
                    : l10n.tableOldestFirst,
              ),
            ),
            IconButton(
              tooltip: l10n.tableReloadHistory,
              onPressed: c.load,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        if (c.loading) const LinearProgressIndicator(),
        TableFailurePanel(failure: c.failure, onReload: c.load),
        if (c.hasLoaded && c.rows.isEmpty) Text(l10n.tableNoMatchingSession),
        for (final s in c.rows)
          TableSessionCard(key: ValueKey(s.id), session: s),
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

class TableQrDialog extends ConsumerWidget {
  const TableQrDialog({super.key, required this.id, this.code});
  final String id;

  /// Table code, used to name saved files when the server's name is hidden.
  final String? code;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(tableQrControllerProvider(id)), q = c.value;
    TableQrFileKey key(QrPicture picture, String token) =>
        (id: id, token: token, code: code, picture: picture);
    return TableFormLayout(
      title: l10n.tableQrManageTitle,
      busy: false,
      onSubmit: null,
      showSubmit: false,
      children: [
        if (c.loading) const LinearProgressIndicator(),
        TableFailurePanel(failure: c.failure, onReload: c.load),
        if (q != null) ...[
          Text(l10n.tableQrInstruction),
          const SizedBox(height: 16),
          QrPreview(
            source: (picture) => tableQrFileProvider(key(picture, q.qrToken)),
            onRetry: (picture) =>
                ref.invalidate(tableQrFileProvider(key(picture, q.qrToken))),
            menuUrl: q.menuUrl,
          ),
          const SizedBox(height: 8),
          // Changing the code voids every printed card, so it waits behind
          // the technical details and reads as a risky action.
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(l10n.tableQrTechnicalDetails),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.tableQrTokenLabel),
              SelectableText(q.qrToken),
              const SizedBox(height: 12),
              Text(l10n.tableQrPathLabel),
              SelectableText(q.qrPath),
              const SizedBox(height: 12),
              Text(l10n.tableQrVersion(q.version)),
              const SizedBox(height: 4),
              Text(
                l10n.tableQrRotateWarningShort,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: _RotateQrButton(
                  onPressed: c.loading || c.pending('table:$id')
                      ? null
                      : () => showTableDialog(
                          context,
                          ref,
                          permission: 'TABLE_UPDATE',
                          child: TableConfirmation<TableQrPayload>(
                            title: l10n.tableQrRotateTitle,
                            permission: 'TABLE_UPDATE',
                            initial: q,
                            describe: (_) => l10n.tableQrRotateConfirmBody,
                            reload: () async {
                              await c.load();
                              return c.value != null
                                  ? Success(c.value!)
                                  : Error(c.failure ?? TableController.expired);
                            },
                            submit: c.rotateCurrent,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ],
      ],
    );
  }
}

class _RotateQrButton extends StatelessWidget {
  const _RotateQrButton({required this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.error,
        side: BorderSide(
          color: onPressed == null ? colors.outlineVariant : colors.error,
        ),
      ),
      onPressed: onPressed,
      icon: const Icon(Icons.autorenew),
      label: Text(context.l10n.tableQrRotateButton),
    );
  }
}
