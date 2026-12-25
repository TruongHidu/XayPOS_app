import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/formatters/money_format.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../menu/domain/entities/menu_price.dart';
import '../../domain/entities/promotion_enums.dart';

typedef PromotionStatusMeta = ({String label, AppTone tone, IconData icon});

PromotionStatusMeta promotionEffectiveStatusMeta(
  AppLocalizations l10n,
  PromotionEffectiveStatus status,
) => switch (status) {
  PromotionEffectiveStatus.running => (
    label: l10n.promotionEffectiveRunning,
    tone: AppTone.success,
    icon: Icons.play_circle_outline,
  ),
  PromotionEffectiveStatus.scheduled => (
    label: l10n.promotionEffectiveScheduled,
    tone: AppTone.info,
    icon: Icons.schedule_outlined,
  ),
  PromotionEffectiveStatus.paused => (
    label: l10n.promotionEffectivePaused,
    tone: AppTone.warning,
    icon: Icons.pause_circle_outline,
  ),
  PromotionEffectiveStatus.exhausted => (
    label: l10n.promotionEffectiveExhausted,
    tone: AppTone.orange,
    icon: Icons.inventory_2_outlined,
  ),
  PromotionEffectiveStatus.expired => (
    label: l10n.promotionEffectiveExpired,
    tone: AppTone.neutral,
    icon: Icons.event_busy_outlined,
  ),
  PromotionEffectiveStatus.archived => (
    label: l10n.promotionEffectiveArchived,
    tone: AppTone.neutral,
    icon: Icons.archive_outlined,
  ),
};

String promotionStatusLabel(AppLocalizations l10n, PromotionStatus status) =>
    switch (status) {
      PromotionStatus.active => l10n.promotionStatusActive,
      PromotionStatus.paused => l10n.promotionStatusPaused,
      PromotionStatus.archived => l10n.promotionStatusArchived,
    };

String discountTypeLabel(AppLocalizations l10n, DiscountType type) =>
    switch (type) {
      DiscountType.percentage => l10n.promotionDiscountTypePercentage,
      DiscountType.fixedAmount => l10n.promotionDiscountTypeFixedAmount,
    };

String promotionSortByLabel(AppLocalizations l10n, PromotionSortBy sortBy) =>
    switch (sortBy) {
      PromotionSortBy.startDate => l10n.promotionSortStartDate,
      PromotionSortBy.endDate => l10n.promotionSortEndDate,
      PromotionSortBy.createdAt => l10n.promotionSortCreatedAt,
      PromotionSortBy.updatedAt => l10n.promotionSortUpdatedAt,
      PromotionSortBy.code => l10n.promotionSortCode,
      PromotionSortBy.name => l10n.promotionSortName,
    };

String promotionMoney(MenuPrice price, String currencyCode) =>
    formatMinorUnits(BigInt.from(price.minorUnits), currency: currencyCode);

String promotionPercentText(MenuPrice percent) =>
    formatDecimal(percent.toString());

String promotionDiscountSummary(
  AppLocalizations l10n, {
  required DiscountType discountType,
  required MenuPrice discountValue,
  required MenuPrice? maxDiscountAmount,
  required String currencyCode,
}) {
  return switch (discountType) {
    DiscountType.percentage =>
      maxDiscountAmount != null
          ? l10n.promotionSummaryPercentCapped(
              promotionPercentText(discountValue),
              promotionMoney(maxDiscountAmount, currencyCode),
            )
          : l10n.promotionSummaryPercent(promotionPercentText(discountValue)),
    DiscountType.fixedAmount => l10n.promotionSummaryFixed(
      promotionMoney(discountValue, currencyCode),
    ),
  };
}

String promotionMinOrderSummary(
  AppLocalizations l10n,
  MenuPrice minOrderAmount,
  String currencyCode,
) => minOrderAmount.minorUnits > 0
    ? l10n.promotionMinOrderTag(promotionMoney(minOrderAmount, currencyCode))
    : l10n.promotionNoMinOrder;

String promotionUsageSummary(
  AppLocalizations l10n, {
  required int usedCount,
  required int? usageLimit,
  required int? remainingUsage,
}) {
  if (usageLimit == null) {
    return l10n.promotionUsageUnlimited(usedCount);
  }
  final remaining = remainingUsage ?? (usageLimit - usedCount).clamp(0, usageLimit);
  return l10n.promotionUsageLimited(usedCount, usageLimit, remaining);
}
