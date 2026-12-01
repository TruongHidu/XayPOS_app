import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/inventory_alert.dart';
import '../../domain/entities/inventory_instant_range.dart';
import 'inventory_widgets.dart';
import 'stock_widgets.dart';

String inventoryAlertStatusLabel(
  InventoryAlertStatus status, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (status) {
    InventoryAlertStatus.open => t.invAlertStatusOpen,
    InventoryAlertStatus.acknowledged => t.invAlertStatusAcknowledged,
    InventoryAlertStatus.resolved => t.invAlertStatusResolved,
  };
}

String inventoryAlertResolutionLabel(
  InventoryAlertResolution reason, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (reason) {
    InventoryAlertResolution.stockRecovered => t.invAlertResStockRecovered,
    InventoryAlertResolution.thresholdDisabled =>
      t.invAlertResThresholdDisabled,
    InventoryAlertResolution.warehouseInactive =>
      t.invAlertResWarehouseInactive,
    InventoryAlertResolution.warehouseDeleted => t.invAlertResWarehouseDeleted,
    InventoryAlertResolution.ingredientUntracked =>
      t.invAlertResIngredientUntracked,
    InventoryAlertResolution.ingredientDeleted =>
      t.invAlertResIngredientDeleted,
    InventoryAlertResolution.ingredientUnitChanged => t.invAlertResUnitChanged,
  };
}

String inventoryAlertLocation(String id) =>
    '/app/inventory/alerts/${Uri.encodeComponent(id)}';
String alertMoment(DateTime value) {
  final local = value.toLocal();
  return '${stockDay(local)} ${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
}

class InventoryAlertBadge extends StatelessWidget {
  const InventoryAlertBadge(this.status, {super.key});
  final InventoryAlertStatus status;
  @override
  Widget build(BuildContext context) => InventoryBadge(
    inventoryAlertStatusLabel(status, context.l10n),
    warning: status == InventoryAlertStatus.open,
    positive: status == InventoryAlertStatus.resolved,
  );
}

/// Dialogs also enforce the alert feature. The generic inventory guard alone
/// cannot protect a date picker after LOW_STOCK_ALERT is revoked.
class InventoryAlertScopeGuard extends ConsumerWidget {
  const InventoryAlertScopeGuard({
    super.key,
    required this.scope,
    required this.child,
  });
  final Object? scope;
  final Widget child;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (scope != AccessPolicy.inventoryScope(session) ||
        !AccessPolicy.canViewInventoryAlerts(session)) {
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

class InventoryAlertDateFilter extends ConsumerWidget {
  const InventoryAlertDateFilter({
    super.key,
    required this.range,
    required this.changed,
  });
  final InventoryInstantRange? range;
  final ValueChanged<InventoryInstantRange?> changed;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final from = range?.from?.toLocal(), exclusive = range?.to?.toLocal();
    // The stored end is exclusive. Subtract only for the date-picker label;
    // requests always send the original instant unchanged.
    final last = exclusive?.subtract(const Duration(microseconds: 1));
    final l10n = context.l10n;
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [
        OutlinedButton.icon(
          icon: const Icon(Icons.date_range_outlined),
          style: OutlinedButton.styleFrom(minimumSize: const Size(48, 48)),
          label: Text(
            from == null && last == null
                ? l10n.invAlertDateRange
                : from == null
                ? l10n.invDateTo(stockDay(last!))
                : last == null
                ? l10n.invDateFrom(stockDay(from))
                : '${stockDay(from)} – ${stockDay(last)}',
          ),
          onPressed: () async {
            final session = ref.read(authControllerProvider).state.session;
            if (!AccessPolicy.canViewInventoryAlerts(session)) return;
            final scope = AccessPolicy.inventoryScope(session);
            final picked = await showDateRangePicker(
              context: context,
              firstDate: DateTime(1),
              lastDate: DateTime(9999, 12, 30),
              initialDateRange: from == null || last == null
                  ? null
                  : DateTimeRange(start: from, end: last),
              helpText: l10n.invPickAlertDateRange,
              saveText: l10n.commonApply,
              builder: (_, child) =>
                  InventoryAlertScopeGuard(scope: scope, child: child!),
            );
            if (context.mounted &&
                scope == ref.read(inventoryScopeProvider) &&
                AccessPolicy.canViewInventoryAlerts(
                  ref.read(authControllerProvider).state.session,
                ) &&
                picked != null) {
              changed(InventoryInstantRange.days(picked.start, picked.end));
            }
          },
        ),
        if (range != null)
          IconButton(
            tooltip: l10n.invClearAlertDateFilter,
            onPressed: () => changed(null),
            icon: const Icon(Icons.close),
          ),
      ],
    );
  }
}
