import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../domain/entities/stock_audit.dart';
import '../controllers/stock_audit_detail_controller.dart';
import '../widgets/inventory_widgets.dart';
import '../widgets/stock_audit_count_sheet.dart';
import '../widgets/stock_audit_widgets.dart';
import '../widgets/stock_widgets.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_status_colors.dart';

class StockAuditDetailScreen extends ConsumerWidget {
  const StockAuditDetailScreen({super.key, required this.id});
  final String id;
  Future<void> _start(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final c = ref.read(stockAuditDetailProvider(id));
    if (!c.headerEditable || c.audit?.status != StockAuditStatus.draft) return;
    if (await confirmAuditAction(
      context,
      ref,
      permission: 'STOCK_AUDIT_MANAGE',
      title: l10n.invStartAuditTitle,
      message: l10n.invStartAuditMessage(
        c.audit!.auditCode,
        c.audit!.warehouseName,
      ),
      confirm: l10n.invStartAuditAction,
    )) {
      await c.startCounting();
    }
  }

  Future<void> _confirm(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final c = ref.read(stockAuditDetailProvider(id));
    if (!c.canPost) return;
    final a = c.audit!;
    if (await confirmAuditAction(
      context,
      ref,
      permission: 'STOCK_AUDIT_CONFIRM',
      title: l10n.invConfirmAuditTitle,
      message: l10n.invConfirmAuditMessage(
        a.auditCode,
        a.warehouseName,
        a.warehouseCode,
        a.countedItemCount,
        a.itemCount,
        a.changedItemCount,
      ),
      confirm: l10n.invConfirmAuditAction,
    )) {
      await c.post();
      if (c.snapshotStale && context.mounted) await _stale(context, ref);
    }
  }

  /// Stock moved while counting: explain once, then offer the only way on.
  Future<void> _stale(BuildContext context, WidgetRef ref) async {
    final c = ref.read(stockAuditDetailProvider(id));
    if (!c.snapshotStale || c.audit?.status != StockAuditStatus.counting) {
      return;
    }
    final recount = await showStockAuditDialog<bool>(
      context,
      ref,
      child: StockAuditStaleDialog(canCancel: c.headerEditable),
    );
    if (recount != true || !context.mounted || !c.headerEditable) return;
    final response = await c.cancelAudit(null);
    if (response is Success && context.mounted) {
      context.pushReplacement(stockAuditCreateLocation);
    }
  }

