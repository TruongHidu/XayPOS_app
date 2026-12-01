import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../order/presentation/widgets/order_labels.dart';
import '../../../order/presentation/widgets/order_widgets.dart';
import '../../domain/entities/qr_request.dart';
import '../providers/qr_request_providers.dart';
import '../controllers/qr_review_controller.dart';
import 'qr_line_selection_card.dart';
import 'qr_request_format.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/ui/widgets/app_section_card.dart';
import '../../../../app/theme/app_tokens.dart';

class QrRequestReviewDialog extends ConsumerStatefulWidget {
  const QrRequestReviewDialog({
    super.key,
    required this.id,
    required this.tableName,
  });
  final String id, tableName;
  @override
  ConsumerState<QrRequestReviewDialog> createState() =>
      _QrRequestReviewDialogState();
}

class _QrRequestReviewDialogState extends ConsumerState<QrRequestReviewDialog> {
  final _reason = TextEditingController();
  bool _confirmed = false, _rejecting = false;
  QrRequestReview? _baseline;
  QrReviewController? _controller;
  @override
  void dispose() {
    _controller?.stopVisibleTimers();
    _reason.dispose();
    super.dispose();
  }

  /// No dish can or will be taken, so the request can only be rejected.
  bool _nothingTaken(QrReviewController c) =>
      c.selection?.noneAccepted == true ||
      (c.review?.canApprove == false && c.suggestedRejectReason != null);

