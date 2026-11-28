import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../domain/entities/inventory_entities.dart';
import '../widgets/inventory_widgets.dart';
import '../widgets/warehouse_picker.dart';
import '../widgets/warehouse_form.dart';
import '../widgets/warehouse_list.dart';
import '../widgets/inventory_balance_list.dart';
import '../widgets/stock_document_list.dart';
import '../widgets/inventory_transaction_list.dart';
import '../widgets/inventory_alert_list.dart';
import '../widgets/stock_audit_list.dart';

/// Shared presentation layout; only the selected function's content is mounted.
class InventorySectionScreen extends ConsumerWidget {
  const InventorySectionScreen({
    super.key,
    required this.section,
    this.lowStockOnly = false,
  });
  final InventorySection section;

  /// Opens Tồn kho already narrowed to low-stock rows in every warehouse.
  final bool lowStockOnly;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scope = ref.watch(inventoryScopeProvider);
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canInventory(session, 'INVENTORY_VIEW')) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Bạn cần quyền xem kho và tính năng quản lý tồn kho để mở màn hình này.',
          ),
        ),
      );
    }
    final allowed = switch (section) {
      InventorySection.alerts => AccessPolicy.canViewInventoryAlerts(session),
      InventorySection.audits => AccessPolicy.canViewStockAudits(session),
      _ => !lowStockOnly || AccessPolicy.canViewInventoryAlerts(session),
    };
    if (!allowed) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Bạn chưa có quyền hoặc tính năng cho mục kho này.'),
        ),
      );
    }
    return _InventoryWorkspace(
      key: ValueKey((scope, section, lowStockOnly)),
      section: section,
      lowStockOnly: lowStockOnly,
    );
  }
}

/// The app bar already names the section, so the page only says what it is
/// for.
enum InventorySection {
  balances('Theo dõi số lượng hàng hóa tại từng kho.'),
  warehouses('Quản lý kho hàng và kho mặc định.'),
  documents('Theo dõi phiếu nhập, xuất và điều chỉnh tồn kho.'),
  transactions('Xem lại mọi lần nhập, xuất, điều chỉnh và tiêu thụ hàng hóa.'),
  alerts('Theo dõi và xử lý các đợt cảnh báo tồn kho.'),
  audits('Đối chiếu tồn thực tế và chốt kết quả kiểm kê.');

  const InventorySection(this.description);
  final String description;
}

class _InventoryWorkspace extends ConsumerStatefulWidget {
  const _InventoryWorkspace({
    super.key,
    required this.section,
    required this.lowStockOnly,
  });
  final InventorySection section;
  final bool lowStockOnly;
  @override
  ConsumerState<_InventoryWorkspace> createState() =>
      _InventoryWorkspaceState();
}

class _InventoryWorkspaceState extends ConsumerState<_InventoryWorkspace> {
  InventorySection get _tab => widget.section;

  late bool _lowOnly = widget.lowStockOnly;

  /// Tồn kho narrowed to rows at or under their threshold.
  bool get _low => _tab == InventorySection.balances && _lowOnly;

  bool _allWarehouses = true;
  Future<void> _refresh() async {
    if (_tab == InventorySection.warehouses) {
      await ref.read(warehouseListProvider).load();
      return;
    }
    if (_tab == InventorySection.alerts) {
      await ref.read(inventoryAlertListProvider).load();
      return;
    }
    if (_tab == InventorySection.audits) {
      await ref.read(stockAuditListProvider).load();
      return;
    }
    if (_tab == InventorySection.documents) {
      await ref.read(stockDocumentListProvider).load();
      return;
    }
    if (_tab == InventorySection.transactions) {
      await ref
          .read(inventoryTransactionsProvider(const StockHistoryTarget()))
          .load();
      return;
    }
    final selector = ref.read(warehouseSelectorProvider);
    final warehouse = selector.selected;
    final jobs = <Future<void>>[selector.load(), selector.refreshSelection()];
    if (_low) {
      jobs.add(ref.read(inventoryLowStockCountProvider).load());
    }
    if (_low || warehouse != null) {
      jobs.add(
        ref
            .read(
              inventoryBalancesProvider((
                warehouseId: _low && _allWarehouses ? null : warehouse?.id,
                lowStock: _low,
              )),
            )
            .load(),
      );
    }
    await Future.wait(jobs);
  }

