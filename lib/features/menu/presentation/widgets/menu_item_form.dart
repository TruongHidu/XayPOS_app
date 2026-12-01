import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../app/providers.dart' show currentSessionProvider;
import '../../../../app/router/app_routes.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/values/inventory_mode.dart';
import '../../domain/entities/menu_group.dart';
import '../../domain/entities/menu_item.dart';
import '../../domain/entities/menu_inputs.dart';
import '../../domain/entities/menu_price.dart';
import '../../domain/validation/menu_validation.dart';
import '../controllers/menu_item_controller.dart';
import '../providers/menu_image_picker.dart';
import '../providers/menu_providers.dart';
import 'inventory_mode_selector.dart';
import 'menu_dialogs.dart';
import 'menu_group_picker.dart';
import 'menu_image_field.dart';
import 'reference_cost_field.dart';

class MenuItemForm extends ConsumerStatefulWidget {
  const MenuItemForm({
    super.key,
    this.initial,
    this.typeSelector,
    this.onBusyChanged,
    this.onSuccess,
  });

  final MenuItem? initial;
  final Widget? typeSelector;
  final ValueChanged<bool>? onBusyChanged;
  final VoidCallback? onSuccess;

  @override
  ConsumerState<MenuItemForm> createState() => _MenuItemFormState();
}

class _MenuItemFormState extends ConsumerState<MenuItemForm> {
  final _form = GlobalKey<FormState>();
  final _fields = <String, TextEditingController>{};
  final _errors = <String, String>{};
  MenuItem? _baseline;
  MenuItemGroupSummary? _group;
  bool _active = true;
  final _imageField = GlobalKey();
  PickedMenuImage? _pendingImage;
  bool _busy = false;
  String? _busyLabel;
  bool _costPriceEdited = false;
  bool? _costConfigured;
  InventoryMode _inventoryMode = InventoryMode.none;
  Failure? _failure;

  @override
  void initState() {
    super.initState();
    _baseline = widget.initial;
    for (final key in [
      'name',
      'sku',
      'baseUnit',
      'salePrice',
      'costPrice',
      'description',
      'imageUrl',
    ]) {
      _fields[key] = TextEditingController();
    }
    _apply(_baseline);
  }

