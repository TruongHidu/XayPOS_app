import '../../domain/entities/table_query.dart';
import 'table_creation_check.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/table_entities.dart';
import '../../domain/entities/table_inputs.dart';
import '../../domain/validation/table_validation.dart';
import 'table_dialogs.dart';
import 'table_area_picker.dart';
import '../../../../app/theme/app_tokens.dart';

class RestaurantTableForm extends ConsumerStatefulWidget {
  const RestaurantTableForm({super.key, this.initial});
  final RestaurantTable? initial;
  @override
  ConsumerState<RestaurantTableForm> createState() =>
      _RestaurantTableFormState();
}

class _RestaurantTableFormState extends ConsumerState<RestaurantTableForm> {
  final _form = GlobalKey<FormState>();
  final _code = TextEditingController(),
      _name = TextEditingController(),
      _capacity = TextEditingController(),
      _order = TextEditingController();
  RestaurantTable? _baseline;
  TableAreaSummary? _area;
  TableStatus _status = TableStatus.available;
  bool _busy = false;
  Failure? _failure;
  final _errors = <String, String>{};
  @override
  void initState() {
    super.initState();
    _apply(widget.initial);
  }

  void _apply(RestaurantTable? b) {
    _baseline = b;
    _code.text = b?.code ?? '';
    _name.text = b?.name ?? '';
    _capacity.text = '${b?.capacity ?? 4}';
    _order.text = '${b?.displayOrder ?? 0}';
    _area = b?.area;
    _status = b?.status ?? TableStatus.available;
    _failure = null;
    _errors.clear();
  }

  @override
  void dispose() {
    for (final c in [_code, _name, _capacity, _order]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final c = ref.read(restaurantTableControllerProvider), b = _baseline;
    final code = _code.text.trim().toUpperCase(),
        name = _name.text.trim(),
        capacity = int.parse(_capacity.text),
        order = int.parse(_order.text);
    final result = b == null
        ? await c.create(
            CreateRestaurantTableInput(
              code: code,
              name: name,
              capacity: capacity,
              displayOrder: order,
              areaId: _area?.id,
              status: _status,
            ),
          )
        : await c.update(
            b,
            UpdateRestaurantTableInput(
              code: code != b.code ? code : null,
              name: name != b.name ? name : null,
              capacity: capacity != b.capacity ? capacity : null,
              displayOrder: order != b.displayOrder ? order : null,
              expectedVersion: b.version,
            ),
          );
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
    if (_baseline == null) {
      final controller = ref.read(restaurantTableControllerProvider);
      final verified = await showTableDialog<bool>(
        context,
        ref,
        permission: 'TABLE_CREATE',
        child: TableCreationCheck<RestaurantTable>(
          fetch: (page) => controller.verifyCreation(
            TableQuery(q: _code.text.trim(), page: page),
          ),
          label: (v) => '${v.code} - ${v.name}',
        ),
      );
      if (mounted && verified == true) setState(() => _failure = null);
      return;
    }
    if (_baseline == null ||
        !await confirmTableDraftReload(context, ref, 'TABLE_UPDATE') ||
        !mounted) {
      return;
    }
    setState(() => _busy = true);
    final result = await ref
        .read(restaurantTableControllerProvider)
        .getDetail(_baseline!.id);
    if (!mounted) return;
    setState(() {
      _busy = false;
      switch (result) {
        case Success(value: final b):
          _apply(b);
        case Error(failure: final f):
          _failure = f;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TableFormLayout(
      title: _baseline == null ? l10n.tableAddTable : l10n.tableEditTableTitle,
      busy: _busy,
      onSubmit: tableNeedsReload(_failure) ? null : _save,
      // Says what the button does: a new table is added, not "saved".
      submitLabel: _baseline == null
          ? l10n.tableAddTable
          : l10n.tableSaveChanges,
      children: [
        TableFailurePanel(failure: _failure, onReload: _reload),
        if (_baseline?.occupied == true)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(l10n.tableOccupiedEditHint),
          ),
        Form(
          key: _form,
          child: Column(
            children: [
              _field(
                _code,
                'code',
                l10n.tableCodeLabel,
                (v) => TableValidation.text(v, 50, required: true),
                enabled: _baseline?.occupied != true,
              ),
              _field(
                _name,
                'name',
                l10n.tableNameLabel,
                (v) => TableValidation.text(v, 100, required: true),
              ),
              _field(
                _capacity,
                'capacity',
                l10n.tableCapacityLabel,
                (v) => TableValidation.number(
                  int.tryParse(v ?? ''),
                  min: 1,
                  max: 32767,
                ),
                number: true,
                enabled: _baseline?.occupied != true,
              ),
              _field(
                _order,
                'displayOrder',
                l10n.tableDisplayOrder,
                (v) => TableValidation.number(int.tryParse(v ?? '')),
                number: true,
              ),
              // A field that opens the area picker, instead of a loose link.
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: InkWell(
                  key: const ValueKey('table-form-area'),
                  borderRadius: AppRadius.smAll,
                  onTap: _baseline != null
                      ? null
                      : () async {
                          final result = await pickTableArea(
                            context,
                            ref,
                            activeOnly: true,
                          );
                          if (mounted && result != null) {
                            setState(() {
                              _area = result.area;
                              _errors.remove('areaId');
                            });
                          }
                        },
                  child: InputDecorator(
                    decoration: tableField(
                      l10n.tableAreaLabel,
                      error: _errors['areaId'],
                      helper: _baseline == null
                          ? null
                          : l10n.tableAreaAndStatusSeparateHint,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${_area?.name ?? l10n.tableUnassignedArea}${_area?.active == false ? l10n.tableInactiveSuffix : ''}',
                          ),
                        ),
                        if (_baseline == null)
                          Text(
                            l10n.tableChoose,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_baseline == null) ...[
                DropdownButtonFormField<TableStatus>(
                  isExpanded: true,
                  value: _status,
                  decoration: tableField(l10n.tableConfigStatusLabel),
                  items: [
                    DropdownMenuItem(
                      value: TableStatus.available,
                      child: Text(l10n.tableStatusActiveShort),
                    ),
                    DropdownMenuItem(
                      value: TableStatus.inactive,
                      child: Text(l10n.settingsStatusInactive),
                    ),
                  ],
                  onChanged: (v) => setState(() => _status = v!),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
  Widget _field(
    TextEditingController c,
    String key,
    String label,
    String? Function(String?) validator, {
    bool enabled = true,
    bool number = false,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: TextFormField(
      controller: c,
      enabled: enabled,
      keyboardType: number ? TextInputType.number : null,
      decoration: tableField(label, error: _errors[key]),
      validator: validator,
      onChanged: (_) => setState(() => _errors.remove(key)),
    ),
  );
}
