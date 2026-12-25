import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/app_section_card.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/promotion_entities.dart';
import 'promotion_card.dart';
import 'promotion_labels.dart';

class PromotionDetailDialog extends StatelessWidget {
  const PromotionDetailDialog({
    super.key,
    required this.promotion,
    required this.canManage,
    required this.onAction,
  });

  final PromotionDetail promotion;
  final bool canManage;
  final ValueChanged<PromotionCardAction> onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final statusMeta = promotionEffectiveStatusMeta(
      l10n,
      promotion.effectiveStatus,
    );
    final primaryTone = context.tone(AppTone.primary);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: ResponsiveDialog(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.promotionDetailTitle,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.xs,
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
                              label: statusMeta.label,
                              tone: statusMeta.tone,
                              icon: statusMeta.icon,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.commonClose,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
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
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              AppSectionCard(
                compact: true,
                title: l10n.promotionDetailSectionRules,
                icon: Icons.local_offer_outlined,
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _DetailRow(
                      label: l10n.promotionFieldDiscountType,
                      value: discountTypeLabel(l10n, promotion.discountType),
                    ),
                    _DetailRow(
                      label: l10n.promotionFilterDiscountType,
                      value: promotionDiscountSummary(
                        l10n,
                        discountType: promotion.discountType,
                        discountValue: promotion.discountValue,
                        maxDiscountAmount: promotion.maxDiscountAmount,
                        currencyCode: promotion.currencyCode,
                      ),
                      emphasized: true,
                    ),
                    _DetailRow(
                      label: l10n.promotionFieldMinOrder,
                      value: promotionMinOrderSummary(
                        l10n,
                        promotion.minOrderAmount,
                        promotion.currencyCode,
                      ),
                    ),
                    _DetailRow(
                      label: l10n.promotionDetailCurrencyLabel,
                      value: promotion.currencyCode,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppSectionCard(
                compact: true,
                title: l10n.promotionDetailSectionSchedule,
                icon: Icons.date_range_outlined,
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _DetailRow(
                      label: l10n.promotionFieldStartDate.replaceAll(' *', ''),
                      value: promotion.startDate.toDisplayString(),
                    ),
                    _DetailRow(
                      label: l10n.promotionFieldEndDate.replaceAll(' *', ''),
                      value: promotion.endDate.toDisplayString(),
                    ),
                    _DetailRow(
                      label: l10n.promotionFilterStatus,
                      value: promotionStatusLabel(l10n, promotion.status),
                    ),
                    _DetailRow(
                      label: l10n.promotionFieldUsageLimit,
                      value: promotionUsageSummary(
                        l10n,
                        usedCount: promotion.usedCount,
                        usageLimit: promotion.usageLimit,
                        remainingUsage: promotion.remainingUsage,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppSectionCard(
                compact: true,
                title: l10n.promotionDetailSectionAudit,
                icon: Icons.history_outlined,
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _DetailRow(
                      label: l10n.promotionDetailCreatedAt,
                      value: formatLocalDate(promotion.createdAt),
                    ),
                    _DetailRow(
                      label: l10n.promotionDetailUpdatedAt,
                      value: formatLocalDate(promotion.updatedAt),
                    ),
                    _DetailRow(
                      label: l10n.promotionDetailVersion,
                      value: '#${promotion.version}',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                alignment: WrapAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.commonClose),
                  ),
                  if (canManage && promotion.canArchive)
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.tone(AppTone.danger).foreground,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                        onAction(PromotionCardAction.archive);
                      },
                      child: Text(l10n.promotionActionArchive),
                    ),
                  if (canManage && promotion.canPause)
                    OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        onAction(PromotionCardAction.pause);
                      },
                      child: Text(l10n.promotionActionPause),
                    ),
                  if (canManage && promotion.canActivate)
                    OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        onAction(PromotionCardAction.activate);
                      },
                      child: Text(l10n.promotionActionActivate),
                    ),
                  if (canManage && promotion.isEditable)
                    FilledButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        onAction(PromotionCardAction.edit);
                      },
                      icon: const Icon(Icons.edit_outlined),
                      label: Text(l10n.promotionActionEdit),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: emphasized
                  ? theme.textTheme.money.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    )
                  : theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
