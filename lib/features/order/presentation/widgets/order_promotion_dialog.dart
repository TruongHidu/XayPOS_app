import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/app_section_card.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/section_header.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../promotions/presentation/widgets/promotion_labels.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/entities/order_promotion.dart';
import 'order_widgets.dart';

Future<OrderDetail?> showOrderPromotionDialog(
  BuildContext context,
  WidgetRef ref,
  OrderDetail order,
) => showOrderDialog<OrderDetail>(
  context,
  ref,
  permission: 'ORDER_APPLY_PROMOTION',
  child: OrderPromotionDialog(order: order),
);

class OrderPromotionDialog extends ConsumerStatefulWidget {
  const OrderPromotionDialog({super.key, required this.order});

  final OrderDetail order;

  @override
  ConsumerState<OrderPromotionDialog> createState() =>
      _OrderPromotionDialogState();
}

class _OrderPromotionDialogState extends ConsumerState<OrderPromotionDialog> {
  final _codeController = TextEditingController();
  bool _applying = false;
  bool _applied = false;
  Failure? _failure;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _applyByCode() async {
    final code = _codeController.text.trim().toUpperCase();
    if (code.isEmpty) {
      setState(() {
        _failure = Failure(
          type: FailureType.validation,
          message: context.l10n.promotionValCodeRequired,
        );
      });
      return;
    }
    await _submit(
      ApplyOrderPromotionInput.byCode(
        expectedVersion: widget.order.version,
        code: code,
      ),
    );
  }

  Future<void> _applyById(EligibleOrderPromotion promotion) => _submit(
    ApplyOrderPromotionInput.byPromotionId(
      expectedVersion: widget.order.version,
      promotionId: promotion.promotionId,
    ),
  );

