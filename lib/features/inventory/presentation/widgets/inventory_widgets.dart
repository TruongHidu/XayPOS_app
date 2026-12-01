import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/filter_panel_button.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/values/item_type.dart';
import '../../domain/entities/inventory_quantity.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/confirm_dialog.dart';

String inventoryItemTypeLabel(ItemType type, [AppLocalizations? l10n]) {
  final t = l10n ?? currentL10n;
  return switch (type) {
    ItemType.menuItem => t.invItemTypeMenuItem,
    ItemType.ingredient => t.invItemTypeIngredient,
  };
}

Future<T?> showInventoryDialog<T>(
  BuildContext context,
  WidgetRef ref, {
  String permission = 'INVENTORY_VIEW',
  required Widget child,
}) {
  final session = ref.read(authControllerProvider).state.session;
  if (!AccessPolicy.canInventory(session, 'INVENTORY_VIEW') ||
      !AccessPolicy.canInventory(session, permission)) {
    return Future.value();
  }
  final scope = AccessPolicy.inventoryScope(session);
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    builder: (_) =>
        InventoryScopeGuard(scope: scope, permission: permission, child: child),
  );
}

class InventoryScopeGuard extends ConsumerWidget {
  const InventoryScopeGuard({
    super.key,
    required this.scope,
    required this.permission,
    required this.child,
  });
  final Object? scope;
  final String permission;
  final Widget child;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (scope != AccessPolicy.inventoryScope(session) ||
        !AccessPolicy.canInventory(session, 'INVENTORY_VIEW') ||
        !AccessPolicy.canInventory(session, permission)) {
      final route = ModalRoute.of(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && route?.isActive == true) {
          Navigator.of(context).removeRoute(route!);
        }
      });
      return const SizedBox.shrink();
    }
    return child;
  }
}

class InventoryDialogFrame extends StatelessWidget {
  const InventoryDialogFrame({
    super.key,
    required this.title,
    required this.children,
    this.actions = const [],
    this.busy = false,
    this.canClose = true,
  });
  final String title;
  final List<Widget> children, actions;
  final bool busy, canClose;
  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !busy && canClose,
    child: Dialog(
      alignment: phoneDialogAlignment(context),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      tooltip: context.l10n.commonClose,
                      onPressed: busy || !canClose
                          ? null
                          : () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                if (busy) const LinearProgressIndicator(),
                const SizedBox(height: 16),
                ...children,
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: actions,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class InventoryFailurePanel extends StatelessWidget {
  const InventoryFailurePanel({super.key, this.failure, this.retry, this.label});
  final Failure? failure;
  final VoidCallback? retry;
  final String? label;
  @override
  Widget build(BuildContext context) => failure == null
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: ErrorBanner(
            message: failure!.message,
            details: failure!.fieldErrors.values.join('\n'),
            actions: [
              if (retry != null)
                RetryButton(
                  onPressed: retry,
                  label: label ?? context.l10n.invReload,
                ),
            ],
          ),
        );
}

class InventoryBadge extends StatelessWidget {
  const InventoryBadge(
    this.label, {
    super.key,
    this.warning = false,
    this.positive = false,
  });
  final String label;
  final bool warning, positive;
  @override
  Widget build(BuildContext context) => StatusBadge(
    label: label,
    tone: warning
        ? AppTone.warning
        : positive
        ? AppTone.success
        : AppTone.neutral,
  );
}

class InventoryPaging extends StatelessWidget {
  const InventoryPaging({
    super.key,
    required this.page,
    required this.totalPages,
    required this.totalElements,
    required this.loading,
    required this.changed,
  });
  final int page, totalPages, totalElements;
  final bool loading;
  final ValueChanged<int> changed;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 8,
        children: [
          Text(l10n.invResultsCount(totalElements)),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              IconButton(
                tooltip: l10n.invPrevPage,
                onPressed: loading || page == 0
                    ? null
                    : () => changed(page - 1),
                icon: const Icon(Icons.chevron_left),
              ),
              Text(l10n.invPageOf(totalPages == 0 ? 0 : page + 1, totalPages)),
              IconButton(
                tooltip: l10n.invNextPage,
                onPressed: loading || page + 1 >= totalPages
                    ? null
                    : () => changed(page + 1),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

InputDecoration inventoryField(String label, {String? hint, String? error}) =>
    InputDecoration(
      labelText: label,
      hintText: hint,
      errorText: error,
      errorMaxLines: 3,
      border: const OutlineInputBorder(),
    );
String inventoryAmount(InventoryQuantity value, String unit) =>
    '${value.toString().replaceAll('.', ',')} $unit';

class InventoryFilters extends StatelessWidget {
  const InventoryFilters({
    super.key,
    required this.identity,
    required this.listenable,
    required this.search,
    required this.onSearch,
    required this.active,
    required this.onActive,
    required this.sortBy,
    required this.direction,
    required this.sorts,
    required this.onSort,
    required this.onDirection,
    this.warehouses = false,
  });
  final Object identity;
  final Listenable listenable;
  final String search;

  /// Read again while the filter panel is open, so these stay current.
  final bool? Function() active;
  final String Function() sortBy, direction;
  final Map<String, String> sorts;
  final bool warehouses;
  final ValueChanged<String> onSearch, onSort, onDirection;
  final ValueChanged<bool?> onActive;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget select(
      String label,
      String value,
      Map<String, String> items,
      ValueChanged<String> changed,
    ) => DropdownButtonFormField<String>(
      key: ValueKey((identity, label, value)),
      value: value,
      isExpanded: true,
      itemHeight: null,
      decoration: inventoryField(label),
      items: [
        for (final entry in items.entries)
          DropdownMenuItem(value: entry.key, child: Text(entry.value)),
      ],
      onChanged: (v) {
        if (v != null) changed(v);
      },
    );
    return SearchFilterRow(
      search: TextFormField(
        key: ValueKey(('inventory-search', identity)),
        initialValue: search,
        maxLength: 100,
        decoration: inventoryField(
          warehouses ? l10n.invSearchWarehouse : l10n.invSearchItem,
          hint: warehouses
              ? l10n.invSearchWarehouseHint
              : l10n.invSearchItemHint,
        ).copyWith(prefixIcon: const Icon(Icons.search), counterText: ''),
        onChanged: onSearch,
      ),
      filter: FilterPanelButton(
        listenable: listenable,
        title: warehouses ? l10n.invFilterWarehouse : l10n.invFilterStock,
        activeCount: () => active() == null ? 0 : 1,
        onClear: () => onActive(null),
        filters: () => [
          select(
            l10n.invStatus,
            active()?.toString() ?? 'all',
            {
              'all': l10n.commonAll,
              'true': l10n.invStatusEnabled,
              'false': l10n.invStatusDisabled,
            },
            (v) => onActive(v == 'all' ? null : v == 'true'),
          ),
          select(l10n.invSort, sortBy(), sorts, onSort),
          select(
            l10n.commonOrder,
            direction(),
            {'asc': l10n.commonAscending, 'desc': l10n.commonDescending},
            onDirection,
          ),
        ],
      ),
    );
  }
}

Future<bool> confirmInventoryDraftReload(
  BuildContext context,
  WidgetRef ref,
) {
  final l10n = context.l10n;
  return showInventoryDialog<bool>(
    context,
    ref,
    child: AppConfirmDialog(
      title: l10n.invDraftReloadTitle,
      message: l10n.invDraftReloadMessage,
      cancelLabel: l10n.invKeepDraft,
      confirmLabel: l10n.invLoadLatest,
    ),
  ).then((value) => value ?? false);
}
