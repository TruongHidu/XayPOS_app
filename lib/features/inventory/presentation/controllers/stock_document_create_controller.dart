import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/inventory_entities.dart';
import '../../domain/entities/inventory_queries.dart';
import '../../domain/entities/stock_document.dart';
import '../../domain/entities/stock_inputs.dart';
import '../../domain/policies/stock_document_validation.dart';
import '../../domain/use_cases/inventory_use_cases.dart';
import '../../domain/use_cases/stock_document_use_cases.dart';
import 'inventory_controller.dart';
import 'inventory_events.dart';

class StockDraftLine {
  const StockDraftLine(this.ingredient, this.input);
  final InventoryBalance ingredient;
  final StockLineInput input;
}

class StockCreateIntent {
  const StockCreateIntent(this.key, this.input);
  final String key;
  final CreateStockDocumentInput input;
}

class StockDocumentCreateController extends InventoryController {
  StockDocumentCreateController({
    required super.session,
    required super.events,
    super.onAccessDenied,
    required this.create,
    required this.getWarehouse,
    required this.keys,
    this.listWarehouses,
    this.onReceiptApplied,
  });
  final CreateStockDocument create;
  final GetWarehouse getWarehouse;
  final StockKeyGenerator keys;

  /// Looks up the default warehouse when a new form opens; null disables it.
  final GetWarehouses? listWarehouses;
  final void Function()? onReceiptApplied;
  StockDocumentType type = StockDocumentType.receipt;
  Warehouse? warehouse;
  String note = '';
  final List<StockDraftLine> _lines = [];
  List<StockDraftLine> get lines => List.unmodifiable(_lines);
  StockCreateIntent? intent;
  StockDocumentDetail? result;
  Failure? failure;
  bool checking = false;

  /// True while [warehouse] is the automatic default, not a user choice, so an
  /// otherwise empty form is not reported as an unsaved draft.
  bool _autoWarehouse = false;
  int _preselect = 0;
  bool get busy => checking || events.pending(InventoryEvents.stockCreateKey);
  bool get uncertain => intent != null && result == null;
  bool get editable => current && !busy && !uncertain && result == null;
  bool get dirty =>
      warehouse != null && !_autoWarehouse ||
      note.isNotEmpty ||
      lines.isNotEmpty;
  List<StockDocumentType> get allowedTypes =>
      StockDocumentType.values.where((t) => can(t.permission)).toList();
  void begin(StockDocumentType desired) {
    if (!current || busy || uncertain) return;
    if (!can(desired.permission)) return;
    type = desired;
    ++_preselect;
    warehouse = null;
    _autoWarehouse = false;
    note = '';
    _lines.clear();
    result = null;
    failure = null;
    changed();
  }

  void setType(StockDocumentType value) {
    if (!editable || !can(value.permission)) return;
    if (type != value) {
      type = value;
      _lines.clear();
    }
    failure = null;
    changed();
  }

  void selectWarehouse(Warehouse value) {
    if (!editable || !value.active || !can(type.permission)) return;
    ++_preselect;
    if (warehouse?.id != value.id) _lines.clear();
    warehouse = value;
    _autoWarehouse = false;
    failure = null;
    changed();
  }

  /// Fills an empty form with the default warehouse, or the only active one.
  /// Never replaces a warehouse the user picked; failures leave the picker.
  Future<void> preselectDefaultWarehouse() async {
    final list = listWarehouses;
    if (list == null ||
        warehouse != null ||
        !editable ||
        !can(type.permission)) {
      return;
    }
    final generation = ++_preselect;
    final response = await read(
      'create-default-warehouse',
      () => list(
        const WarehouseQuery(
          active: true,
          size: 100,
          sortBy: 'name',
          direction: 'asc',
        ),
      ),
    );
    if (generation != _preselect ||
        warehouse != null ||
        !editable ||
        !can(type.permission)) {
      return;
    }
    if (response case Success(value: final page)) {
      final active = page.content.where((w) => w.active).toList();
      final choice =
          active.where((w) => w.isDefault).firstOrNull ??
          (page.totalElements == 1 && active.length == 1
              ? active.single
              : null);
      if (choice == null) return;
      warehouse = choice;
      _autoWarehouse = true;
      changed();
    }
  }

  void setNote(String value) {
    if (editable) {
      note = value;
    }
  }

