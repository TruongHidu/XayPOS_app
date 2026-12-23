import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/table_entities.dart';
import '../../domain/entities/table_inputs.dart';
import '../../domain/entities/table_query.dart';
import '../../domain/use_cases/restaurant_table_use_cases.dart';
import '../../domain/validation/table_validation.dart';
import 'table_dialogs.dart';

class TableSessionForm extends ConsumerStatefulWidget {
  const TableSessionForm({
    super.key,
    this.table,
    this.session,
    this.cancel = false,
  }) : assert(table != null || session != null);
  final RestaurantTable? table;
  final TableSession? session;
  final bool cancel;
  @override
  ConsumerState<TableSessionForm> createState() => _TableSessionFormState();
}

class _TableSessionFormState extends ConsumerState<TableSessionForm> {
  final _form = GlobalKey<FormState>();
  final _guests = TextEditingController(),
      _note = TextEditingController(),
      _reason = TextEditingController();
  RestaurantTable? _table;
  TableSession? _session;
  List<RestaurantTable> _extraCandidates = const [];
  final Set<String> _extraTableIds = {};
  bool _busy = false;
  Failure? _failure;
  final _errors = <String, String>{};
  String get _tableId => _table?.id ?? _session!.tableId;
  String get _permission => widget.cancel ? 'TABLE_CLOSE' : 'TABLE_OPEN';
  @override
  void initState() {
    super.initState();
    _table = widget.table;
    _session = widget.session;
    _apply();
    if (_session == null && !widget.cancel) {
      Future.microtask(_loadExtraTables);
    }
  }

  Future<void> _loadExtraTables() async {
    if (!mounted || _table == null) return;
    final authSession = ref.read(currentSessionProvider);
    if (!AccessPolicy.canMergeTables(authSession)) return;
    final result = await ListRestaurantTable(
      ref.read(restaurantTableRepositoryProvider),
    )(const TableQuery(occupied: false, status: TableStatus.available, size: 100));
    if (!mounted) return;
    if (result case Success(value: final page)) {
      setState(() {
        _extraCandidates = [
          for (final t in page.content)
            if (t.id != _table!.id &&
                t.canOpen &&
                !t.occupied &&
                t.status == TableStatus.available)
              t,
        ];
      });
    }
  }

  void _apply() {
    _guests.text = '${_session?.guestCount ?? 1}';
    _note.text = _session?.note ?? '';
    _reason.clear();
    _extraTableIds.clear();
    _failure = null;
    _errors.clear();
  }

  @override
  void dispose() {
    _guests.dispose();
    _note.dispose();
    _reason.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final c = ref.read(tableSessionControllerProvider(_tableId));
    final b = _session;
    final Result<TableSession> result;
    if (widget.cancel) {
      result = await c.cancel(b!, _reason.text.trim());
    } else if (b == null) {
      if (_extraTableIds.isNotEmpty) {
        result = await c.openMulti(
          _table!,
          OpenMultiTableSessionInput(
            tableIds: [_table!.id, ..._extraTableIds],
            guestCount: int.parse(_guests.text),
            note: _note.text.trim(),
          ),
        );
      } else {
        result = await c.open(
          _table!,
          OpenTableSessionInput(
            guestCount: int.parse(_guests.text),
            note: _note.text.trim(),
            expectedVersion: _table!.version,
          ),
        );
      }
    } else {
      final guests = int.parse(_guests.text), note = _note.text.trim();
      result = await c.update(
        b,
        UpdateTableSessionInput(
          guestCount: guests != b.guestCount ? guests : null,
          note: note != (b.note ?? '') ? note : null,
          expectedVersion: b.version,
        ),
      );
    }
    if (!mounted) return;
    switch (result) {
      case Success():
        Navigator.pop(context, true);
      case Error(failure: final f):
        setState(() {
          _busy = false;
          _failure = f;
          _errors.addAll(f.fieldErrors);
        });
    }
  }