  void _startReject(QrReviewController c) {
    final suggestion = c.suggestedRejectReason;
    if (_reason.text.trim().isEmpty && suggestion != null) {
      _reason.text = suggestion;
    }
    setState(() => _rejecting = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = ref.watch(qrReviewProvider(widget.id));
    _controller = c;
    final review = c.review;
    if (!identical(_baseline, review)) {
      _baseline = review;
      _confirmed = false;
      _rejecting = false;
    }
    final row = review?.request;
    // Takeaway menu QR: no table or seating, approval makes a new order.
    final takeaway = row?.entryType == QrEntryType.restaurant;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final partial = c.selection?.isPartial == true;
    final confirmLabel = takeaway
        ? (partial
              ? l10n.qrReviewConfirmPartialTakeaway
              : l10n.qrReviewConfirmFullTakeaway)
        : review?.context?.sessionId == null
        ? (partial
              ? l10n.qrReviewConfirmPartialOpenSession
              : l10n.qrReviewConfirmFullOpenSession)
        : (partial
              ? l10n.qrReviewConfirmPartialSession
              : l10n.qrReviewConfirmFullSession);
    return PopScope(
      canPop: !c.busy && !c.uncertain,
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 760,
            maxHeight: MediaQuery.sizeOf(context).height * .9,
          ),
          child: _ReviewLayout(
            // ── Header ──
            header: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
              child: Row(
                children: [
                  Icon(Icons.qr_code_2, color: colors.primary, size: 28),
                  const SizedBox(width: 8),
                  // Wrap lets the status chip drop below a long title on
                  // narrow screens or large system text.
                  Expanded(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          takeaway
                              ? (row?.customerName?.trim().isNotEmpty == true
                                    ? l10n.qrReviewTakeawayNamedTitle(
                                        row!.customerName!.trim(),
                                      )
                                    : l10n.qrReviewTakeawayTitle)
                              : l10n.qrReviewTableTitle(widget.tableName),
                          style: theme.textTheme.titleLarge,
                        ),
                        if (row != null) _StatusChip(status: row.status),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    tooltip: l10n.qrReviewCloseTooltip,
                    onPressed: c.busy || c.uncertain
                        ? null
                        : () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            progress: c.loading || c.busy,

            // ── Body ──
            body: [
              if (review != null && row != null) ...[
                // ── Info card ──
                _SectionCard(
                  icon: Icons.info_outline,
                  title: l10n.qrReviewInfoTitle,
                  children: [
                    _InfoRow(
                      icon: Icons.tag,
                      label: l10n.qrReviewCodeLabel,
                      value: shortQrId(row.id),
                    ),
                    _InfoRow(
                      icon: Icons.schedule,
                      label: l10n.qrReviewSentAtLabel,
                      value: qrRequestTime(row.createdAt),
                    ),
                    _InfoRow(
                      icon: Icons.timer_outlined,
                      label: l10n.qrReviewExpiresLabel,
                      value: qrRequestTime(row.expiresAt),
                    ),
                    if (row.customerName?.isNotEmpty == true)
                      _InfoRow(
                        icon: Icons.person_outline,
                        label: takeaway
                            ? l10n.qrReviewPickupNameLabel
                            : l10n.qrReviewGuestLabel,
                        value: row.customerName!,
                      ),
                    if (row.customerPhone?.isNotEmpty == true)
                      _InfoRow(
                        icon: Icons.phone_outlined,
                        label: l10n.qrReviewPhoneLabel,
                        value: row.customerPhone!,
                      ),
                    if (row.note?.isNotEmpty == true)
                      _InfoRow(
                        icon: Icons.notes,
                        label: l10n.qrReviewNoteLabel,
                        value: row.note!,
                      ),
                  ],
                ),
                const SizedBox(height: 12),

                // ── Dishes ──
                // While pending, one list where staff tick what they take
                // (current price, dishes run out, reasons for the guest).
                // Afterwards, the dishes as sent and which were left out.
                if (row.status == QrRequestStatus.pending &&
                    review.quote != null &&
                    c.selection != null) ...[
                  QrLineSelectionCard(
                    key: ObjectKey(review),
                    review: review,
                    selection: c.selection!,
                    enabled: c.canApprove,
                    onAccepted: c.setLineAccepted,
                    onReason: c.setLineReason,
                    onAcceptAll: c.acceptAllAvailable,
                  ),
                  if (review.quoteChanged) ...[
                    const SizedBox(height: 8),
                    _WarningBanner(
                      icon: Icons.price_change,
                      message: l10n.qrReviewPriceChanged,
                    ),
                  ],
                ] else
                  _SectionCard(
                    icon: Icons.restaurant_menu,
                    title: l10n.qrReviewRequestedItemsTitle(row.items.length),
                    children: [
                      for (final line in row.items)
                        _ItemTile(line: line, currency: row.currency),
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: _TotalRow(
                          label: l10n.qrReviewSubmittedPriceLabel,
                          value: _money(
                            row.estimatedAmount.minorUnits,
                            row.currency,
                          ),
                        ),
                      ),
                      if (row.approvedAmount != null &&
                          row.items.any((line) => line.excluded))
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: _TotalRow(
                            label: l10n.qrReviewApprovedAmountLabel,
                            value: _money(
                              row.approvedAmount!.minorUnits,
                              row.currency,
                            ),
                          ),
                        ),
                    ],
                  ),

                // ── Pending-specific actions ──
                if (row.status == QrRequestStatus.pending) ...[
                  const SizedBox(height: 12),

                  // Context info card
                  _SectionCard(
                    icon: Icons.table_restaurant,
                    title: l10n.qrReviewActionSectionTitle,
                    children: [
                      _InfoRow(
                        icon: Icons.play_circle_outline,
                        label: l10n.qrReviewActionLabel,
                        value: takeaway
                            ? l10n.qrReviewActionNewTakeaway
                            : review.context?.sessionId == null
                            ? l10n.qrReviewActionOpenSession
                            : review.context?.order == null
                            ? l10n.qrReviewActionNewOrder
                            : l10n.qrReviewActionAppendOrder,
                      ),
                      if (review.context?.sessionId != null)
                        _InfoRow(
                          icon: Icons.groups_outlined,
                          label: l10n.qrReviewSessionLabel,
                          value:
                              '${widget.tableName}${review.context!.guestCount == null ? '' : ' · ${l10n.orderGuestsCount(review.context!.guestCount!)}'}',
                        ),
                      if (review.context?.order != null)
                        _InfoRow(
                          icon: Icons.receipt_outlined,
                          label: l10n.qrReviewCurrentOrderLabel,
                          value:
                              '${orderStatusLabel(l10n, review.context!.order!.status)} · ${_money(review.context!.order!.total.minorUnits, review.context!.order!.currency)}',
                        ),
                    ],
                  ),

                  // Warnings
                  if (row.observedSessionId == null &&
                      review.context?.sessionId != null) ...[
                    const SizedBox(height: 8),
                    _WarningBanner(
                      icon: Icons.warning_amber,
                      message: l10n.qrReviewNoPriorSessionWarn,
                    ),
                  ],
                  if (!c.pending) ...[
                    const SizedBox(height: 8),
                    _WarningBanner(
                      icon: Icons.timer_off,
                      message: l10n.qrReviewExpiredWarn,
                      isError: true,
                    ),
                  ],
                  if (!review.canApprove || review.reasonCode != null) ...[
                    const SizedBox(height: 8),
                    _WarningBanner(
                      icon: Icons.block,
                      message: qrReviewReason(review.reasonCode, l10n),
                      isError: true,
                    ),
                  ],
                  if (c.localBlocked) ...[
                    const SizedBox(height: 8),
                    _WarningBanner(
                      icon: Icons.lock_outline,
                      message: l10n.qrReviewLocalBlockedWarn,
                    ),
                  ],
                  if (!c.canApprove &&
                      review.canApprove &&
                      !c.busy &&
                      !c.loading &&
                      !c.needsReload &&
                      c.pending &&
                      !c.localBlocked) ...[
                    const SizedBox(height: 8),
                    _WarningBanner(
                      icon: Icons.no_accounts,
                      message: l10n.qrReviewNoPermissionWarn,
                      isError: true,
                    ),
                  ],

                  // ── Confirm switch (replaces checkbox) ──
                  if (!_rejecting && !_nothingTaken(c)) ...[
                    const SizedBox(height: 12),
                    Card(
                      color: _confirmed
                          ? colors.primaryContainer
                          : colors.surfaceContainerHighest,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.mdAll,
                        side: BorderSide(
                          color: _confirmed
                              ? colors.primary
                              : colors.outlineVariant,
                          width: _confirmed ? 1.5 : 1,
                        ),
                      ),
                      child: SwitchListTile.adaptive(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        value: _confirmed,
                        onChanged: c.canApprove
                            ? (v) => setState(() => _confirmed = v)
                            : null,
                        secondary: Icon(
                          _confirmed
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                          color: _confirmed ? colors.primary : colors.outline,
                        ),
                        title: Text(
                          confirmLabel,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],

                  // ── Reject reason ──
                  if (_rejecting) ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: _reason,
                      enabled: !c.busy,
                      minLines: 2,
                      maxLines: 4,
                      maxLength: 1000,
                      decoration: InputDecoration(
                        labelText: l10n.qrReviewRejectReasonLabel,
                        helperText: l10n.qrGuestWillSeeReason,
                        hintText: l10n.qrReviewRejectReasonHint,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ],
                ],

                if (row.rejectionReason != null) ...[
                  const SizedBox(height: 8),
                  _WarningBanner(
                    icon: Icons.do_not_disturb,
                    message: l10n.qrReviewRejectReasonPrefix(
                      row.rejectionReason!,
                    ),
                    isError: true,
                  ),
                ],
                if (row.cancellationReason != null) ...[
                  const SizedBox(height: 8),
                  _WarningBanner(
                    icon: Icons.cancel_outlined,
                    message: l10n.orderCancelReasonPrefix(
                      qrReviewReason(row.cancellationReason, l10n),
                    ),
                    isError: true,
                  ),
                ],
              ],

              // ── Uncertain / reload ──
              if (c.uncertain) ...[
                const SizedBox(height: 8),
                _WarningBanner(
                  icon: Icons.help_outline,
                  message: l10n.qrReviewUncertainWarn,
                  isError: true,
                ),
              ],
              if (c.needsReload && !c.uncertain) ...[
                const SizedBox(height: 8),
                _WarningBanner(
                  icon: Icons.sync_problem,
                  message: l10n.qrReviewNeedsReloadWarn,
                ),
              ],
              OrderFailurePanel(failure: c.failure),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: c.busy || c.loading || c.coolingDown ? null : c.load,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.qrReviewReloadBtn),
              ),
            ],

            // ── Bottom action bar ──
            footer: Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: colors.outlineVariant, width: .5),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Reject button row
                  if (row?.status == QrRequestStatus.pending) ...[
                    if (_rejecting) ...[
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: c.busy
                                  ? null
                                  : () => setState(() => _rejecting = false),
                              icon: const Icon(Icons.arrow_back),
                              label: Text(l10n.commonBack),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: !c.canReject
                                  ? null
                                  : () async {
                                      final success = await c.reject(
                                        review!,
                                        _reason.text,
                                      );
                                      if (success &&
                                          context.mounted &&
                                          c.current) {
                                        Navigator.of(context).pop();
                                      }
                                    },
                              icon: const Icon(Icons.close),
                              label: Text(l10n.qrReviewConfirmRejectBtn),
                              style: FilledButton.styleFrom(
                                backgroundColor: colors.error,
                                foregroundColor: colors.onError,
                                minimumSize: const Size.fromHeight(48),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else if (_nothingTaken(c)) ...[
                      // Nothing can or will be taken: rejecting is the way.
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton.icon(
                          onPressed: !c.canReject
                              ? null
                              : () => _startReject(c),
                          icon: const Icon(Icons.block, size: 22),
                          label: Text(l10n.qrReviewRejectBtn),
                          style: FilledButton.styleFrom(
                            backgroundColor: colors.error,
                            foregroundColor: colors.onError,
                          ),
                        ),
                      ),
                    ] else ...[
                      // Approve button (full width, prominent)
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton.icon(
                          onPressed:
                              !c.canApprove || !_confirmed || !c.selectionReady
                              ? null
                              : () async {
                                  final isPartial =
                                      c.selection?.isPartial == true;
                                  final success = await c.approve(
                                    review!,
                                    confirmed: _confirmed,
                                  );
                                  if (success && context.mounted && c.current) {
                                    // Taken before the dialog closes.
                                    final messenger = ScaffoldMessenger.of(
                                      context,
                                    );
                                    final router = GoRouter.maybeOf(context);
                                    final orderId = c.approval?.order.id;
                                    Navigator.of(context).pop();
                                    messenger.showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          isPartial
                                              ? l10n.qrReviewApprovedPartialSnack
                                              : takeaway
                                              ? l10n.qrReviewApprovedTakeawaySnack
                                              : l10n.qrReviewApprovedTableSnack,
                                        ),
                                        // A takeaway approval makes a new
                                        // order staff usually want to open.
                                        action:
                                            takeaway &&
                                                router != null &&
                                                orderId != null
                                            ? SnackBarAction(
                                                label: l10n.orderViewCart,
                                                onPressed: () => router.push(
                                                  '/app/takeaway/${Uri.encodeComponent(orderId)}',
                                                ),
                                              )
                                            : null,
                                      ),
                                    );
                                  }
                                },
                          icon: const Icon(Icons.check_circle, size: 22),
                          label: Text(
                            c.selection?.isPartial == true
                                ? l10n.qrReviewApprovePartialBtn(
                                    c.selection!.acceptedCount,
                                    c.selection!.totalCount,
                                  )
                                : l10n.qrReviewApproveBtn,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: OutlinedButton.icon(
                          onPressed: !c.canReject
                              ? null
                              : () => _startReject(c),
                          icon: Icon(
                            Icons.block,
                            size: 18,
                            color: c.canReject ? colors.error : null,
                          ),
                          label: Text(
                            l10n.qrReviewRejectBtn,
                            style: TextStyle(
                              color: c.canReject ? colors.error : null,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: c.canReject
                                  ? colors.error.withValues(alpha: .5)
                                  : colors.outlineVariant,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pins header and actions around a scrolling body when there is room; when
/// height is short (keyboard open, large system text) everything scrolls so
/// the fixed parts never squeeze the content away.
class _ReviewLayout extends StatelessWidget {
  const _ReviewLayout({
    required this.header,
    required this.progress,
    required this.body,
    required this.footer,
  });
  final Widget header, footer;
  final bool progress;
  final List<Widget> body;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      const padding = EdgeInsets.fromLTRB(16, 8, 16, 16);
      // Header and actions grow with system text, so the threshold does too.
      final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
      if (box.maxHeight < 360 * scale) {
        // Not lazy: the action buttons must exist even while scrolled away.
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              header,
              if (progress) const LinearProgressIndicator(),
              Padding(
                padding: padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: body,
                ),
              ),
              footer,
            ],
          ),
        );
      }
      return Column(
        children: [
          header,
          if (progress) const LinearProgressIndicator(),
          Expanded(
            child: ListView(padding: padding, children: body),
          ),
          footer,
        ],
      );
    },
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Private helpers
// ─────────────────────────────────────────────────────────────────────────────

String _money(int minor, String currency) =>
    orderMoney(BigInt.from(minor), currency: currency);

/// Status chip shown in the dialog header.
class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final QrRequestStatus status;

  @override
  Widget build(BuildContext context) => StatusBadge(
    label: qrRequestStatusLabel(context.l10n, status),
    tone: switch (status) {
      QrRequestStatus.pending => AppTone.warning,
      QrRequestStatus.approved => AppTone.success,
      QrRequestStatus.rejected => AppTone.danger,
      QrRequestStatus.cancelled => AppTone.neutral,
    },
  );
}

/// A card that groups a section with an icon + title header.
class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.children,
  });
  final IconData icon;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => AppSectionCard(
    title: title,
    icon: icon,
    compact: true,
    padding: const EdgeInsets.all(12),
    margin: const EdgeInsets.all(4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    ),
  );
}

