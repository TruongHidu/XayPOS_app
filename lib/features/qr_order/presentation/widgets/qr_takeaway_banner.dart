import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/qr_request.dart';
import '../providers/qr_request_providers.dart';
import 'qr_inbox_visibility.dart';
import 'qr_request_inbox.dart';

/// Strip on the takeaway board when guests wait for approval through the
/// takeaway menu QR. Hidden while there is nothing to act on.
///
/// Keeps the takeaway QR inbox polling (and listening for realtime) only
/// while the board is on screen.
class QrTakeawayBanner extends ConsumerWidget {
  const QrTakeawayBanner({super.key, this.gutter = AppSpacing.lg});

  /// Horizontal page gutter of the board.
  final double gutter;

  @override
  Widget build(BuildContext context, WidgetRef ref) => QrInboxVisibility(
    entryType: QrEntryType.restaurant,
    child: _Strip(gutter: gutter),
  );
}

class _Strip extends ConsumerWidget {
  const _Strip({required this.gutter});
  final double gutter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final inbox = ref.watch(qrTakeawayInboxProvider);
    final count = inbox.pending.length;
    final failed = inbox.failure != null;
    if (count == 0 && !failed) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    void open() =>
        showQrRequestInbox(context, ref, entryType: QrEntryType.restaurant);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        gutter,
        AppSpacing.xs,
        gutter,
        AppSpacing.sm,
      ),
      child: Material(
        color: count > 0
            ? colors.primaryContainer
            : colors.surfaceContainerHigh,
        borderRadius: AppRadius.mdAll,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: const ValueKey('qr-takeaway-banner'),
          onTap: count > 0 ? open : null,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  Icon(
                    failed ? Icons.sync_problem : Icons.qr_code_2,
                    color: count > 0
                        ? colors.onPrimaryContainer
                        : colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.xs,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              count > 0
                                  ? l10n.qrTakeawayBannerCount(count)
                                  : l10n.qrInboxTakeawayTitle,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: count > 0
                                    ? colors.onPrimaryContainer
                                    : null,
                              ),
                            ),
                            if (inbox.arrivals > 0 && !failed)
                              StatusBadge(
                                label: l10n.qrBadgeNew,
                                tone: AppTone.info,
                                dot: true,
                              ),
                            if (failed)
                              StatusBadge(
                                label: l10n.orderQrNotSynced,
                                tone: AppTone.warning,
                                icon: Icons.sync_problem,
                              ),
                          ],
                        ),
                        Text(
                          count > 0
                              ? l10n.qrTakeawayWaitingConfirm
                              : l10n.qrTakeawayLoadFailed,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: count > 0
                                ? colors.onPrimaryContainer
                                : colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  if (count > 0)
                    FilledButton.tonal(
                      onPressed: open,
                      child: Text(l10n.qrViewAction),
                    )
                  else
                    IconButton(
                      tooltip: l10n.qrTakeawayReloadTooltip,
                      onPressed: inbox.loading || inbox.coolingDown
                          ? null
                          : inbox.refresh,
                      icon: const Icon(Icons.refresh),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
