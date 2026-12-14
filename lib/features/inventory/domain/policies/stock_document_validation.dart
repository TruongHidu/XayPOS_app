import '../entities/stock_document.dart';
import '../entities/stock_inputs.dart';
import '../entities/stock_numbers.dart';

abstract final class StockDocumentValidation {
  static const int maxLines = 100;
  static final BigInt _maxTotalQuantity = BigInt.parse('9999999999999999');
  static final BigInt _maxTotalCostCents = BigInt.parse('999999999999999999');

  static Map<String, String> revisedTotals(
    StockDocumentDetail document,
    StockLineInput replacement, {
    String? itemId,
  }) {
    var quantity = BigInt.zero, cost = BigInt.zero;
    for (final row in document.items) {
      if (row.id == itemId) continue;
      quantity += BigInt.from(row.quantity.scaled);
      cost += row.totalCost.cents;
    }
    quantity += BigInt.from(replacement.quantity.scaled);
    if (replacement.unitCost != null) {
      cost += stockLineCost(replacement.quantity, replacement.unitCost!).cents;
    }
    return {
      if (quantity > _maxTotalQuantity)
        'quantity': 'Tổng số lượng vượt giới hạn lưu trữ của chứng từ.',
      if (cost > _maxTotalCostCents)
        'unitCost': 'Tổng giá trị vượt giới hạn lưu trữ của chứng từ.',
    };
  }

  static Map<String, String> draftTotals(
    List<StockLineInput> existing,
    StockLineInput replacement, {
    int? index,
  }) {
    var quantity = BigInt.zero, cost = BigInt.zero;
    for (var i = 0; i < existing.length; i++) {
      if (i == index) continue;
      final row = existing[i];
      quantity += BigInt.from(row.quantity.scaled);
      if (row.unitCost != null) {
        cost += stockLineCost(row.quantity, row.unitCost!).cents;
      }
    }
    quantity += BigInt.from(replacement.quantity.scaled);
    if (replacement.unitCost != null) {
      cost += stockLineCost(replacement.quantity, replacement.unitCost!).cents;
    }
    return {
      if (quantity > _maxTotalQuantity)
        'quantity': 'Tổng số lượng vượt giới hạn lưu trữ của chứng từ.',
      if (cost > _maxTotalCostCents)
        'unitCost': 'Tổng giá trị vượt giới hạn lưu trữ của chứng từ.',
    };
  }

  static Map<String, String> line(StockDocumentType type, StockLineInput line) {
    final errors = <String, String>{};
    if (line.stockItemId.trim().isEmpty) {
      errors['ingredientId'] = 'Chọn hàng hóa.';
    }
    if (line.quantity.scaled <= 0) {
      errors['quantity'] = 'Số lượng phải lớn hơn 0.';
    }
    final unitCost = line.unitCost;
    if (type == StockDocumentType.receipt) {
      if (unitCost == null) {
        errors['unitCost'] = 'Vui lòng nhập đơn giá nhập kho.';
      } else if (unitCost.isZero && !line.allowZeroCost) {
        errors['allowZeroCost'] =
            'Đơn giá nhập bằng 0đ cần được xác nhận (hàng tặng/0đ) trước khi lưu.';
      }
    }
    if (unitCost != null && !unitCost.validUnitCost) {
      errors['unitCost'] = 'Đơn giá tối đa 999999999999.99.';
    }
    if ((type == StockDocumentType.adjustment) != (line.direction != null)) {
      errors['adjustmentDirection'] =
          'Chọn hướng tăng/giảm đúng loại chứng từ.';
    }
    if ((line.note?.length ?? 0) > 1000) {
      errors['note'] = 'Ghi chú dòng tối đa 1000 ký tự.';
    }
    if (errors.isEmpty && unitCost != null) {
      try {
        stockLineCost(line.quantity, unitCost);
      } on FormatException catch (e) {
        errors['unitCost'] = e.message;
      }
    }
    return errors;
  }

  static Map<String, String> create(CreateStockDocumentInput input) {
    final errors = <String, String>{};
    if (input.warehouseId.trim().isEmpty) errors['warehouseId'] = 'Chọn kho.';
    if ((input.note?.length ?? 0) > 2000) {
      errors['note'] = 'Ghi chú tối đa 2000 ký tự.';
    }
    if (input.items.length > maxLines) {
      errors['items'] = 'Mỗi phiếu kho thủ công chỉ được tối đa 100 mặt hàng.';
    }
    if (input.items.map((r) => r.stockItemId).toSet().length !=
        input.items.length) {
      errors['items'] = 'Mỗi hàng hóa chỉ xuất hiện một lần.';
    }
    var quantityTotal = BigInt.zero;
    var total = BigInt.zero;
    for (var i = 0; i < input.items.length; i++) {
      final row = input.items[i], failures = line(input.type, input.items[i]);
      for (final e in failures.entries) {
        errors['items[$i].${e.key}'] = e.value;
      }
      if (failures.isEmpty) {
        quantityTotal += BigInt.from(row.quantity.scaled);
        if (row.unitCost != null) {
          total += stockLineCost(row.quantity, row.unitCost!).cents;
        }
      }
    }
    if (quantityTotal > _maxTotalQuantity) {
      errors['items'] = 'Tổng số lượng vượt giới hạn chứng từ.';
    } else if (total > _maxTotalCostCents) {
      errors['items'] = 'Tổng giá trị vượt giới hạn chứng từ.';
    }
    return errors;
  }
}
