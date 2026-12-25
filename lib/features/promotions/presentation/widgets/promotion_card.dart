import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/app_section_card.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/promotion_entities.dart';
import 'promotion_labels.dart';

enum PromotionCardAction { detail, edit, pause, activate, archive }

class PromotionCard extends StatelessWidget {
  const PromotionCard({
    super.key,
    required this.promotion,
    required this.canManage,
    required this.onTap,
    required this.onAction,
  });

  final PromotionSummary promotion;
  final bool canManage;
  final VoidCallback onTap;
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
    final discountText = promotionDiscountSummary(
      l10n,
      discountType: promotion.discountType,
      discountValue: promotion.discountValue,
      maxDiscountAmount: promotion.maxDiscountAmount,
      currencyCode: promotion.currencyCode,
    );
    final minOrderText = promotionMinOrderSummary(
      l10n,
      promotion.minOrderAmount,
      promotion.currencyCode,
    );
    final dateText = l10n.promotionDateRange(
      promotion.startDate.toDisplayString(),
      promotion.endDate.toDisplayString(),
    );
    final usageText = promotionUsageSummary(
      l10n,
      usedCount: promotion.usedCount,
      usageLimit: promotion.usageLimit,
      remainingUsage: promotion.remainingUsage,
    );
    final primaryTone = context.tone(AppTone.primary);

    return AppSectionCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Wrap(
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
              ),
              PopupMenuButton<PromotionCardAction>(
                key: ValueKey('promotion-menu-${promotion.id}'),
                tooltip: l10n.commonMore,
                onSelected: onAction,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: PromotionCardAction.detail,
                    child: Text(l10n.promotionActionViewDetail),
                  ),
                  if (canManage && promotion.isEditable)
                    PopupMenuItem(
                      value: PromotionCardAction.edit,
                      child: Text(l10n.promotionActionEdit),
                    ),
                  if (canManage && promotion.canPause)
                    PopupMenuItem(
                      value: PromotionCardAction.pause,
                      child: Text(l10n.promotionActionPause),
                    ),
                  if (canManage && promotion.canActivate)
                    PopupMenuItem(
                      value: PromotionCardAction.activate,
                      child: Text(l10n.promotionActionActivate),
                    ),
                  if (canManage && promotion.canArchive)
                    PopupMenuItem(
                      value: PromotionCardAction.archive,
                      child: Text(
                        l10n.promotionActionArchive,
                        style: TextStyle(
                          color: context.tone(AppTone.danger).foreground,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            promotion.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            discountText,
            style: theme.textTheme.money.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.xs,
            children: [
              _MetaChip(icon: Icons.shopping_bag_outlined, label: minOrderText),
              _MetaChip(icon: Icons.date_range_outlined, label: dateText),
              _MetaChip(icon: Icons.confirmation_number_outlined, label: usageText),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: colors.onSurfaceVariant),
        const SizedBox(width: AppSpacing.xs),
        Flexible(
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