  Future<void> _reload() async {
    if (!await confirmTableDraftReload(context, ref, _permission) || !mounted) {
      return;
    }
    setState(() => _busy = true);
    // Reload by the original session ID, never substitute a newer current session.
    if (_session != null) {
      final result = await ref
          .read(tableSessionControllerProvider(_tableId))
          .getDetail(_session!.id);
      if (!mounted) return;
      setState(() {
        _busy = false;
        switch (result) {
          case Success(value: final v):
            _session = v;
            _apply();
          case Error(failure: final f):
            _failure = f;
        }
      });
    } else {
      final result = await ref
          .read(restaurantTableControllerProvider)
          .getDetail(_table!.id);
      if (!mounted) return;
      setState(() {
        _busy = false;
        switch (result) {
          case Success(value: final v):
            _table = v;
            _apply();
          case Error(failure: final f):
            _failure = f;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.watch(tableSessionControllerProvider(_tableId));
    final allowed = _session != null
        ? _session!.status == TableSessionStatus.open
        : _table!.canOpen;
    return TableFormLayout(
      title: widget.cancel
          ? l10n.tableCancelWrongSessionTitle
          : _session == null
          ? l10n.tableOpenSessionTitle
          : l10n.tableEditSessionTitle,
      busy: _busy,
      onSubmit: !allowed || tableNeedsReload(_failure) ? null : _save,
      submitLabel: widget.cancel
          ? l10n.tableConfirmCancelSession
          : l10n.commonSave,
      children: [
        Text(
          '${l10n.tableTableWithCode(_table?.code ?? _session!.tableCode)}${_session == null ? '' : ' • ${_session!.sessionCode}'}',
        ),
        if (!allowed) Text(l10n.tableActionNotAllowedState),
        TableFailurePanel(failure: _failure, onReload: _reload),
        Form(
          key: _form,
          child: Column(
            children: widget.cancel
                ? [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Text(l10n.tableCancelWrongSessionNote),
                    ),
                    TextFormField(
                      controller: _reason,
                      maxLines: 3,
                      decoration: tableField(
                        l10n.tableCancelReasonLabel,
                        error: _errors['reason'],
                      ),
                      validator: (v) =>
                          TableValidation.text(v, 1000, required: true),
                      onChanged: (_) =>
                          setState(() => _errors.remove('reason')),
                    ),
                  ]
                : [
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _guests,
                      keyboardType: TextInputType.number,
                      decoration: tableField(
                        l10n.tableGuestCountLabel,
                        helper: l10n.tableGuestCountHelper,
                        error: _errors['guestCount'],
                      ),
                      validator: (v) => TableValidation.number(
                        int.tryParse(v ?? ''),
                        min: 1,
                        max: 32767,
                      ),
                      onChanged: (_) =>
                          setState(() => _errors.remove('guestCount')),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _note,
                      maxLines: 3,
                      decoration: tableField(
                        l10n.tableNoteLabel,
                        error: _errors['note'],
                      ),
                      validator: (v) => TableValidation.text(v, 2000),
                      onChanged: (_) => setState(() => _errors.remove('note')),
                    ),
                    if (_session == null && _extraCandidates.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.md),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          l10n.tableOpenExtraTablesLabel,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          l10n.tableOpenPrimaryHint(_table!.code),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.xs,
                          children: [
                            for (final candidate in _extraCandidates)
                              FilterChip(
                                key: ValueKey(
                                  'open-extra-table-${candidate.id}',
                                ),
                                selected: _extraTableIds.contains(candidate.id),
                                label: Text(
                                  '${candidate.code} • ${candidate.name}',
                                ),
                                onSelected:
                                    _extraTableIds.contains(candidate.id) ||
                                        _extraTableIds.length < 9
                                    ? (v) {
                                        setState(() {
                                          if (v) {
                                            _extraTableIds.add(candidate.id);
                                          } else {
                                            _extraTableIds.remove(candidate.id);
                                          }
                                        });
                                      }
                                    : null,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
          ),
        ),
      ],
    );
  }
}
