import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/formatters/money_format.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/filter_panel_button.dart';
import '../../domain/entities/stock_document.dart';
import '../../domain/entities/stock_queries.dart';
import '../../domain/entities/stock_numbers.dart';
import 'inventory_widgets.dart';

String stockDocumentTypeLabel(
  StockDocumentType type, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (type) {
    StockDocumentType.receipt => t.invDocTypeReceipt,
    StockDocumentType.issue => t.invDocTypeIssue,
    StockDocumentType.adjustment => t.invDocTypeAdjustment,
  };
}

String stockDocumentStatusLabel(
  StockDocumentStatus status, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (status) {
    StockDocumentStatus.draft => t.invDocStatusDraft,
    StockDocumentStatus.confirmed => t.invDocStatusConfirmed,
    StockDocumentStatus.cancelled => t.invDocStatusCancelled,
  };
}

String adjustmentDirectionLabel(
  AdjustmentDirection direction, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (direction) {
    AdjustmentDirection.increase => t.invAdjIncrease,
    AdjustmentDirection.decrease => t.invAdjDecrease,
  };
}

String inventoryTransactionTypeLabel(
  InventoryTransactionType type, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (type) {
    InventoryTransactionType.recipeUse => t.invTxTypeRecipeUse,
    InventoryTransactionType.directUse => t.invTxTypeDirectUse,
    InventoryTransactionType.receipt => t.invTxTypeReceipt,
    InventoryTransactionType.issue => t.invTxTypeIssue,
    InventoryTransactionType.adjustmentIncrease => t.invTxTypeAdjIncrease,
    InventoryTransactionType.adjustmentDecrease => t.invTxTypeAdjDecrease,
  };
}

String inventoryTransactionSourceLabel(
  InventoryTransactionSource source, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (source) {
    InventoryTransactionSource.stockDocument => t.invTxSourceDocument,
    InventoryTransactionSource.orderItem => t.invTxSourceOrderItem,
  };
}

String stockDisplay(Object value) => value is StockMoney
    ? formatMoney(value.toString())
    : value.toString().replaceAll('.', ',');

String stockDay(DateTime value) {
  final d = value.toLocal();
  return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

const stockAuditCreateLocation = '/app/inventory/audits/new';
String stockDetailLocation(String id) =>
    '/app/inventory/stock-documents/${Uri.encodeComponent(id)}';
String stockHistoryLocation({
  String? warehouseId,
  String? ingredientId,
  String? documentId,
  String? orderId,
  String? orderItemId,
  InventoryTransactionSource? source,
  InventoryTransactionType? type,
}) => Uri(
  path: '/app/inventory/transactions',
  queryParameters: {
    if (warehouseId != null) 'warehouseId': warehouseId,
    if (ingredientId != null) 'ingredientId': ingredientId,
    if (documentId != null) 'documentId': documentId,
    if (orderId != null) 'orderId': orderId,
    if (orderItemId != null) 'orderItemId': orderItemId,
    if (source != null) 'sourceType': source.code,
    if (type != null) 'transactionType': type.code,
  },
).toString();

class StockStatusBadge extends StatelessWidget {
  const StockStatusBadge(this.status, {super.key});
  final StockDocumentStatus status;
  @override
  Widget build(BuildContext context) => InventoryBadge(
    stockDocumentStatusLabel(status, context.l10n),
    warning: status == StockDocumentStatus.draft,
    positive: status == StockDocumentStatus.confirmed,
  );
}

class StockSelect extends StatelessWidget {
  const StockSelect({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.changed,
    this.enabled = true,
  });
  final String label, value;
  final Map<String, String> items;
  final ValueChanged<String> changed;
  final bool enabled;
  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
    key: ValueKey((label, value)),
    value: value,
    isExpanded: true,
    itemHeight: null,
    decoration: inventoryField(label),
    items: [
      for (final e in items.entries)
        DropdownMenuItem(value: e.key, child: Text(e.value)),
    ],
    onChanged: !enabled
        ? null
        : (v) {
            if (v != null) changed(v);
          },
  );
}

