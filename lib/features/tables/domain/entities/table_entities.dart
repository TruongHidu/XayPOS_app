enum TableStatus {
  available,
  inactive;

  String get code => name.toUpperCase();
}

enum TableSessionStatus {
  open,
  cancelled,
  closed;

  String get code => name.toUpperCase();
}

class TableArea {
  const TableArea({
    required this.id,
    required this.name,
    required this.description,
    required this.displayOrder,
    required this.active,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String name;
  final String? description;
  final int displayOrder;
  final bool active;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
}

class TableAreaSummary {
  const TableAreaSummary({
    required this.id,
    required this.name,
    required this.active,
  });
  final String id;
  final String name;
  final bool active;
}

class CurrentTableSessionSummary {
  const CurrentTableSessionSummary({
    required this.id,
    required this.sessionCode,
    required this.guestCount,
    required this.openedAt,
    required this.version,
    this.primaryTable = true,
    this.tableCount = 1,
    this.displayTableLabel,
  });
  final String id;
  final String sessionCode;
  final int guestCount;
  final DateTime openedAt;
  final int version;
  final bool primaryTable;
  final int tableCount;
  final String? displayTableLabel;

  bool get isMerged => tableCount > 1;
}

class TableSessionTable {
  const TableSessionTable({
    required this.tableId,
    required this.code,
    required this.name,
    required this.primary,
    required this.attachedAt,
  });
  final String tableId;
  final String code;
  final String name;
  final bool primary;
  final DateTime attachedAt;
}

class RestaurantTable {
  const RestaurantTable({
    required this.id,
    required this.code,
    required this.name,
    required this.capacity,
    required this.displayOrder,
    required this.status,
    required this.area,
    required this.occupied,
    required this.currentSession,
    required this.canOpen,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String code;
  final String name;
  final int capacity;
  final int displayOrder;
  final TableStatus status;
  final TableAreaSummary? area;
  final bool occupied;
  final CurrentTableSessionSummary? currentSession;
  final bool canOpen;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
}

class TableSession {
  TableSession({
    required this.id,
    required this.sessionCode,
    required this.tableId,
    required this.tableCode,
    required this.tableName,
    required this.status,
    required this.guestCount,
    required this.note,
    required this.openedBy,
    required this.openedAt,
    required this.closedBy,
    required this.closedAt,
    required this.cancelReason,
    required this.version,
    required this.createdAt,
    required this.updatedAt,
    List<TableSessionTable> tables = const [],
    this.displayTableLabel,
  }) : tables = List.unmodifiable(tables);
  final String id;
  final String sessionCode;
  final String tableId;
  final String tableCode;
  final String tableName;
  final TableSessionStatus status;
  final int guestCount;
  final String? note;
  final String openedBy;
  final DateTime openedAt;
  final String? closedBy;
  final DateTime? closedAt;
  final String? cancelReason;
  final int version;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<TableSessionTable> tables;
  final String? displayTableLabel;

  bool get isMerged => tables.length > 1;

  String get effectiveTableLabel {
    final label = displayTableLabel?.trim();
    if (label != null && label.isNotEmpty) return label;
    return tableCode;
  }
}

class TableSessionTransferResult {
  const TableSessionTransferResult({
    required this.session,
    required this.replayed,
  });

  final TableSession session;
  final bool? replayed;
}

class TableSnapshot {
  const TableSnapshot({
    required this.id,
    required this.code,
    required this.name,
  });

  final String id;
  final String code;
  final String name;
}

class TableSessionTransferHistoryEntry {
  const TableSessionTransferHistoryEntry({
    required this.id,
    required this.sessionId,
    required this.fromTable,
    required this.toTable,
    required this.actorUserId,
    required this.reason,
    required this.sessionVersionBefore,
    required this.sessionVersionAfter,
    required this.transferredAt,
  });

  final String id;
  final String sessionId;
  final TableSnapshot fromTable;
  final TableSnapshot toTable;
  final String actorUserId;
  final String? reason;
  final int sessionVersionBefore;
  final int sessionVersionAfter;
  final DateTime transferredAt;
}

class TableQrPayload {
  const TableQrPayload({
    required this.tableId,
    required this.qrToken,
    required this.qrPath,
    required this.version,
    this.menuUrl,
  });
  final String tableId;
  final String qrToken;
  final String qrPath;
  final int version;

  /// Absolute customer link encoded in the QR; null on older servers.
  final String? menuUrl;
}

class TablePage<T> {
  TablePage({
    required List<T> content,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
  }) : content = List.unmodifiable(content);
  final List<T> content;
  final int page, size, totalElements, totalPages;
}
