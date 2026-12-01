import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../domain/entities/ingredient.dart';
import '../../domain/entities/ingredient_inputs.dart';
import '../../domain/entities/menu_price.dart';
import '../../domain/validation/ingredient_validation.dart';
import '../providers/menu_providers.dart';
import 'ingredient_dialogs.dart';
import 'menu_dialogs.dart';
import 'reference_cost_field.dart';

class IngredientForm extends ConsumerStatefulWidget {
  const IngredientForm({
    super.key,
    this.initial,
    this.typeSelector,
    this.onBusyChanged,
    this.onSuccess,
  });

  final Ingredient? initial;
  final Widget? typeSelector;
  final ValueChanged<bool>? onBusyChanged;
  final VoidCallback? onSuccess;

  @override
  ConsumerState<IngredientForm> createState() => _IngredientFormState();
}

class _IngredientFormState extends ConsumerState<IngredientForm> {
  final _form = GlobalKey<FormState>();
  final _fields = <String, TextEditingController>{};
  final _errors = <String, String>{};
  Ingredient? _baseline;
  bool _trackInventory = false;
  bool _active = true;
  bool _busy = false;
  bool _costPriceEdited = false;
  bool? _costConfigured;
  Failure? _failure;

  @override
  void initState() {
    super.initState();
    _baseline = widget.initial;
    for (final key in ['name', 'sku', 'baseUnit', 'costPrice', 'description']) {
      _fields[key] = TextEditingController();
    }
    _apply(_baseline);
  }

  void _apply(Ingredient? item) {
    _fields['name']!.text = item?.name ?? '';
    _fields['sku']!.text = item?.sku ?? '';
    _fields['baseUnit']!.text = item?.baseUnit ?? '';
    _fields['costPrice']!.text = item?.costConfigured == true
        ? item!.costPrice.toString()
        : '';
    _costPriceEdited = false;
    _costConfigured = null;
    _fields['description']!.text = item?.description ?? '';
    _trackInventory = item?.trackInventory ?? false;
    _active = item?.active ?? true;
  }

  @override
  void dispose() {
    for (final field in _fields.values) {
      field.dispose();
    }
    super.dispose();
  }

  void _setBusy(bool value) {
    if (_busy == value) return;
    setState(() => _busy = value);
    widget.onBusyChanged?.call(value);
  }

  String _text(String key) => _fields[key]!.text;

  void _edited(String key) => setState(() {
    if (key == 'costPrice') {
      _costPriceEdited = true;
      _costConfigured = null;
      _errors.remove('costConfigured');
    }
    _errors.remove(key);
    if (_errors.isEmpty &&
        (_baseline == null || !ingredientNeedsReload(_failure))) {
      _failure = null;
    }
  });

  Future<void> _save() async {
    if (_busy || !_form.currentState!.validate()) return;
    _setBusy(true);

    final controller = ref.read(ingredientControllerProvider);
    final baseline = _baseline;
    final costPrice = _costPriceEdited && _text('costPrice').trim().isNotEmpty
        ? MenuPrice.parse(_text('costPrice'))
        : null;

    final result = baseline == null
        ? await controller.create(
            CreateIngredientInput(
              name: _text('name'),
              sku: _text('sku'),
              baseUnit: _text('baseUnit'),
              costPrice: costPrice,
              costConfigured: _costConfigured,
              description: _text('description'),
              trackInventory: _trackInventory,
              active: _active,
            ),
          )
        : await controller.update(
            baseline.id,
            UpdateIngredientInput.changes(
              baseline,
              name: _text('name'),
              sku: _text('sku'),
              baseUnit: _text('baseUnit'),
              costPrice: costPrice,
              costConfigured: _costConfigured,
              description: _text('description'),
              trackInventory: _trackInventory,
            ),
          );

    if (!mounted) return;
    if (result is Success<Ingredient>) {
      _setBusy(false);
      if (widget.onSuccess != null) {
        widget.onSuccess!();
      } else {
        Navigator.of(context).pop(true);
      }
    } else if (result case Error(failure: final failure)) {
      _setBusy(false);
      setState(() {
        _failure = failure;
        _errors.addAll(failure.fieldErrors);
        if (failure.code == 'SKU_EXISTS') {
          _errors['sku'] = context.l10n.menuSkuExistsHint;
        }
      });
    }
  }

  Future<void> _reload() async {
    final baseline = _baseline;
    if (_busy || baseline == null) return;
    if (!await confirmIngredientDraftReload(
          context,
          ref,
          'INGREDIENT_UPDATE',
        ) ||
        !mounted) {
      return;
    }

    _setBusy(true);
    final result = await ref
        .read(ingredientControllerProvider)
        .detail(baseline.id);
    if (!mounted) return;
    _setBusy(false);

    setState(() {
      switch (result) {
        case Success(value: final item):
          _baseline = item;
          _apply(item);
          _failure = null;
          _errors.clear();
        case Error(failure: final failure):
          _failure = failure;
      }
    });
  }

