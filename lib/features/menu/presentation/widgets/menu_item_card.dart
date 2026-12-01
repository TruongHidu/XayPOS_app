import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/menu_item.dart';
import 'menu_details.dart';
import 'menu_dialogs.dart';
import '../../../../app/theme/app_tokens.dart';

/// Compact menu tile: photo, selling state, name, group and price.
///
/// Secondary data (SKU, cost, recipe, dates) lives in [MenuItemDetails], which
/// opens through [onTap]. The name keeps a two-line slot so tiles in the same
/// row stay level whatever the name length.
class MenuItemCard extends StatelessWidget {
  const MenuItemCard({
    super.key,
    required this.item,
    required this.busy,
    required this.onTap,
    required this.onAction,
    required this.actions,
  });

  final MenuItem item;
  final bool busy;
  final VoidCallback onTap;
  final ValueChanged<String> onAction;
  final List<PopupMenuEntry<String>> actions;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final nameStyle = theme.textTheme.titleSmall!.copyWith(
      fontWeight: FontWeight.w600,
      height: 1.3,
    );
    final nameHeight =
        MediaQuery.textScalerOf(context).scale(nameStyle.fontSize!) *
        nameStyle.height! *
        2;

    return Container(
      clipBehavior: Clip.antiAlias,
      // Flat card with a hairline, like every other card: a blurred shadow
      // per tile is costly in a grid of hundreds of dishes.
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MenuImage(
                url: item.imageUrl,
                borderRadius: 0,
                opacity: item.sellable ? 1 : 0.55,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: nameHeight,
                      child: Text(
                        item.name,
                        style: nameStyle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${item.group?.name ?? l10n.menuUngrouped}${item.group?.active == false ? ' · ${l10n.menuGroupInactiveShort}' : ''}${item.trackInventory ? ' · ${l10n.menuTrackInventoryShort}' : ''}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text.rich(
                      TextSpan(
                        text: menuMoney(item.salePrice),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                        children: [
                          TextSpan(
                            text: ' / ${item.baseUnit}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    // Under the text, never over the photo: readable on any
                    // picture and never under the ⋯ button.
                    _StatusPill(item: item),
                  ],
                ),
              ),
            ],
          ),
          // Above the content so the ripple also covers the photo.
          Positioned.fill(
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: busy ? null : onTap,
                onLongPress: busy || actions.isEmpty
                    ? null
                    : () => _showActions(context),
              ),
            ),
          ),
          Positioned(top: 4, right: 4, child: _menuButton(context, colors)),
        ],
      ),
    );
  }

  /// Long press offers the ⋯ actions in a sheet within reach of the thumb.
  Future<void> _showActions(BuildContext context) async {
    unawaited(HapticFeedback.mediumImpact());
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(
                item.name,
                style: Theme.of(sheetContext).textTheme.titleMedium,
              ),
            ),
            for (final entry in actions.whereType<PopupMenuItem<String>>())
              ListTile(
                enabled: entry.enabled,
                title: entry.child,
                onTap: () => Navigator.of(sheetContext).pop(entry.value),
              ),
          ],
        ),
      ),
    );
    if (action != null) onAction(action);
  }

  Widget _menuButton(BuildContext context, ColorScheme colors) {
    final background = colors.surface.withValues(alpha: 0.92);
    if (busy) {
      return Padding(
        padding: const EdgeInsets.all(4),
        child: Container(
          width: 40,
          height: 40,
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(color: background, shape: BoxShape.circle),
          child: const CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    if (actions.isEmpty) return const SizedBox.shrink();
    return PopupMenuButton<String>(
      tooltip: context.l10n.menuActionTooltip,
      onSelected: onAction,
      itemBuilder: (_) => actions,
      padding: EdgeInsets.zero,
      iconSize: 22,
      icon: const Icon(Icons.more_horiz),
      style: IconButton.styleFrom(
        backgroundColor: background,
        foregroundColor: colors.onSurface,
        fixedSize: const Size.square(40),
        minimumSize: const Size.square(40),
        padding: EdgeInsets.zero,
        // A 40dp disc that still answers taps across 48dp.
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
    );
  }
}

/// A single server-driven selling state, with an icon as well as a colour.
class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.item});
  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (label, tone, icon) = item.sellable
        ? (l10n.menuSellableYes, AppTone.success, Icons.check_circle_outline)
        : !item.active
        ? (
            l10n.menuStoppedSelling,
            AppTone.neutral,
            Icons.pause_circle_outline,
          )
        : item.availabilityStatus == AvailabilityStatus.outOfStock
        ? (
            l10n.menuAvailabilityOutOfStock,
            AppTone.warning,
            Icons.remove_shopping_cart_outlined,
          )
        : (l10n.menuSellableNo, AppTone.warning, Icons.error_outline);
    return StatusBadge(label: label, tone: tone, icon: icon);
  }
}
