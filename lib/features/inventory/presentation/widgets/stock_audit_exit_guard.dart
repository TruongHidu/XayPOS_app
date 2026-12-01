import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import 'inventory_widgets.dart';
import 'stock_audit_widgets.dart';

/// Used by GoRoute.onExit, so AppShell menu navigation has the same protection
/// as Back. Leaving with retention is explicit and never changes server data.
Future<bool> confirmStockAuditExit(
  BuildContext context,
  Ref ref,
  String? auditId,
) async {
  final session = ref.read(authControllerProvider).state.session;
  if (!AccessPolicy.canViewStockAudits(session)) return true;
  final scope = AccessPolicy.inventoryScope(session);
  final detail = auditId == null
      ? null
      : ref.read(stockAuditDetailProvider(auditId));
  final create = auditId == null ? ref.read(stockAuditCreateProvider) : null;
  if (detail?.busy == true || create?.busy == true) return false;
  final dirty = detail?.dirty ?? (create!.dirty && create.result == null);
  final uncertain = detail?.requiresReview ?? create!.uncertain;
  if (!dirty && !uncertain) return true;
  if (!context.mounted) return false;
  final choice = await showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      final l10n = context.l10n;
      return StockAuditScopeGuard(
        scope: scope,
        child: InventoryDialogFrame(
          title: uncertain
              ? l10n.invExitUncertainTitle
              : l10n.invExitUnsavedTitle,
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop('stay'),
              child: Text(l10n.commonStay),
            ),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop('keep'),
              child: Text(l10n.invLeaveAndKeepDraft),
            ),
            if (detail != null && detail.canSaveDrafts && !uncertain)
              FilledButton(
                onPressed: () => Navigator.of(context).pop('save'),
                child: Text(l10n.invSaveAndLeave),
              ),
            if (!uncertain)
              TextButton(
                onPressed: () => Navigator.of(context).pop('discard'),
                child: Text(l10n.invDiscardAndLeave),
              ),
          ],
          children: [
            Text(
              uncertain ? l10n.invExitUncertainBody : l10n.invExitUnsavedBody,
            ),
          ],
        ),
      );
    },
  );
  if (scope !=
      AccessPolicy.inventoryScope(
        ref.read(authControllerProvider).state.session,
      )) {
    return true;
  }
  if (choice == 'keep') return true;
  if (choice == 'discard') {
    detail?.discardDrafts();
    create?.begin();
    return true;
  }
  if (choice == 'save' && detail != null) {
    return await detail.saveDrafts() is Success;
  }
  return false;
}