  Widget _field(
    String key,
    String label,
    String? Function(String?) validator, {
    String? helper,
    TextInputType? keyboard,
    int lines = 1,
  }) => TextFormField(
    key: ValueKey('ingredient-$key'),
    controller: _fields[key],
    forceErrorText: _errors[key],
    decoration: menuField(label, helper: helper),
    keyboardType: keyboard,
    maxLines: lines,
    onChanged: (_) => _edited(key),
    validator: validator,
  );

  Widget _buildSectionHeader(String title) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = ref.watch(ingredientControllerProvider);
    final creating = _baseline == null;

    return Form(
      key: _form,
      child: MenuFormLayout(
        title: creating
            ? l10n.menuAddIngredientTitle
            : l10n.menuEditIngredientTitle,
        header: widget.typeSelector,
        busy: _busy,
        submitLabel: creating
            ? l10n.menuCreateIngredientSubmit
            : l10n.menuSaveChanges,
        onSubmit:
            (!creating && ingredientNeedsReload(_failure)) ||
                !controller.can(
                  creating ? 'INGREDIENT_CREATE' : 'INGREDIENT_UPDATE',
                )
            ? null
            : _save,
        children: [
          MenuFailurePanel(
            failure: _failure,
            onReload: creating ? null : _reload,
          ),
          if (!creating)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(l10n.menuStatusPrefix),
                  Chip(
                    padding: EdgeInsets.zero,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 8),
                    label: Text(
                      _baseline!.active
                          ? l10n.menuIngredientActive
                          : l10n.menuIngredientInactive,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    backgroundColor: _baseline!.active
                        ? AppColors.success.withAlpha(30)
                        : AppColors.grey500.withAlpha(30),
                  ),
                  Text(
                    l10n.menuStatusSeparateActionHint,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          _buildSectionHeader(l10n.menuSectionBasicInfo),
          ResponsiveColumns(
            children: [
              _field(
                'name',
                l10n.menuIngredientNameField,
                IngredientValidation.name,
              ),
              _field(
                'sku',
                l10n.menuSkuLabel,
                IngredientValidation.sku,
                helper: l10n.menuSkuHelper,
              ),
              _field(
                'baseUnit',
                l10n.menuBaseUnitField,
                IngredientValidation.baseUnit,
                helper: l10n.menuIngredientBaseUnitHelper,
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildSectionHeader(l10n.menuSectionCostAndTracking),
          ResponsiveColumns(
            children: [
              ReferenceCostField(
                controller: _fields['costPrice']!,
                fieldKey: 'ingredient-costPrice',
                configured: _baseline?.costConfigured ?? false,
                edited: _costPriceEdited,
                creating: creating,
                baseUnit: _text('baseUnit'),
                configurationChange: _costConfigured,
                errorText: _errors['costPrice'] ?? _errors['costConfigured'],
                onChanged: (_) => _edited('costPrice'),
                canConfirmZero:
                    _baseline != null &&
                    !_baseline!.costConfigured &&
                    _baseline!.costPrice.minorUnits == 0,
                onConfirmZero: () => setState(() {
                  _costPriceEdited = false;
                  _costConfigured = true;
                  _fields['costPrice']!.text = '0';
                  _errors.remove('costPrice');
                  _errors.remove('costConfigured');
                }),
                onClear: () async {
                  if (!await confirmReferenceCostClear(context) || !mounted) {
                    return;
                  }
                  setState(() {
                    _costPriceEdited = false;
                    _costConfigured = false;
                    _fields['costPrice']!.clear();
                    _errors.remove('costPrice');
                    _errors.remove('costConfigured');
                  });
                },
              ),
              SwitchListTile(
                key: const ValueKey('ingredient-track-inventory'),
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.menuTrackInventory),
                subtitle: Text(l10n.menuIngredientTrackInventorySubtitle),
                value: _trackInventory,
                onChanged: (val) {
                  _edited('trackInventory');
                  setState(() => _trackInventory = val);
                },
              ),
              if (creating)
                SwitchListTile(
                  key: const ValueKey('ingredient-active'),
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.menuIngredientActive),
                  subtitle: Text(
                    _active
                        ? l10n.menuIngredientActive
                        : l10n.menuIngredientInactive,
                  ),
                  value: _active,
                  onChanged: (val) => setState(() => _active = val),
                ),
            ],
          ),
          const SizedBox(height: 8),
          _buildSectionHeader(l10n.menuDescriptionLabel),
          _field(
            'description',
            l10n.menuDescriptionLabel,
            IngredientValidation.description,
            lines: 3,
            helper: l10n.menuDescriptionOptionalHelper,
          ),
        ],
      ),
    );
  }
}
