import 'package:flutter/material.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/table_entities.dart';
import 'table_area_picker.dart';
import 'table_dialogs.dart';

/// A timed-out create has no resource ID to reload. Let the user inspect a
/// fresh, paginated search without losing the draft or changing list filters.
class TableCreationCheck<T> extends StatefulWidget {
  const TableCreationCheck({
    super.key,
    required this.fetch,
    required this.label,
  });
  final Future<Result<TablePage<T>>> Function(int) fetch;
  final String Function(T) label;
  @override
  State<TableCreationCheck<T>> createState() => _TableCreationCheckState<T>();
}

class _TableCreationCheckState<T> extends State<TableCreationCheck<T>> {
  TablePage<T>? _page;
  Failure? _failure;
  bool _loading = true;
  @override
  void initState() {
    super.initState();
    _load(0);
  }

  Future<void> _load(int page) async {
    setState(() {
      _loading = true;
      _failure = null;
    });
    final result = await widget.fetch(page);
    if (!mounted) return;
    setState(() {
      _loading = false;
      switch (result) {
        case Success(value: final p):
          _page = p;
        case Error(failure: final f):
          _failure = f;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TableFormLayout(
      title: l10n.tableCheckCreationTitle,
      busy: _loading,
      submitLabel: l10n.tableCheckCreationSubmit,
      onSubmit: _failure != null || _page == null
          ? null
          : () => Navigator.pop(context, true),
      children: [
        Text(l10n.tableCheckCreationBody),
        TableFailurePanel(
          failure: _failure,
          onReload: () => _load(_page?.page ?? 0),
        ),
        if (_page != null) ...[
          for (final row in _page!.content)
            ListTile(title: Text(widget.label(row))),
          if (_page!.content.isEmpty) Text(l10n.tableCheckCreationEmpty),
          TablePagination(
            page: _page!.page,
            pages: _page!.totalPages,
            total: _page!.totalElements,
            onPage: _load,
          ),
        ],
      ],
    );
  }
}
