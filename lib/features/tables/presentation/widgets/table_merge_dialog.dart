import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/table_entities.dart';
import '../../domain/entities/table_query.dart';
import '../../domain/use_cases/restaurant_table_use_cases.dart';
import '../../domain/validation/table_validation.dart';
import 'table_dialogs.dart';

Future<TableSession?> showTableMergeDialog(
  BuildContext context,
  WidgetRef ref, {
  required String sessionId,
  String? tableId,
}) {
  return showTableDialog<TableSession>(
    context,
    ref,
    permission: 'TABLE_MERGE',
    child: TableMergeDialog(sessionId: sessionId, tableId: tableId),
  );
}

class TableMergeDialog extends ConsumerStatefulWidget {
  const TableMergeDialog({
    super.key,
    required this.sessionId,
    this.tableId,
  });

  final String sessionId;
  final String? tableId;

  @override
  ConsumerState<TableMergeDialog> createState() => _TableMergeDialogState();
}

class _TableMergeDialogState extends ConsumerState<TableMergeDialog> {
  TableSession? _session;
  List<RestaurantTable> _freeTables = const [];
  final Set<String> _selectedIds = {};
  bool _loading = true;
  bool _busy = false;
  Failure? _failure;

  String get _controllerTableId => widget.tableId ?? '';

  List<TableSessionTable> get _attachedTables {
    final s = _session;
    if (s == null) return const [];
    if (s.tables.isNotEmpty) return s.tables;
    return [
      TableSessionTable(
        tableId: s.tableId,
        code: s.tableCode,
        name: s.tableName,
        primary: true,
        attachedAt: s.openedAt,
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load() async {
    if (!mounted) return;
    setState(() {
      _loading = true;
      _failure = null;
    });
    final controller = ref.read(
      tableSessionControllerProvider(_controllerTableId),
    );
    final listTables = ListRestaurantTable(
      ref.read(restaurantTableRepositoryProvider),
    );
    final results = await Future.wait([
      controller.getDetail(widget.sessionId),
      listTables(
        const TableQuery(
          occupied: false,
          status: TableStatus.available,
          size: 100,
        ),
      ),
    ]);
    if (!mounted) return;
    final sessionResult = results[0] as Result<TableSession>;
    final tablesResult = results[1] as Result<TablePage<RestaurantTable>>;
    TableSession? loadedSession = _session;
    Failure? failure;
    switch (sessionResult) {
      case Success(value: final v):
        loadedSession = v;
      case Error(failure: final f):
        failure = f;
    }
    var free = <RestaurantTable>[];
    switch (tablesResult) {
      case Success(value: final page):
        final attachedIds = {
          if (loadedSession != null) loadedSession.tableId,
          if (loadedSession != null)
            for (final t in loadedSession.tables) t.tableId,
        };
        free = [
          for (final t in page.content)
            if (t.canOpen &&
                !t.occupied &&
                t.status == TableStatus.available &&
                !attachedIds.contains(t.id))
              t,
        ];
      case Error(failure: final f):
        failure ??= f;
    }
    setState(() {
      _session = loadedSession;
      _freeTables = free;
      _selectedIds.removeWhere((id) => !free.any((t) => t.id == id));
      _failure = failure;
      _loading = false;
    });
  }

  Future<void> _attachSelected() async {
    final session = _session;
    if (session == null || _selectedIds.isEmpty) return;
    setState(() {
      _busy = true;
      _failure = null;
    });
    final controller = ref.read(
      tableSessionControllerProvider(_controllerTableId),
    );
    final result = await controller.attachTables(
      session,
      _selectedIds.toList(growable: false),
    );
    if (!mounted) return;
    switch (result) {
      case Success(value: final updated):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.l10n.tableMergeAttachSuccess(updated.effectiveTableLabel),
            ),
          ),
        );
        setState(() {
          _session = updated;
          _selectedIds.clear();
          _busy = false;
        });
        await _load();
      case Error(failure: final f):
        setState(() {
          _busy = false;
          _failure = f;
        });
    }
  }