  Result<void> put(
    InventoryBalance ingredient,
    StockLineInput input, {
    int? index,
  }) {
    if (!editable || !can(type.permission)) {
      return Error(InventoryController.denied);
    }
    final errors = StockDocumentValidation.line(type, input);
    if (ingredient.warehouseId != warehouse?.id ||
        ingredient.stockItemId != input.stockItemId ||
        type == StockDocumentType.receipt && !ingredient.ingredientActive) {
      errors['ingredientId'] = currentL10n.invErrItemMismatch;
    }
    if (index != null && (index < 0 || index >= _lines.length)) {
      errors['items'] = currentL10n.invErrLineNotFound;
    }
    if (_lines.indexed.any(
      (row) => row.$1 != index && row.$2.input.stockItemId == input.stockItemId,
    )) {
      errors['ingredientId'] = currentL10n.invErrItemAlreadyInDoc;
    }
    if (index == null && _lines.length >= StockDocumentValidation.maxLines) {
      errors['items'] = currentL10n.errStockDocumentLineLimitExceeded;
    }
    if (errors.isEmpty) {
      errors.addAll(
        StockDocumentValidation.draftTotals(
          _lines.map((r) => r.input).toList(),
          input,
          index: index,
        ),
      );
    }
    if (errors.isNotEmpty) return Error(InventoryController.invalid(errors));
    final row = StockDraftLine(ingredient, input);
    if (index == null) {
      _lines.add(row);
    } else {
      _lines[index] = row;
    }
    failure = null;
    changed();
    return const Success(null);
  }

  void remove(int index) {
    if (editable &&
        can(type.permission) &&
        index >= 0 &&
        index < _lines.length) {
      _lines.removeAt(index);
      changed();
    }
  }

  Future<Result<StockDocumentDetail>> save() async {
    if (!can(type.permission) || busy || result != null) {
      return Error(InventoryController.denied);
    }
    if (intent == null) {
      final input = CreateStockDocumentInput(
        type: type,
        warehouseId: warehouse?.id ?? '',
        note: note,
        items: _lines.map((r) => r.input).toList(),
      );
      final errors = StockDocumentValidation.create(input);
      if (errors.isNotEmpty) {
        failure = InventoryController.invalid(errors);
        changed();
        return Error(failure!);
      }
      checking = true;
      changed();
      final checked = await read(
        'create-warehouse',
        () => getWarehouse(input.warehouseId),
      );
      if (!current) return Error(InventoryController.denied);
      checking = false;
      if (checked case Error(failure: final f)) {
        failure = f;
        changed();
        return Error(f);
      }
      final fresh = (checked as Success<Warehouse>).value;
      if (!fresh.active || fresh.id != input.warehouseId) {
        failure = InventoryController.invalid({
          'warehouseId': currentL10n.invErrWarehouseInactiveOrInvalid,
        });
        changed();
        return Error(failure!);
      }
      intent = StockCreateIntent(keys.next(), input);
    }
    final pending = intent!;
    if (!can(pending.input.type.permission) ||
        !events.lock(InventoryEvents.stockCreateKey)) {
      return Error(InventoryController.busy);
    }
    failure = null;
    changed();
    try {
      // Intentionally separate from base mutate: an uncertain creation can replay
      // only this immutable intent and key, never a new creation payload.
      final response = await create(pending.key, pending.input);
      if (!can(pending.input.type.permission)) {
        return Error(InventoryController.denied);
      }
      switch (response) {
        case Success(value: final value):
          if (value.type != pending.input.type ||
              value.warehouseId != pending.input.warehouseId) {
            throw const FormatException('Wrong create response');
          }
          result = value;
          intent = null;
          failure = null;
          events.resolve(InventoryEvents.stockCreateKey);
          events.emit(
            InventoryChange(
              InventoryChangeKind.document,
              value.warehouseId,
              documentId: value.id,
            ),
          );
          if (value.status == StockDocumentStatus.confirmed) {
            events.emit(
              InventoryChange(
                InventoryChangeKind.balance,
                value.warehouseId,
                documentId: value.id,
              ),
            );
            if (current && value.type == StockDocumentType.receipt) {
              onReceiptApplied?.call();
            }
          }
        case Error(failure: final error):
          failure = error;
          await report(error);
          if (!current) return Error(InventoryController.denied);
          if (InventoryController.unknown(error) ||
              error.code == 'IDEMPOTENCY_KEY_REUSED') {
            events.requireVerification(InventoryEvents.stockCreateKey, error);
          } else {
            intent = null;
          }
      }
      return response;
    } catch (_) {
      if (current) {
        failure = InventoryController.invalidResponse;
        events.requireVerification(InventoryEvents.stockCreateKey, failure!);
      }
      return Error(InventoryController.invalidResponse);
    } finally {
      if (current) {
        events.unlock(InventoryEvents.stockCreateKey);
        changed();
      }
    }
  }

  /// Explicit UI acknowledgement after examining existing documents, never automatic.
  void acknowledgeKeyConflict() {
    if (!current || busy || failure?.code != 'IDEMPOTENCY_KEY_REUSED') return;
    intent = null;
    failure = null;
    events.resolve(InventoryEvents.stockCreateKey);
    changed();
  }
}