  Future<void> _submit(ApplyOrderPromotionInput input) async {
    if (_applying || _applied) return;
    setState(() {
      _applying = true;
      _failure = null;
    });
    final controller = ref.read(orderDetailProvider(widget.order.id));
    final result = await controller.applyPromotion(input);
    if (!mounted) return;
    switch (result) {
      case Success(value: final updated):
        _applied = true;
        Navigator.of(context).pop(updated);
      case Error(failure: final f):
        setState(() {
          _applying = false;
          _failure = f;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final currentOrder = ref.watch(orderDetailProvider(widget.order.id)).order;
    final changed =
        !_applying &&
        !_applied &&
        currentOrder != null &&
        currentOrder.version != widget.order.version;
    final eligibleKey = (
      orderId: widget.order.id,
      orderVersion: widget.order.version,
    );
    final eligibleAsync = ref.watch(
      eligibleOrderPromotionsProvider(eligibleKey),
    );
    final currency = widget.order.summary.currencyCode;
    final canAct = !_applying && !_applied && !changed;

    return PopScope(
      canPop: !_applying,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: ResponsiveDialog(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.orderPromotionDialogTitle,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  widget.order.summary.orderCode,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.commonClose,
                            onPressed: _applying
                                ? null
                                : () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close),
                          ),
                        ],
                      ),
                      if (changed) ...[
                        const SizedBox(height: AppSpacing.sm),
                        ErrorBanner(
                          message: l10n.orderPromotionOrderChangedNote,
                        ),
                      ],
                      if (_failure != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        ErrorBanner(message: _failure!.message),
                      ],
                      const SizedBox(height: AppSpacing.md),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final stacked = constraints.maxWidth < 340;
                          final field = TextFormField(
                            key: const ValueKey('order-promotion-code-field'),
                            controller: _codeController,
                            enabled: canAct,
                            textCapitalization: TextCapitalization.characters,
                            maxLength: 50,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[A-Za-z0-9_-]'),
                              ),
                              const _UppercaseCodeFormatter(),
                            ],
                            onFieldSubmitted: (_) =>
                                canAct ? _applyByCode() : null,
                            decoration: InputDecoration(
                              labelText: l10n.orderPromotionManualCodeLabel,
                              hintText: l10n.orderPromotionManualCodeHint,
                              prefixIcon: const Icon(
                                Icons.local_offer_outlined,
                              ),
                              counterText: '',
                            ),
                          );
                          final button = FilledButton(
                            key: const ValueKey(
                              'order-promotion-apply-code-btn',
                            ),
                            onPressed: canAct ? _applyByCode : null,
                            child: Text(l10n.orderPromotionApplyCodeBtn),
                          );
                          if (stacked) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                field,
                                const SizedBox(height: AppSpacing.sm),
                                button,
                              ],
                            );
                          }
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: field),
                              const SizedBox(width: AppSpacing.sm),
                              SizedBox(height: 52, child: button),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      SectionHeader(
                        l10n.orderPromotionEligibleSection,
                        size: SectionHeaderSize.small,
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        trailing: IconButton(
                          tooltip: l10n.commonRefresh,
                          onPressed: _applying
                              ? null
                              : () => ref.invalidate(
                                  eligibleOrderPromotionsProvider(eligibleKey),
                                ),
                          icon: const Icon(Icons.refresh, size: 20),
                        ),
                      ),
                      eligibleAsync.when(
                        loading: () => const LoadingState(),
                        error: (error, _) => ErrorBanner(
                          message: l10n.errGeneric,
                          actions: [
                            RetryButton(
                              onPressed: () => ref.invalidate(
                                eligibleOrderPromotionsProvider(eligibleKey),
                              ),
                            ),
                          ],
                        ),
                        data: (result) => switch (result) {
                          Error(failure: final f) => ErrorBanner(
                            message: f.message,
                            actions: [
                              RetryButton(
                                onPressed: () => ref.invalidate(
                                  eligibleOrderPromotionsProvider(eligibleKey),
                                ),
                              ),
                            ],
                          ),
                          Success(value: final promotions) =>
                            promotions.isEmpty
                                ? EmptyState(
                                    icon: Icons.local_offer_outlined,
                                    message: l10n.orderPromotionEligibleEmpty,
                                  )
                                : Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      for (final promo in promotions) ...[
                                        _EligiblePromotionTile(
                                          promotion: promo,
                                          currencyCode: currency,
                                          enabled: canAct,
                                          onApply: () => _applyById(promo),
                                        ),
                                        const SizedBox(height: AppSpacing.sm),
                                      ],
                                    ],
                                  ),
                        },
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton(
                          onPressed: _applying
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: Text(l10n.commonClose),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_applying)
            Positioned.fill(
              key: const ValueKey('order-promotion-loading-overlay'),
              child: AbsorbPointer(
                child: ColoredBox(
                  color: colors.scrim.withValues(alpha: 0.35),
                  child: Center(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: AppRadius.lgAll,
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(AppSpacing.lg),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _EligiblePromotionTile extends StatelessWidget {
  const _EligiblePromotionTile({
    required this.promotion,
    required this.currencyCode,
    required this.enabled,
    required this.onApply,
  });

  final EligibleOrderPromotion promotion;
  final String currencyCode;
  final bool enabled;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final primaryTone = context.tone(AppTone.primary);
    final savingsText = orderMoney(
      BigInt.from(promotion.estimatedDiscountAmount.minorUnits),
      currency: currencyCode,
    );
    final ruleSummary = promotionDiscountSummary(
      l10n,
      discountType: promotion.discountType,
      discountValue: promotion.discountValue,
      maxDiscountAmount: promotion.maxDiscountAmount,
      currencyCode: currencyCode,
    );
    final minOrderText = promotionMinOrderSummary(
      l10n,
      promotion.minOrderAmount,
      currencyCode,
    );
    final remainingText = promotion.usageLimit == null
        ? l10n.promotionUnlimitedShort
        : l10n.promotionRemainingCount(promotion.remainingUsage ?? 0);

    return AppSectionCard(
      key: ValueKey('eligible-promotion-${promotion.promotionId}'),
      onTap: enabled ? onApply : null,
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
              DecoratedBox(
                decoration: BoxDecoration(
                  color: primaryTone.background,
                  borderRadius: AppRadius.smAll,
                  border: Border.all(color: primaryTone.border),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  child: Text(
                    promotion.code,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: primaryTone.foreground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              StatusBadge(
                label: l10n.orderPromotionEstimatedSavings(savingsText),
                tone: AppTone.success,
                icon: Icons.savings_outlined,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            promotion.name,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (promotion.description != null &&
              promotion.description!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              promotion.description!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.xs),
          Text(
            ruleSummary,
            style: theme.textTheme.money.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.xs,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '$minOrderText · $remainingText',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              FilledButton.tonal(
                key: ValueKey('apply-eligible-${promotion.promotionId}'),
                onPressed: enabled ? onApply : null,
                child: Text(l10n.orderPromotionApplyCodeBtn),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UppercaseCodeFormatter extends TextInputFormatter {
  const _UppercaseCodeFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => newValue.copyWith(text: newValue.text.toUpperCase());
}