/// A label/amount pair that wraps the amount below on narrow widths.
class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleSmall;
    // Full width so spaceBetween pushes the amount to the right edge.
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 12,
        children: [
          Text(label, style: style),
          Text(value, style: style?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// A label-value row with an icon, used inside _SectionCard.
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label, value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: Theme.of(context).colorScheme.outline),
        const SizedBox(width: 6),
        SizedBox(
          width: 72,
          child: Text(
            label,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 13,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    ),
  );
}

/// An item tile used inside the items section card.
class _ItemTile extends StatelessWidget {
  const _ItemTile({required this.line, required this.currency});
  final QrRequestLine line;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quantity badge
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.secondaryContainer,
              borderRadius: AppRadius.smAll,
            ),
            child: Text(
              '${line.quantity}',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: colors.onSecondaryContainer,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${line.name} (${line.unit})',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    decoration: line.excluded
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                // Left out of a partial approval; the guest reads the reason.
                if (line.excluded)
                  Text(
                    context.l10n.qrReviewExcludedPrefix(
                      line.rejectionReason ?? '',
                    ),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colors.error,
                    ),
                  ),
                Text(
                  '${_money(line.unitPrice.minorUnits, currency)} × ${line.quantity} = ${_money(line.total.minorUnits, currency)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (line.note?.isNotEmpty == true)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Row(
                      children: [
                        Icon(
                          Icons.sticky_note_2_outlined,
                          size: 13,
                          color: colors.outline,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            line.note!,
                            style: TextStyle(
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A colored banner for warnings and errors.
class _WarningBanner extends StatelessWidget {
  const _WarningBanner({
    required this.icon,
    required this.message,
    this.isError = false,
  });
  final IconData icon;
  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final bg = isError ? colors.errorContainer : colors.tertiaryContainer;
    final fg = isError ? colors.onErrorContainer : colors.onTertiaryContainer;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: bg, borderRadius: AppRadius.buttonAll),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: fg),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message, style: TextStyle(fontSize: 13, color: fg)),
          ),
        ],
      ),
    );
  }
}