  Future<void> _confirmAndDetach(TableSessionTable table) async {
    final session = _session;
    if (session == null) return;
    final reason = await showDialog<String?>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _DetachTableConfirmDialog(table: table),
    );
    if (reason == null || !mounted) return;
    setState(() {
      _busy = true;
      _failure = null;
    });
    final controller = ref.read(
      tableSessionControllerProvider(_controllerTableId),
    );
    final result = await controller.detachTable(
      session,
      table.tableId,
      reason: reason.trim().isEmpty ? null : reason.trim(),
    );
    if (!mounted) return;
    switch (result) {
      case Success(value: final updated):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.l10n.tableMergeDetachSuccess(updated.effectiveTableLabel),
            ),
          ),
        );
        setState(() {
          _session = updated;
          _selectedIds.clear();
          _busy = false;
        });
        await _load();
      case Error(failure: final f):
        setState(() {
          _busy = false;
          _failure = f;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // Keep the autoDispose session controller alive for the dialog lifetime.
    ref.watch(tableSessionControllerProvider(_controllerTableId));
    final session = _session;
    final attached = _attachedTables;
    final isOpen = session?.status == TableSessionStatus.open;
    final remainingSlots = (10 - attached.length).clamp(0, 10);
    final needsReload = tableNeedsReload(_failure);
    final canSubmit =
        !_loading &&
        !_busy &&
        isOpen &&
        !needsReload &&
        _selectedIds.isNotEmpty;

    return TableFormLayout(
      title: l10n.tableMergeTitle,
      busy: _busy,
      onSubmit: canSubmit ? _attachSelected : null,
      submitLabel: l10n.tableMergeAddButton,
      children: [
        if (_loading) const LinearProgressIndicator(),
        TableFailurePanel(failure: _failure, onReload: _load),
        if (session != null) ...[
          Text(
            session.effectiveTableLabel,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${session.sessionCode} • ${l10n.tableGuestsCount(session.guestCount)}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (!isOpen) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.tableActionNotAllowedState,
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.error),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.tableMergeCurrentTables(attached.length),
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final t in attached)
            Container(
              key: ValueKey('merged-table-row-${t.tableId}'),
              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: AppRadius.mdAll,
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '${t.code} • ${t.name}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (t.primary)
                        StatusBadge(
                          label: l10n.tableMergePrimaryBadge,
                          tone: AppTone.info,
                        ),
                    ],
                  ),
                  if (isOpen && attached.length >= 2 && !needsReload)
                    OutlinedButton.icon(
                      key: ValueKey('detach-table-${t.tableId}'),
                      onPressed: _busy ? null : () => _confirmAndDetach(t),
                      icon: const Icon(Icons.link_off, size: 18),
                      label: Text(l10n.tableMergeDetachButton),
                    ),
                ],
              ),
            ),
          if (isOpen) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.tableMergeSelectFreeTables,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            if (remainingSlots <= 0)
              Text(
                l10n.tableMergeMaxReached,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: context.tone(AppTone.warning).foreground,
                ),
              )
            else if (!_loading && _freeTables.isEmpty)
              Text(
                l10n.tableMergeNoFreeTables,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              )
            else
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final table in _freeTables)
                    Builder(
                      builder: (context) {
                        final selected = _selectedIds.contains(table.id);
                        final canSelect =
                            selected || _selectedIds.length < remainingSlots;
                        return FilterChip(
                          key: ValueKey('merge-free-table-${table.id}'),
                          selected: selected,
                          label: Text('${table.code} • ${table.name}'),
                          onSelected: (!canSelect || needsReload || _busy)
                              ? null
                              : (v) {
                                  setState(() {
                                    if (v) {
                                      _selectedIds.add(table.id);
                                    } else {
                                      _selectedIds.remove(table.id);
                                    }
                                  });
                                },
                        );
                      },
                    ),
                ],
              ),
          ],
        ],
      ],
    );
  }
}

class _DetachTableConfirmDialog extends StatefulWidget {
  const _DetachTableConfirmDialog({required this.table});
  final TableSessionTable table;

  @override
  State<_DetachTableConfirmDialog> createState() =>
      _DetachTableConfirmDialogState();
}

class _DetachTableConfirmDialogState extends State<_DetachTableConfirmDialog> {
  final _form = GlobalKey<FormState>();
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final warningTone = context.tone(AppTone.warning);
    return ResponsiveDialog(
      child: SingleChildScrollView(
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.tableMergeDetachConfirmTitle(widget.table.code),
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.md),
              if (widget.table.primary) ...[
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: warningTone.background,
                    borderRadius: AppRadius.mdAll,
                    border: Border.all(color: warningTone.border),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: warningTone.foreground,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.tableMergeDetachPrimaryNote,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: warningTone.foreground,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              TextFormField(
                key: const ValueKey('detach-table-reason'),
                controller: _reason,
                maxLines: 2,
                decoration: tableField(l10n.tableMergeDetachReasonLabel),
                validator: (v) => TableValidation.text(v, 1000),
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(null),
                    child: Text(l10n.commonCancel),
                  ),
                  FilledButton(
                    key: const ValueKey('confirm-detach-table'),
                    onPressed: () {
                      if (!_form.currentState!.validate()) return;
                      Navigator.of(context).pop(_reason.text);
                    },
                    child: Text(l10n.tableMergeDetachButton),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