  Future<void> _note(
    BuildContext context,
    WidgetRef ref, {
    bool cancel = false,
  }) async {
    final c = ref.read(stockAuditDetailProvider(id));
    if (!c.headerEditable) return;
    await showStockAuditDialog<bool>(
      context,
      ref,
      permission: 'STOCK_AUDIT_MANAGE',
      child: _AuditNoteEditor(
        auditId: id,
        cancel: cancel,
        initial: cancel ? '' : c.headerNoteDraft ?? c.audit!.note ?? '',
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canViewStockAudits(session)) {
      return Center(child: Text(l10n.invNoAuditViewPerm));
    }
    final c = ref.watch(stockAuditDetailProvider(id)), a = c.audit;
    final page = StockAuditPageFrame(
      title: a?.auditCode ?? l10n.invAuditDetailTitle,
      onRefresh: c.load,
      actions: [
        IconButton(
          tooltip: l10n.invReloadAuditKeepDraftTooltip,
          onPressed: c.busy || c.loading ? null : c.load,
          icon: const Icon(Icons.refresh),
        ),
        if (c.headerEditable && a?.status == StockAuditStatus.draft)
          FilledButton.icon(
            onPressed: () => _start(context, ref),
            icon: const Icon(Icons.play_arrow),
            label: Text(l10n.invStartAuditAction),
          ),
        // Less frequent, and cancelling is not undone: kept apart from the
        // main button.
        if (c.headerEditable)
          PopupMenuButton<String>(
            tooltip: l10n.invAuditSessionActionsTooltip,
            icon: const Icon(Icons.more_vert),
            onSelected: (v) => _note(context, ref, cancel: v == 'cancel'),
            itemBuilder: (menuContext) => [
              PopupMenuItem(
                value: 'note',
                child: ListTile(
                  leading: const Icon(Icons.edit_note),
                  title: Text(l10n.invEditNote),
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 'cancel',
                child: ListTile(
                  leading: Icon(
                    Icons.cancel_outlined,
                    color: Theme.of(menuContext).colorScheme.error,
                  ),
                  title: Text(
                    l10n.invCancelAuditSession,
                    style: TextStyle(
                      color: Theme.of(menuContext).colorScheme.error,
                    ),
                  ),
                  subtitle: Text(l10n.invCancelAuditSubtitle),
                ),
              ),
            ],
          ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (c.loading || c.busy) const LinearProgressIndicator(),
          InventoryFailurePanel(
            failure: c.failure,
            retry: c.busy
                ? null
                : c.requiresReview
                ? c.verify
                : c.load,
          ),
          if (c.notice != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                c.notice!,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          if (c.requiresReview) _AuditReview(controller: c),
          if (c.snapshotStale && a?.status == StockAuditStatus.counting)
            StockAuditStaleNotice(onOpen: () => _stale(context, ref)),
          if (a != null) ...[
            if (a.status == StockAuditStatus.cancelled ||
                a.status == StockAuditStatus.confirmed)
              _ClosedBanner(audit: a),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        StockAuditStatusBadge(a.status),
                        InventoryBadge(
                          l10n.invChangedLinesBadge(a.changedItemCount),
                          warning: a.changedItemCount > 0,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${a.warehouseName} · ${a.warehouseCode}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    _CountProgress(audit: a),
                    const SizedBox(height: 8),
                    if (a.note != null) Text(a.note!),
                    for (final (label, at, by) in [
                      (l10n.invAuditEventCreated, a.createdAt, a.createdBy),
                      if (a.startedAt != null)
                        (l10n.invAuditEventStarted, a.startedAt!, a.startedBy),
                      if (a.confirmedAt != null)
                        (
                          l10n.invAuditEventConfirmed,
                          a.confirmedAt!,
                          a.confirmedBy,
                        ),
                      if (a.cancelledAt != null)
                        (
                          l10n.invAuditEventCancelled,
                          a.cancelledAt!,
                          a.cancelledBy,
                        ),
                    ])
                      Text(
                        '$label ${formatLocalDate(at)} · ${_shortId(by)}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    if (a.status == StockAuditStatus.confirmed) ...[
                      const SizedBox(height: 12),
                      if (a.adjustmentDocumentId != null)
                        OutlinedButton.icon(
                          onPressed: () => context.push(
                            stockDetailLocation(a.adjustmentDocumentId!),
                          ),
                          icon: const Icon(Icons.receipt_long_outlined),
                          label: Text(
                            l10n.invViewAdjustmentDoc(
                              a.adjustmentDocumentCode ?? '',
                            ),
                          ),
                        )
                      else
                        Text(l10n.invAuditNoAdjustmentNeeded),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (a.status == StockAuditStatus.draft)
              Text(l10n.invAuditDraftNoSheetHint)
            else ...[
              if (a.status == StockAuditStatus.counting &&
                  c.stockMayHaveChanged &&
                  !c.snapshotStale)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(l10n.invAuditStockMovedHint),
                ),
              StockAuditCountSheet(auditId: id),
            ],
          ],
        ],
      ),
    );
    final counting = a?.status == StockAuditStatus.counting;
    final showBar = c.dirty || (counting && c.canConfirm);
    return Column(
      children: [
        Expanded(child: page),
        if (showBar && a != null)
          _AuditBar(
            audit: a,
            controller: c,
            onConfirm: counting && c.canConfirm
                ? (c.canPost ? () => _confirm(context, ref) : null)
                : null,
            showConfirm: counting && c.canConfirm,
          ),
      ],
    );
  }
}

String _shortId(String? id) {
  if (id == null || id.isEmpty) return '—';
  return id.length > 16
      ? '${id.substring(0, 8)}…${id.substring(id.length - 6)}'
      : id;
}

/// "Đã đếm 1/3" as a number and a labelled bar.
class _CountProgress extends StatelessWidget {
  const _CountProgress({required this.audit});
  final StockAuditDetail audit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final a = audit;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.invCountedProgress(a.countedItemCount, a.itemCount),
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        if (a.itemCount > 0) ...[
          const SizedBox(height: 6),
          Semantics(
            label: l10n.invCountedProgressSemantics(
              a.countedItemCount,
              a.itemCount,
            ),
            excludeSemantics: true,
            child: ClipRRect(
              borderRadius: AppRadius.pillAll,
              child: LinearProgressIndicator(
                value: a.countedItemCount / a.itemCount,
                minHeight: 8,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Says plainly that a closed session is read only.
class _ClosedBanner extends StatelessWidget {
  const _ClosedBanner({required this.audit});
  final StockAuditDetail audit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cancelled = audit.status == StockAuditStatus.cancelled;
    final at = cancelled ? audit.cancelledAt : audit.confirmedAt;
    final tone = context.tone(cancelled ? AppTone.neutral : AppTone.success);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: tone.background,
          border: Border.all(color: tone.border),
          borderRadius: AppRadius.mdAll,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                cancelled ? Icons.cancel_outlined : Icons.check_circle_outline,
                color: tone.foreground,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${cancelled ? l10n.invAuditSessionCancelled : l10n.invAuditSessionConfirmed}'
                      '${at == null ? '' : l10n.invAtTimeSuffix(formatLocalDate(at))}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: tone.foreground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      cancelled
                          ? l10n.invAuditCancelledReadOnly
                          : l10n.invAuditConfirmedReadOnly,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tone.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Always in reach while counting: progress, why closing is locked, unsaved
/// rows and the closing button, so nobody scrolls back up after the last row.
class _AuditBar extends StatelessWidget {
  const _AuditBar({
    required this.audit,
    required this.controller,
    required this.onConfirm,
    required this.showConfirm,
  });
  final StockAuditDetail audit;
  final StockAuditDetailController controller;
  final VoidCallback? onConfirm;
  final bool showConfirm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = controller, a = audit;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final reason = !showConfirm || c.canPost || c.snapshotStale
        ? null
        : c.dirty
        ? l10n.invAuditSaveDraftsBeforeConfirm
        : a.countedItemCount != a.itemCount
        ? l10n.invAuditUncountedRemaining
        : l10n.invAuditCannotConfirmBusy;
    return Material(
      color: colors.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: colors.outlineVariant)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (reason != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(reason, style: muted),
                  ),
                if (c.dirty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: OverflowBar(
                      alignment: MainAxisAlignment.spaceBetween,
                      overflowAlignment: OverflowBarAlignment.end,
                      spacing: 12,
                      overflowSpacing: 6,
                      children: [
                        Text(
                          '${l10n.invUnsavedLinesCount(c.dirtyCount)}${c.headerNoteDraft != null ? l10n.invUnsavedNoteSuffix : ''}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        OutlinedButton.icon(
                          key: const ValueKey('audit-save-drafts'),
                          onPressed: c.canSaveDrafts ? c.saveDrafts : null,
                          icon: const Icon(Icons.save_outlined),
                          label: Text(l10n.invSaveDrafts),
                        ),
                      ],
                    ),
                  ),
                if (showConfirm)
                  OverflowBar(
                    alignment: MainAxisAlignment.spaceBetween,
                    overflowAlignment: OverflowBarAlignment.end,
                    spacing: 12,
                    overflowSpacing: 6,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: l10n.invCountedProgress(
                                a.countedItemCount,
                                a.itemCount,
                              ),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text:
                                  ' · ${l10n.invChangedLinesBadge(a.changedItemCount)}',
                              style: muted,
                            ),
                          ],
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: c.busy ? null : onConfirm,
                        icon: c.busy
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.fact_check_outlined),
                        label: Text(l10n.invConfirmAuditAction),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AuditReview extends ConsumerWidget {
  const _AuditReview({required this.controller});
  final StockAuditDetailController controller;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = controller;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.invAuditReviewTitle,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(l10n.invAuditReviewMessage),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: c.busy ? null : c.verify,
                  icon: const Icon(Icons.sync),
                  label: Text(l10n.invLoadAndReconcile),
                ),
                if (c.hasCompared && c.pendingCommand == null)
                  FilledButton(
                    onPressed: c.busy ? null : c.acknowledgeReview,
                    child: Text(l10n.invReconciledContinue),
                  ),
                if (c.hasCompared &&
                    c.pendingCommand != null &&
                    {
                      StockAuditCommand.start,
                      StockAuditCommand.confirm,
                      StockAuditCommand.cancel,
                    }.contains(c.pendingCommand!.kind))
                  FilledButton(
                    onPressed: c.busy ? null : c.retryPendingTransition,
                    child: Text(l10n.invRetryExactOriginal),
                  ),
                if (c.hasCompared &&
                    c.pendingCommand != null &&
                    {
                      StockAuditCommand.counts,
                      StockAuditCommand.note,
                    }.contains(c.pendingCommand!.kind))
                  OutlinedButton(
                    onPressed: c.busy
                        ? null
                        : () async {
                            if (await confirmAuditAction(
                              context,
                              ref,
                              permission: 'STOCK_AUDIT_MANAGE',
                              title: l10n.invReconcileDraftTitle,
                              message: l10n.invReconcileDraftMessage,
                              confirm: l10n.invReconciledKeepDraft,
                            )) {
                              c.acknowledgeUnappliedPatch();
                            }
                          },
                    child: Text(l10n.invContinueEditingAfterReconcile),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AuditNoteEditor extends ConsumerStatefulWidget {
  const _AuditNoteEditor({
    required this.auditId,
    required this.initial,
    required this.cancel,
  });
  final String auditId, initial;
  final bool cancel;
  @override
  ConsumerState<_AuditNoteEditor> createState() => _AuditNoteEditorState();
}

class _AuditNoteEditorState extends ConsumerState<_AuditNoteEditor> {
  late final TextEditingController _note = TextEditingController(
    text: widget.initial,
  );
  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = ref.watch(stockAuditDetailProvider(widget.auditId));
    return InventoryDialogFrame(
      title: widget.cancel
          ? l10n.invCancelAuditDialogTitle
          : l10n.invEditAuditNoteTitle,
      busy: c.busy,
      actions: [
        if (widget.cancel)
          TextButton(
            onPressed: c.busy ? null : () => Navigator.of(context).pop(),
            child: Text(l10n.invDoNotCancel),
          ),
        FilledButton(
          style: widget.cancel
              ? FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  foregroundColor: Theme.of(context).colorScheme.onError,
                )
              : null,
          onPressed: !c.headerEditable
              ? null
              : () async {
                  final response = widget.cancel
                      ? await c.cancelAudit(_note.text)
                      : await c.saveNote(_note.text);
                  if (context.mounted && response is Success) {
                    Navigator.of(context).pop(true);
                  }
                },
          child: Text(
            widget.cancel ? l10n.invConfirmCancelAudit : l10n.invSaveNote,
          ),
        ),
      ],
      children: [
        if (widget.cancel)
          Text(
            l10n.invCancelAuditDialogBody(
              c.dirty ? l10n.invCancelAuditDirtyPart(c.dirtyCount) : '',
            ),
          ),
        const SizedBox(height: 12),
        TextField(
          controller: _note,
          enabled: !c.busy,
          minLines: 2,
          maxLines: 6,
          maxLength: 2000,
          onChanged: widget.cancel ? null : c.setHeaderNoteDraft,
          decoration: inventoryField(
            widget.cancel
                ? l10n.invCancelReasonOptionalField
                : l10n.invNoteBlankToClearField,
          ),
        ),
        InventoryFailurePanel(failure: c.failure),
        if (c.requiresReview) Text(l10n.invCloseDialogToReconcileNote),
      ],
    );
  }
}