class StockFilterLayout extends StatelessWidget {
  const StockFilterLayout({
    super.key,
    required this.listenable,
    required this.title,
    required this.search,
    required this.activeCount,
    required this.filters,
    this.onClear,
    this.onRefresh,
  });
  final Listenable listenable;
  final String title;
  final Widget search;
  final int Function() activeCount;
  final List<Widget> Function() filters;
  final VoidCallback? onClear, onRefresh;
  @override
  Widget build(BuildContext context) => SearchFilterRow(
    search: search,
    filter: FilterPanelButton(
      listenable: listenable,
      title: title,
      activeCount: activeCount,
      filters: filters,
      onClear: onClear,
      onRefresh: onRefresh,
    ),
  );
}

class StockDateFilter extends ConsumerWidget {
  const StockDateFilter({
    super.key,
    required this.range,
    required this.changed,
  });
  final StockDateRange? range;
  final ValueChanged<StockDateRange?> changed;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [
        OutlinedButton.icon(
          icon: const Icon(Icons.date_range_outlined),
          label: Text(
            range?.from == null && range?.to == null
                ? l10n.invDateRangeCreated
                : range?.from == null
                ? l10n.invDateTo(stockDay(range!.to!))
                : range?.to == null
                ? l10n.invDateFrom(stockDay(range!.from!))
                : '${stockDay(range!.from!)} – ${stockDay(range!.to!)}',
          ),
          onPressed: () async {
            final scope = ref.read(inventoryScopeProvider);
            final picked = await showDateRangePicker(
              context: context,
              firstDate: DateTime(1),
              lastDate: DateTime(9999, 12, 31),
              initialDateRange: range?.from == null || range?.to == null
                  ? null
                  : DateTimeRange(
                      start: range!.from!.toLocal(),
                      end: range!.to!.toLocal(),
                    ),
              helpText: l10n.invPickCreatedDateRange,
              saveText: l10n.commonApply,
              builder: (context, child) => InventoryScopeGuard(
                scope: scope,
                permission: 'INVENTORY_VIEW',
                child: child!,
              ),
            );
            if (context.mounted &&
                picked != null &&
                scope == ref.read(inventoryScopeProvider)) {
              changed(StockDateRange.days(picked.start, picked.end));
            }
          },
        ),
        if (range != null)
          IconButton(
            tooltip: l10n.invClearDateFilter,
            onPressed: () => changed(null),
            icon: const Icon(Icons.close),
          ),
      ],
    );
  }
}

class StockPageFrame extends ConsumerWidget {
  const StockPageFrame({
    super.key,
    required this.title,
    required this.child,
    this.actions = const [],
    this.permission = 'INVENTORY_VIEW',
    this.onRefresh,
    this.showTitle = true,
  });
  final String title, permission;

  /// False when the app bar already shows [title].
  final bool showTitle;
  final Widget child;
  final List<Widget> actions;
  final Future<void> Function()? onRefresh;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canInventory(session, 'INVENTORY_VIEW') ||
        !AccessPolicy.canInventory(session, permission)) {
      return Center(child: Text(context.l10n.invNoAccessFeature));
    }
    final scroll = CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    if (showTitle)
                      Text(
                        title,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    Wrap(spacing: 8, runSpacing: 8, children: actions),
                  ],
                ),
                const SizedBox(height: 20),
                child,
              ],
            ),
          ),
        ),
      ],
    );
    return onRefresh == null
        ? scroll
        : RefreshIndicator(onRefresh: onRefresh!, child: scroll);
  }
}

Future<bool> confirmStockAction(
  BuildContext context,
  WidgetRef ref, {
  required String permission,
  required String title,
  required String message,
  required String confirm,
}) async =>
    await showInventoryDialog<bool>(
      context,
      ref,
      permission: permission,
      child: Builder(
        builder: (dialogContext) => InventoryDialogFrame(
          title: title,
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(dialogContext.l10n.commonBack),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(confirm),
            ),
          ],
          children: [Text(message)],
        ),
      ),
    ) ??
    false;
