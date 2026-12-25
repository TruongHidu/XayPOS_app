import 'package:flutter/material.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/confirm_dialog.dart';
import '../../domain/entities/promotion_entities.dart';
import '../../domain/entities/promotion_enums.dart';

Future<bool> confirmPromotionStatusChange(
  BuildContext context, {
  required PromotionSummary promotion,
  required PromotionStatus targetStatus,
}) {
  final l10n = context.l10n;
  final (title, message, confirmLabel, destructive) = switch (targetStatus) {
    PromotionStatus.paused => (
      l10n.promotionConfirmPauseTitle,
      l10n.promotionConfirmPauseMessage(promotion.name, promotion.code),
      l10n.promotionActionPause,
      false,
    ),
    PromotionStatus.active => (
      l10n.promotionConfirmActivateTitle,
      l10n.promotionConfirmActivateMessage(promotion.name, promotion.code),
      l10n.promotionActionActivate,
      false,
    ),
    PromotionStatus.archived => (
      l10n.promotionConfirmArchiveTitle,
      l10n.promotionConfirmArchiveMessage(promotion.name, promotion.code),
      l10n.promotionActionArchive,
      true,
    ),
  };

  return showAppConfirmDialog(
    context,
    title: title,
    message: message,
    confirmLabel: confirmLabel,
    cancelLabel: l10n.commonCancel,
    destructive: destructive,
  );
}
