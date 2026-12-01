import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../widgets/inventory_widgets.dart';
import '../widgets/stock_audit_widgets.dart';

class StockAuditCreateScreen extends ConsumerWidget {
  const StockAuditCreateScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canManageStockAudits(session)) {
      return Center(child: Text(l10n.invNoAuditManagePerm));
    }
    final c = ref.watch(stockAuditCreateProvider);
    if (c.result != null) {
      return StockAuditPageFrame(
        title: l10n.invAuditCreatedTitle,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.result!.auditCode),
            StockAuditStatusBadge(c.result!.status),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.go(stockAuditLocation(c.result!.id)),
              child: Text(l10n.invOpenAuditSession),
            ),
          ],
        ),
      );
    }
    return StockAuditPageFrame(
      title: l10n.invCreateAuditTitle,
      showTitle: false,
      actions: [
        FilledButton.icon(
          onPressed: c.busy
              ? null
              : () async {
                  final response = await c.save();
                  if (!context.mounted || !c.canManage) return;
                  if (response case Success(value: final value)) {
                    context.go(stockAuditLocation(value.id));
                  }
                },
          icon: const Icon(Icons.save_outlined),
          label: Text(
            c.uncertain
                ? l10n.invRetryOriginalRequest
                : l10n.invCreateDraftSession,
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.invAuditCreateHint),
          const SizedBox(height: 16),
          if (c.busy) const LinearProgressIndicator(),
          InventoryFailurePanel(failure: c.failure),
          if (c.uncertain) ...[
            Text(l10n.invAuditCreateUncertain),
            TextButton(
              onPressed: () => context.go('/app/inventory/audits'),
              child: Text(l10n.invReconcileAuditList),
            ),
            if (c.failure?.code == 'IDEMPOTENCY_KEY_REUSED')
              OutlinedButton(
                onPressed: c.busy
                    ? null
                    : () async {
                        if (await confirmAuditAction(
                          context,
                          ref,
                          permission: 'STOCK_AUDIT_MANAGE',
                          title: l10n.invAuditConflictTitle,
                          message: l10n.invAuditConflictMessage,
                          confirm: l10n.invReconciledConfirm,
                        )) {
                          c.acknowledgeKeyConflict();
                        }
                      },
                child: Text(l10n.invReconciledKeyConflict),
              ),
          ],
          OutlinedButton.icon(
            onPressed: !c.editable
                ? null
                : () async {
                    final value = await chooseStockAuditWarehouse(
                      context,
                      ref,
                      manage: true,
                    );
                    if (!context.mounted || !c.canManage || value == null) {
                      return;
                    }
                    if (!value.active) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.invSelectActiveWarehouseSnackbar),
                        ),
                      );
                      return;
                    }
                    c.selectWarehouse(value);
                  },
            icon: const Icon(Icons.warehouse_outlined),
            label: Text(
              c.warehouse == null
                  ? l10n.invSelectActiveWarehouse
                  : '${c.warehouse!.name} · ${c.warehouse!.code}',
            ),
          ),
          if (c.failure?.fieldErrors['warehouseId'] != null)
            Text(
              c.failure!.fieldErrors['warehouseId']!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          const SizedBox(height: 16),
          TextFormField(
            key: ValueKey(('audit-create-note', c)),
            initialValue: c.note,
            enabled: c.editable,
            minLines: 2,
            maxLines: 6,
            maxLength: 2000,
            decoration: inventoryField(
              l10n.invAuditNoteField,
              error: c.failure?.fieldErrors['note'],
            ),
            onChanged: c.setNote,
          ),
        ],
      ),
    );
  }
}
