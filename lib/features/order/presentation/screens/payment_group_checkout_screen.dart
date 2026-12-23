import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../../core/values/vietnam_banks.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/entities/order_payment.dart';
import '../../domain/entities/order_transfer_qr.dart';
import '../../domain/entities/payment_group.dart';
import '../controllers/payment_group_checkout_controller.dart';
import '../widgets/order_labels.dart';
import '../widgets/order_widgets.dart';
import '../widgets/payment_group_receipt_body.dart';
import '../widgets/transfer_qr_panel.dart';

/// Multi-step cashier screen for combined payment of 2..20 unpaid orders.
class PaymentGroupCheckoutScreen extends ConsumerStatefulWidget {
  const PaymentGroupCheckoutScreen({super.key, this.preselectedOrderIds});

  final List<String>? preselectedOrderIds;

  @override
  ConsumerState<PaymentGroupCheckoutScreen> createState() =>
      _PaymentGroupCheckoutScreenState();
}

class _PaymentGroupCheckoutScreenState
    extends ConsumerState<PaymentGroupCheckoutScreen> {
  final _refController = TextEditingController();
  final _noteController = TextEditingController();
  String _lastSyncedRef = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      ref
          .read(paymentGroupCheckoutProvider)
          .loadCandidates(preselectedOrderIds: widget.preselectedOrderIds);
    });
  }

  @override
  void dispose() {
    _refController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _syncRefFromController(PaymentGroupCheckoutController c) {
    if (c.referenceNo != _lastSyncedRef && _refController.text != c.referenceNo) {
      _refController.text = c.referenceNo;
      _refController.selection = TextSelection.collapsed(
        offset: _refController.text.length,
      );
    }
    _lastSyncedRef = c.referenceNo;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canCreatePaymentGroup(session)) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(l10n.orderNoViewPermission),
        ),
      );
    }
    final c = ref.watch(paymentGroupCheckoutProvider);
    _syncRefFromController(c);

    return PopScope(
      canPop: !c.lockExit,
      child: Column(
        children: [
          if (c.busy) const LinearProgressIndicator(),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 880),
                child: c.paidDetail != null
                    ? _PaidStep(
                        controller: c,
                        onStartAnother: () {
                          _refController.clear();
                          _noteController.clear();
                          _lastSyncedRef = '';
                          ref.invalidate(paymentGroupCheckoutProvider);
                          Future.microtask(() {
                            if (mounted) {
                              ref
                                  .read(paymentGroupCheckoutProvider)
                                  .loadCandidates();
                            }
                          });
                        },
                      )
                    : c.preview != null
                    ? _PreviewStep(
                        controller: c,
                        refController: _refController,
                        noteController: _noteController,
                      )
                    : _SelectionStep(controller: c),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectionStep extends StatelessWidget {
  const _SelectionStep({required this.controller});
  final PaymentGroupCheckoutController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final c = controller;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => c.loadCandidates(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                Text(
                  l10n.paymentGroupSelectTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.paymentGroupSelectHint,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    StatusBadge(
                      label: l10n.paymentGroupSelectedCount(
                        c.selectedIds.length,
                      ),
                      tone: c.selectedIds.length >= 2
                          ? AppTone.info
                          : AppTone.neutral,
                    ),
                    if (c.selectedCurrency != null)
                      Text(
                        l10n.paymentGroupCurrencyLockedHint(
                          c.selectedCurrency!,
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                OrderFailurePanel(
                  failure: c.candidatesFailure,
                  retry: () => c.loadCandidates(),
                ),
                OrderFailurePanel(failure: c.previewFailure),
                if (!c.candidatesLoading &&
                    c.candidatesFailure == null &&
                    c.candidates.isEmpty)
                  EmptyState(
                    icon: Icons.receipt_long_outlined,
                    message: l10n.paymentGroupNoCandidates,
                  ),
                for (final order in c.candidates)
                  _CandidateOrderCard(
                    order: order,
                    tableLabel: order.tableSessionId != null
                        ? c.sessionTableLabels[order.tableSessionId!]
                        : null,
                    selected: c.selectedIds.contains(order.id),
                    enabled: c.canToggleOrder(order),
                    onToggle: () => c.toggleOrder(order),
                  ),
              ],
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border(top: BorderSide(color: colors.outlineVariant)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: FilledButton.icon(
                key: const ValueKey('pg-preview-btn'),
                onPressed: c.canRequestPreview ? c.loadPreview : null,
                icon: const Icon(Icons.receipt_long),
                label: Text(l10n.paymentGroupPreviewButton),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CandidateOrderCard extends StatelessWidget {
  const _CandidateOrderCard({
    required this.order,
    required this.tableLabel,
    required this.selected,
    required this.enabled,
    required this.onToggle,
  });

  final OrderSummary order;
  final String? tableLabel;
  final bool selected;
  final bool enabled;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final title = tableLabel != null && tableLabel!.isNotEmpty
        ? tableLabel!
        : order.serviceType == ServiceType.takeaway
        ? l10n.orderLabelServiceTakeaway
        : order.orderCode;

    return Card(
      key: ValueKey('pg-candidate-${order.id}'),
      elevation: 0,
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(
          color: selected ? colors.primary : colors.outlineVariant,
          width: selected ? 1.5 : 1,
        ),
      ),
      child: CheckboxListTile(
        value: selected,
        onChanged: enabled ? (_) => onToggle() : null,
        controlAffinity: ListTileControlAffinity.leading,
        title: Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: enabled ? colors.onSurface : colors.onSurfaceVariant,
              ),
            ),
            StatusBadge(
              label: orderStatusLabel(l10n, order.status),
              tone: AppTone.info,
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          child: Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(
                order.orderCode,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              Text(
                orderMoney(
                  BigInt.from(order.totalAmount.minorUnits),
                  currency: order.currencyCode,
                ),
                style: theme.textTheme.titleSmall?.copyWith(
                  color: enabled ? colors.primary : colors.onSurfaceVariant,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PreviewStep extends StatelessWidget {
  const _PreviewStep({
    required this.controller,
    required this.refController,
    required this.noteController,
  });

  final PaymentGroupCheckoutController controller;
  final TextEditingController refController;
  final TextEditingController noteController;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final warningTone = context.tone(AppTone.warning);
    final c = controller;
    final preview = c.preview!;
    final currency = preview.currencyCode;
    final refError = c.payFailure?.fieldErrors['referenceNo'];
    final noteError = c.payFailure?.fieldErrors['note'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: c.lockExit ? null : c.backToSelection,
                  icon: const Icon(Icons.arrow_back, size: 18),
                  label: Text(l10n.paymentGroupBackToSelection),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              if (c.paymentUncertain) ...[
                _ToneNotice(
                  tone: warningTone,
                  icon: Icons.sync_problem,
                  message: l10n.paymentGroupUncertainNotice,
                  action: FilledButton(
                    key: const ValueKey('pg-retry-btn'),
                    onPressed: c.canRetryPay ? c.retryPay : null,
                    child: Text(l10n.paymentGroupRetryButton),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ] else if (c.needsPreviewRefresh) ...[
                _ToneNotice(
                  tone: warningTone,
                  icon: Icons.refresh,
                  message:
                      '${c.payFailure?.message ?? ''}\n${l10n.paymentGroupRefreshPreviewHint}'
                          .trim(),
                  action: FilledButton.tonalIcon(
                    key: const ValueKey('pg-refresh-preview-btn'),
                    onPressed: c.busy ? null : c.loadPreview,
                    icon: const Icon(Icons.refresh, size: 18),
                    label: Text(l10n.paymentGroupRefreshPreviewButton),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ] else if (c.payFailure != null) ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: ErrorBanner(message: c.payFailure!.message),
                ),
              ],
              // Consolidated totals card
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.mdAll,
                  side: BorderSide(color: colors.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            l10n.paymentGroupDetailTitle,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          StatusBadge(
                            label: l10n.paymentGroupOrdersCount(
                              preview.orderCount,
                            ),
                            tone: AppTone.info,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      for (final order in preview.orders) ...[
                        _PreviewOrderBlock(order: order, currency: currency),
                        const Divider(height: AppSpacing.lg),
                      ],
                      _SummaryAmountRow(
                        label: l10n.paymentGroupSubtotalLabel,
                        value: orderMoney(
                          BigInt.from(preview.subtotalAmount.minorUnits),
                          currency: currency,
                        ),
                      ),
                      if (preview.discountAmount.minorUnits > 0)
                        _SummaryAmountRow(
                          label: l10n.paymentGroupDiscountLabel,
                          value:
                              '-${orderMoney(BigInt.from(preview.discountAmount.minorUnits), currency: currency)}',
                        ),
                      if (preview.taxAmount.minorUnits > 0)
                        _SummaryAmountRow(
                          label: l10n.paymentGroupTaxLabel,
                          value: orderMoney(
                            BigInt.from(preview.taxAmount.minorUnits),
                            currency: currency,
                          ),
                        ),
                      if (preview.serviceChargeAmount.minorUnits > 0)
                        _SummaryAmountRow(
                          label: l10n.paymentGroupServiceChargeLabel,
                          value: orderMoney(
                            BigInt.from(preview.serviceChargeAmount.minorUnits),
                            currency: currency,
                          ),
                        ),
                      const SizedBox(height: AppSpacing.xs),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: 2,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            l10n.paymentGroupTotalLabel,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            orderMoney(
                              BigInt.from(preview.totalAmount.minorUnits),
                              currency: currency,
                            ),
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Payment method & VietQR card
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.mdAll,
                  side: BorderSide(color: colors.outlineVariant),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.paymentGroupMethodLabel,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SegmentedButton<OrderPaymentMethod>(
                        key: const ValueKey('pg-method-selector'),
                        segments: [
                          ButtonSegment(
                            value: OrderPaymentMethod.cash,
                            icon: const Icon(Icons.payments_outlined, size: 18),
                            label: Text(
                              orderPaymentMethodLabel(
                                l10n,
                                OrderPaymentMethod.cash,
                              ),
                            ),
                          ),
                          ButtonSegment(
                            value: OrderPaymentMethod.transfer,
                            icon: const Icon(
                              Icons.account_balance_outlined,
                              size: 18,
                            ),
                            label: Text(
                              orderPaymentMethodLabel(
                                l10n,
                                OrderPaymentMethod.transfer,
                              ),
                            ),
                          ),
                        ],
                        selected: {c.method},
                        onSelectionChanged: c.lockExit
                            ? null
                            : (values) => c.setPaymentMethod(values.first),
                      ),
                      if (c.method == OrderPaymentMethod.transfer) ...[
                        const SizedBox(height: AppSpacing.md),
                        _GroupTransferQrBox(controller: c),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          key: const ValueKey('pg-reference-input'),
                          controller: refController,
                          enabled: !c.lockExit,
                          maxLength: 100,
                          decoration: InputDecoration(
                            labelText: l10n.paymentGroupReferenceLabel,
                            hintText: l10n.paymentGroupReferenceHint,
                            errorText: refError,
                            border: const OutlineInputBorder(),
                          ),
                          onChanged: c.setReferenceNo,
                        ),
                      ],
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        key: const ValueKey('pg-note-input'),
                        controller: noteController,
                        enabled: !c.lockExit,
                        maxLines: 2,
                        maxLength: 1000,
                        decoration: InputDecoration(
                          labelText: l10n.paymentGroupNoteLabel,
                          errorText: noteError,
                          border: const OutlineInputBorder(),
                        ),
                        onChanged: c.setNote,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border(top: BorderSide(color: colors.outlineVariant)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: FilledButton.icon(
                key: const ValueKey('pg-confirm-btn'),
                onPressed: c.canSubmitPay ? c.submitPay : null,
                icon: const Icon(Icons.check_circle_outline),
                label: Text(l10n.paymentGroupConfirmButton),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PreviewOrderBlock extends StatelessWidget {
  const _PreviewOrderBlock({required this.order, required this.currency});
  final PaymentGroupOrderSnapshot order;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final header = order.tableLabel != null && order.tableLabel!.isNotEmpty
        ? '${order.tableLabel} · ${order.orderCode}'
        : order.serviceType == ServiceType.takeaway
        ? '${l10n.orderLabelServiceTakeaway} · ${order.orderCode}'
        : order.orderCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              header,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              orderMoney(
                BigInt.from(order.totalAmount.minorUnits),
                currency: currency,
              ),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        for (final item in order.items)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Wrap(
              spacing: AppSpacing.sm,
              runSpacing: 2,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  '${item.itemName} × ${item.quantity}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Text(
                  orderMoney(
                    BigInt.from(item.lineTotal.minorUnits),
                    currency: currency,
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SummaryAmountRow extends StatelessWidget {
  const _SummaryAmountRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: 2,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupTransferQrBox extends StatelessWidget {
  const _GroupTransferQrBox({required this.controller});
  final PaymentGroupCheckoutController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final c = controller;

    if (c.qrLoading) {
      return Container(
        key: const ValueKey('pg-qr-loading'),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: AppRadius.mdAll,
        ),
        child: Row(
          children: [
            const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(l10n.orderQrGenerating)),
          ],
        ),
      );
    }

    if (c.qrNotConfigured) {
      return Container(
        key: const ValueKey('pg-qr-not-configured'),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: AppRadius.mdAll,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, size: 20, color: colors.onSurfaceVariant),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                l10n.orderQrNotConfigured,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (c.qrFailure != null) {
      return ErrorBanner(
        message: c.qrFailure!.message,
        actions: [
          TextButton(
            onPressed: c.loadTransferQr,
            child: Text(l10n.paymentGroupQrReload),
          ),
        ],
      );
    }

    final code = c.transferQr;
    if (code == null) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: OutlinedButton.icon(
          onPressed: c.loadTransferQr,
          icon: const Icon(Icons.qr_code_2),
          label: Text(l10n.paymentGroupQrTitle),
        ),
      );
    }

    final qr = code.details;
    final fullscreenAdapter = OrderTransferQrCode(
      details: OrderTransferQr(
        orderId: 'group',
        orderVersion: 0,
        amount: qr.totalAmount,
        currencyCode: qr.currencyCode,
        bankBin: qr.bankBin,
        accountNumber: qr.accountNumber,
        accountName: qr.accountName,
        transferContent: qr.transferContent,
        qrPayload: qr.qrPayload,
      ),
      png: code.png,
    );

    return Container(
      key: const ValueKey('pg-qr-panel'),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: colors.outlineVariant),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 420;
          final size = wide ? 176.0 : math.min(220.0, constraints.maxWidth);
          final picture = Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                key: const ValueKey('pg-qr-image'),
                borderRadius: AppRadius.smAll,
                onTap: () =>
                    showTransferQrFullScreen(context, fullscreenAdapter),
                child: Container(
                  width: size,
                  height: size,
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: AppRadius.smAll,
                  ),
                  child: Image.memory(
                    code.png,
                    fit: BoxFit.contain,
                    gaplessPlayback: true,
                    filterQuality: FilterQuality.none,
                    semanticLabel: l10n.orderQrSemanticLabel,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.orderQrZoomHint,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          );
          final details = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _QrDetailRow(
                label: l10n.orderQrBankLabel,
                value: bankLabel(qr.bankBin),
              ),
              _QrDetailRow(
                label: l10n.orderQrAccountNumberLabel,
                value: qr.accountNumber,
                copyable: true,
              ),
              _QrDetailRow(
                label: l10n.orderQrAccountNameLabel,
                value: qr.accountName,
              ),
              _QrDetailRow(
                label: l10n.orderQrAmountLabel,
                value: orderMoney(
                  BigInt.from(qr.totalAmount.minorUnits),
                  currency: qr.currencyCode,
                ),
              ),
              _QrDetailRow(
                label: l10n.orderQrContentLabel,
                value: qr.transferContent,
                copyable: true,
              ),
            ],
          );
          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                picture,
                const SizedBox(width: AppSpacing.md),
                Expanded(child: details),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: picture),
              const SizedBox(height: AppSpacing.md),
              details,
            ],
          );
        },
      ),
    );
  }
}

class _QrDetailRow extends StatelessWidget {
  const _QrDetailRow({
    required this.label,
    required this.value,
    this.copyable = false,
  });

  final String label;
  final String value;
  final bool copyable;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (copyable)
            IconButton(
              tooltip: context.l10n.orderQrCopyTooltip(label),
              visualDensity: VisualDensity.compact,
              iconSize: 18,
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: value));
                if (!context.mounted) return;
                ScaffoldMessenger.maybeOf(context)
                  ?..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(context.l10n.orderQrCopied(label))),
                  );
              },
              icon: Icon(Icons.copy_rounded, color: colors.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
}

class _PaidStep extends StatelessWidget {
  const _PaidStep({required this.controller, required this.onStartAnother});

  final PaymentGroupCheckoutController controller;
  final VoidCallback onStartAnother;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final successTone = context.tone(AppTone.success);
    final c = controller;
    final detail = c.paidDetail!;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _ToneNotice(
          tone: successTone,
          icon: Icons.check_circle_outline,
          message: c.paidReplayed == true
              ? '${l10n.paymentGroupPaidBanner}\n${l10n.paymentGroupPaidReplayedNote}'
              : l10n.paymentGroupPaidBanner,
        ),
        const SizedBox(height: AppSpacing.md),
        if (c.completedResult != null) ...[
          _ToneNotice(
            tone: successTone,
            icon: Icons.task_alt,
            message: l10n.paymentGroupCompletedBanner(
              c.completedResult!.completedOrderCount,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ] else if (c.authorityComplete && detail.hasUncompletedOrders) ...[
          if (c.completeFailure != null) ...[
            ErrorBanner(message: c.completeFailure!.message),
            const SizedBox(height: AppSpacing.sm),
          ],
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.mdAll,
              side: BorderSide(color: colors.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.paymentGroupCompletePartialHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  FilledButton.icon(
                    key: const ValueKey('pg-complete-orders-btn'),
                    onPressed: c.canCompleteOrders ? c.completeAllOrders : null,
                    icon: const Icon(Icons.task_alt),
                    label: Text(l10n.paymentGroupCompleteOrdersButton),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        PaymentGroupReceiptBody(detail: detail),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            OutlinedButton.icon(
              onPressed: onStartAnother,
              icon: const Icon(Icons.add),
              label: Text(l10n.paymentGroupStartAnother),
            ),
            TextButton(
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/app/orders');
                }
              },
              child: Text(l10n.commonClose),
            ),
          ],
        ),
      ],
    );
  }
}

class _ToneNotice extends StatelessWidget {
  const _ToneNotice({
    required this.tone,
    required this.icon,
    required this.message,
    this.action,
  });

  final ToneColors tone;
  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: tone.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: tone.foreground),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: tone.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (action != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Align(alignment: AlignmentDirectional.centerEnd, child: action),
          ],
        ],
      ),
    );
  }
}