  void _apply(MenuItem? item) {
    _fields['name']!.text = item?.name ?? '';
    _fields['sku']!.text = item?.sku ?? '';
    _fields['baseUnit']!.text = item?.baseUnit ?? '';
    _fields['salePrice']!.text = item?.salePrice.toString() ?? '';
    _fields['costPrice']!.text = item?.costConfigured == true
        ? item!.costPrice?.toString() ?? ''
        : '';
    _costPriceEdited = false;
    _costConfigured = null;
    _inventoryMode = item?.inventoryMode ?? InventoryMode.none;
    _fields['description']!.text = item?.description ?? '';
    _fields['imageUrl']!.text = item?.imageUrl ?? '';
    _pendingImage = null;
    _group = item?.group;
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
    if (_errors.isEmpty && (_baseline == null || !menuNeedsReload(_failure))) {
      _failure = null;
    }
  });

  /// Once stored, the URL replaces the photo, so a failed save does not upload
  /// it again on the next attempt.
  Future<bool> _uploadPendingImage(MenuItemController controller) async {
    final image = _pendingImage;
    if (image == null) return true;
    final result = await controller.uploadImage(image.bytes, image.name);
    if (!mounted) return false;
    switch (result) {
      case Success(value: final url):
        _fields['imageUrl']!.text = url;
        _pendingImage = null;
        return true;
      case Error(failure: final failure):
        _setBusy(false);
        setState(() => _errors['imageUrl'] = failure.message);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final field = _imageField.currentContext;
          if (field != null && field.mounted) {
            unawaited(
              Scrollable.ensureVisible(
                field,
                alignment: 0.2,
                duration: const Duration(milliseconds: 200),
              ),
            );
          }
        });
        return false;
    }
  }

  Future<void> _save() async {
    if (_busy || !_form.currentState!.validate()) return;
    final l10n = context.l10n;
    final saving = _baseline == null
        ? l10n.menuCreatingItem
        : l10n.menuSavingChanges;
    _busyLabel = _pendingImage != null ? l10n.menuUploadingImage : saving;
    _setBusy(true);
    final controller = ref.read(menuItemControllerProvider);
    if (!await _uploadPendingImage(controller) || !mounted) return;
    setState(() => _busyLabel = saving);
    final baseline = _baseline;
    final price = MenuPrice.parse(_text('salePrice'));
    final costPrice = _costPriceEdited && _text('costPrice').trim().isNotEmpty
        ? MenuPrice.parse(_text('costPrice'))
        : null;
    final result = baseline == null
        ? await controller.create(
            CreateMenuItemInput(
              name: _text('name'),
              sku: _text('sku'),
              baseUnit: _text('baseUnit'),
              salePrice: price,
              costPrice: costPrice,
              costConfigured: _costConfigured,
              trackInventory: _inventoryMode == InventoryMode.direct,
              description: _text('description'),
              imageUrl: _text('imageUrl'),
              groupId: _group?.id,
              active: _active,
            ),
            selectedGroup: _group,
          )
        : await controller.update(
            baseline.id,
            UpdateMenuItemInput.changes(
              baseline,
              name: _text('name'),
              sku: _text('sku'),
              baseUnit: _text('baseUnit'),
              salePrice: price,
              costPrice: costPrice,
              costConfigured: _costConfigured,
              inventoryMode: _inventoryMode,
              description: _text('description'),
              imageUrl: _text('imageUrl'),
            ),
          );
    if (!mounted) return;
    if (result is Success<MenuItem>) {
      _setBusy(false);
      // The recipe needs the saved item, so its form follows the create dialog.
      final router = GoRouter.maybeOf(context);
      final setupRecipe =
          baseline == null && _inventoryMode == InventoryMode.recipe;
      if (widget.onSuccess != null) {
        widget.onSuccess!();
      } else {
        Navigator.of(context).pop(true);
      }
      if (setupRecipe && router != null) {
        unawaited(
          router.push(AppRoutes.recipeFor(result.value.id, setup: true)),
        );
      }
    } else if (result case Error(failure: final failure)) {
      _setBusy(false);
      setState(() {
        _failure = failure;
        _errors.addAll(failure.fieldErrors);
      });
    }
  }

  Future<void> _reload() async {
    final baseline = _baseline;
    if (_busy || baseline == null) return;
    if (!await confirmMenuDraftReload(context, ref, 'MENU_UPDATE') ||
        !mounted) {
      return;
    }
    _busyLabel = context.l10n.menuReloading;
    _setBusy(true);
    final result = await ref
        .read(menuItemControllerProvider)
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
    key: ValueKey('menu-item-$key'),
    controller: _fields[key],
    forceErrorText: _errors[key],
    decoration: menuField(label, helper: helper),
    keyboardType: keyboard,
    maxLines: lines,
    onChanged: (_) => _edited(key),
    validator: validator,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = ref.watch(menuItemControllerProvider);
    final creating = _baseline == null;
    final session = ref.watch(currentSessionProvider);
    final direct = _inventoryMode == InventoryMode.direct;
    return Form(
      key: _form,
      child: MenuFormLayout(
        title: creating ? l10n.menuAddItemTitle : l10n.menuEditItemTitle,
        header: widget.typeSelector,
        busy: _busy,
        busyLabel: _busyLabel,
        submitLabel: !creating
            ? l10n.menuSaveChanges
            : _inventoryMode == InventoryMode.recipe
            ? l10n.menuSaveAndAddRecipe
            : l10n.menuCreateItemSubmit,
        onSubmit:
            (!creating && menuNeedsReload(_failure)) ||
                !controller.can(creating ? 'MENU_CREATE' : 'MENU_UPDATE')
            ? null
            : _save,
        children: [
          MenuFailurePanel(
            failure: _failure,
            onReload: creating ? null : _reload,
          ),
          if (!creating)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                l10n.menuEditItemGroupHint(
                  _baseline!.group?.name ?? l10n.menuUngrouped,
                ),
              ),
            ),
          ResponsiveColumns(
            children: [
              _field(
                'name',
                l10n.menuItemNameField,
                (v) => MenuValidation.text(v ?? '', max: 150, required: true),
              ),
              _field(
                'sku',
                l10n.menuSkuLabel,
                (v) => MenuValidation.text(v ?? '', max: 80),
              ),
              _field(
                'baseUnit',
                l10n.menuItemUnitField,
                (v) => MenuValidation.text(v ?? '', max: 30, required: true),
                helper: direct
                    ? l10n.menuItemUnitDirectHelper
                    : l10n.menuItemUnitHelper,
              ),
              _field(
                'salePrice',
                l10n.menuSalePriceField,
                (v) => MenuValidation.price(v ?? ''),
                keyboard: const TextInputType.numberWithOptions(decimal: true),
                helper: l10n.menuSalePriceHelper,
              ),
              ReferenceCostField(
                controller: _fields['costPrice']!,
                fieldKey: 'menu-item-costPrice',
                configured: _baseline?.costConfigured ?? false,
                edited: _costPriceEdited,
                creating: creating,
                baseUnit: _text('baseUnit'),
                manualBackup: !direct,
                receiptCosted: direct,
                configurationChange: _costConfigured,
                errorText: _errors['costPrice'] ?? _errors['costConfigured'],
                onChanged: (_) => _edited('costPrice'),
                canConfirmZero:
                    _baseline != null &&
                    !_baseline!.costConfigured &&
                    _baseline!.costPrice?.minorUnits == 0,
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
              MenuImageField(
                key: _imageField,
                url: _text('imageUrl'),
                pending: _pendingImage,
                enabled: controller.can(
                  creating ? 'MENU_CREATE' : 'MENU_UPDATE',
                ),
                errorText: _errors['imageUrl'],
                onPicked: (image) {
                  _pendingImage = image;
                  _edited('imageUrl');
                },
                onCleared: () {
                  _pendingImage = null;
                  _fields['imageUrl']!.clear();
                  _edited('imageUrl');
                },
              ),
              if (creating)
                MenuGroupPicker(
                  value: _group,
                  permission: 'MENU_CREATE',
                  errorText: _errors['groupId'],
                  onChanged: (value) {
                    _edited('groupId');
                    setState(() => _group = value);
                  },
                ),
            ],
          ),
          const SizedBox(height: 16),
          InventoryModeSelector(
            session: session,
            value: _inventoryMode,
            baseline: _baseline?.inventoryMode ?? InventoryMode.none,
            creating: creating,
            errorText: _errors['inventoryMode'],
            onChanged: (value) {
              _edited('inventoryMode');
              setState(() => _inventoryMode = value);
            },
          ),
          const SizedBox(height: 16),
          _field(
            'description',
            l10n.menuDescriptionLabel,
            (v) => MenuValidation.text(v ?? '', max: 10000),
            lines: 3,
          ),
          if (creating) ...[
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.menuStatusActive),
              value: _active,
              onChanged: (value) => setState(() => _active = value),
            ),
            Text(l10n.menuNewItemAvailableHint),
          ],
        ],
      ),
    );
  }
}