String qrReviewReason(String? code, [AppLocalizations? l10n]) {
  final t = l10n ?? currentL10n;
  return switch (code) {
    'ORDER_DRAFT_NOT_SUBMITTED' => t.qrMsgDraftNotSubmitted,
    'QR_REQUEST_EXPIRED' => t.qrMsgExpired,
    'TABLE_SESSION_CHANGED' => t.qrMsgSessionChanged,
    'ORDER_CHECKOUT_IN_PROGRESS' => t.qrMsgCheckoutInProgress,
    'QR_ORDERING_UNAVAILABLE' => t.qrMsgUnavailable,
    'QR_REVIEW_CONTEXT_CHANGED' => t.qrMsgContextChanged,
    'QR_REQUEST_LINE_UNAVAILABLE' => t.qrMsgLineUnavailable,
    'QR_APPROVAL_EMPTY' => t.qrMsgApprovalEmpty,
    'QR_EXCLUDED_ITEMS_INVALID' => t.qrMsgExcludedInvalid,
    'QR_REQUEST_CONCURRENT_UPDATE' => t.qrMsgConcurrentUpdate,
    'QR_REQUEST_NOT_FOUND' => t.qrMsgNotFound,
    'QR_REQUEST_INVALID_TRANSITION' => t.qrMsgInvalidTransition,
    'FORBIDDEN' => t.qrMsgForbidden,
    'QR_ORDERING_DISABLED' => t.qrMsgOrderingDisabled,
    'ORDER_HAS_FINANCIAL_OBLIGATIONS' => t.qrMsgFinancialObligations,
    // Review reason when every dish is gone: the first line's code.
    'ITEM_OUT_OF_STOCK' || 'ITEM_NOT_SELLABLE' || 'MENU_ITEM_NOT_FOUND' =>
      t.qrMsgAllUnavailable,
    _ => code == null ? t.qrMsgNotEligible : t.qrMsgUnhandledCode(code),
  };
}