  @override
  Widget build(BuildContext context) {
    final warehouseTab = _tab == InventorySection.balances;
    final selector = warehouseTab ? ref.watch(warehouseSelectorProvider) : null;
    final session = ref.watch(currentSessionProvider);
    final warehouse = selector?.selected;
    final lowAllowed = session?.features.contains('LOW_STOCK_ALERT') == true;
    final canFilterLow =
        warehouseTab && AccessPolicy.canViewInventoryAlerts(session);
    final documentsTab = _tab == InventorySection.documents;
    final body = RefreshIndicator(
      onRefresh: _refresh,
      child: CustomScrollView(
        key: PageStorageKey('inventory-${_tab.name}'),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          // Chứng từ kho starts at its search bar; creation moves to the FAB.
          if (!documentsTab)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 4, 12),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            _tab.description,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ),
                        // Less frequent stock pages open from Tồn kho, under
                        // labelled entries instead of bare icons.
                        if (warehouseTab)
                          _BalancesMenu(onRefresh: _refresh)
                        // These lists carry their own reload button.
                        else if (_tab != InventorySection.transactions)
                          IconButton(
                            tooltip: 'Tải lại kho',
                            onPressed: _refresh,
                            icon: const Icon(Icons.refresh),
                          ),
                      ],
                    ),
                    if (warehouseTab) ...[
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: _WarehouseField(
                          warehouse: warehouse,
                          onTap: () => pickInventoryWarehouse(context, ref),
                        ),
                      ),
                      if (canFilterLow) ...[
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            FilterChip(
                              avatar: const Icon(
                                Icons.warning_amber_outlined,
                                size: 18,
                              ),
                              label: const Text('Chỉ tồn thấp'),
                              selected: _lowOnly,
                              onSelected: (v) => setState(() => _lowOnly = v),
                            ),
                            if (_low)
                              FilterChip(
                                label: const Text('Tất cả kho'),
                                selected: _allWarehouses,
                                onSelected: (v) =>
                                    setState(() => _allWarehouses = v),
                              ),
                          ],
                        ),
                      ],
                      if (selector?.loading == true && warehouse == null)
                        const Padding(
                          padding: EdgeInsets.only(top: 12, right: 12),
                          child: LinearProgressIndicator(),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: InventoryFailurePanel(
                          failure:
                              selector?.failure ?? selector?.selectionFailure,
                          retry: selector?.loading == true
                              ? null
                              : () => Future.wait([
                                  selector!.load(),
                                  selector.refreshSelection(),
                                ]),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          SliverPadding(
            // Documents: room above for the missing header, below for the FAB.
            padding: documentsTab
                ? const EdgeInsets.fromLTRB(16, 16, 16, 88)
                : _tab == InventorySection.warehouses ||
                      _tab == InventorySection.audits
                ? const EdgeInsets.fromLTRB(16, 4, 16, 88)
                : const EdgeInsets.fromLTRB(16, 4, 16, 24),
            sliver: SliverToBoxAdapter(
              child: _tab == InventorySection.alerts
                  ? const InventoryAlertList()
                  : _tab == InventorySection.audits
                  ? const StockAuditList()
                  : _tab == InventorySection.documents
                  ? const StockDocumentList()
                  : _tab == InventorySection.transactions
                  ? const InventoryTransactionList()
                  : _tab == InventorySection.warehouses
                  ? const WarehouseList()
                  : _low && !lowAllowed
                  ? const Text('Tính năng cảnh báo tồn thấp chưa khả dụng.')
                  : (_low && _allWarehouses || warehouse != null)
                  ? InventoryBalanceList(
                      key: ValueKey((warehouse?.id, _low, _allWarehouses)),
                      target: (
                        warehouseId: _low && _allWarehouses
                            ? null
                            : warehouse?.id,
                        lowStock: _low,
                      ),
                      warehouseActive: _low && _allWarehouses
                          ? null
                          : warehouse?.active,
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Text(
                        selector?.loading == true
                            ? 'Đang tải danh sách kho…'
                            : selector?.initial == false &&
                                  selector?.totalElements == 0 &&
                                  selector?.query.q.isEmpty == true
                            ? 'Chưa có kho nào. Bấm nút “Quản lý kho” ở trên để tạo kho đầu tiên.'
                            : 'Bấm “Chọn kho” để xem tồn.',
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
    final canAddWarehouse =
        _tab == InventorySection.warehouses &&
        AccessPolicy.canInventory(session, 'WAREHOUSE_CREATE');
    if (documentsTab) {
      return Scaffold(
        floatingActionButton: const StockDocumentCreateFab(),
        body: body,
      );
    }
    if (_tab == InventorySection.audits) {
      return Scaffold(
        floatingActionButton: const StockAuditCreateFab(),
        body: body,
      );
    }
    if (canAddWarehouse) {
      // Adding a warehouse is the corner "+", like every other list.
      return Scaffold(
        floatingActionButton: FloatingActionButton(
          tooltip: 'Thêm kho',
          onPressed: () async {
            final result = await showInventoryDialog<Warehouse>(
              context,
              ref,
              permission: 'WAREHOUSE_CREATE',
              child: const WarehouseForm(),
            );
            if (context.mounted && result != null) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Đã tạo kho.')));
            }
          },
          child: const Icon(Icons.add),
        ),
        body: body,
      );
    }
    return body;
  }
}

/// Tồn kho's "⋮": reload, and the two pages that open from here.
class _BalancesMenu extends StatelessWidget {
  const _BalancesMenu({required this.onRefresh});
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
    tooltip: 'Thao tác khác',
    icon: const Icon(Icons.more_vert),
    onSelected: (value) {
      switch (value) {
        case 'refresh':
          onRefresh();
        case 'transactions':
          context.push(AppRoutes.inventoryTransactions);
        case 'warehouses':
          context.push(AppRoutes.inventoryWarehouses);
      }
    },
    itemBuilder: (_) => const [
      PopupMenuItem(
        value: 'refresh',
        child: ListTile(leading: Icon(Icons.refresh), title: Text('Làm mới')),
      ),
      PopupMenuItem(
        value: 'transactions',
        child: ListTile(
          leading: Icon(Icons.history),
          title: Text('Biến động kho'),
        ),
      ),
      PopupMenuItem(
        value: 'warehouses',
        child: ListTile(
          leading: Icon(Icons.store_outlined),
          title: Text('Quản lý kho'),
        ),
      ),
    ],
  );
}

/// The chosen warehouse as a full-width field that opens the old selector.
class _WarehouseField extends StatelessWidget {
  const _WarehouseField({required this.warehouse, required this.onTap});
  final Warehouse? warehouse;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final w = warehouse;
    return Semantics(
      button: true,
      label: w == null ? 'Chọn kho' : 'Kho đang xem: ${w.name}. Đổi kho',
      excludeSemantics: true,
      child: InkWell(
        key: const ValueKey('inventory-warehouse-field'),
        onTap: onTap,
        borderRadius: AppRadius.buttonAll,
        child: InputDecorator(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.warehouse_outlined),
            suffixIcon: Icon(Icons.expand_more),
            border: OutlineInputBorder(borderRadius: AppRadius.buttonAll),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
          ),
          child: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                w == null ? 'Chọn kho' : '${w.name} · ${w.code}',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: w == null ? colors.onSurfaceVariant : null,
                ),
              ),
              if (w?.isDefault == true)
                const InventoryBadge('Mặc định', positive: true),
            ],
          ),
        ),
      ),
    );
  }
}
