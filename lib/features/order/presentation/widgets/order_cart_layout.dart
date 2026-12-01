import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../controllers/order_draft_controller.dart' show OrderDraftLine;
import '../../../../app/theme/app_tokens.dart';

/// From this width the menu and the cart sit side by side, as on a tablet in
/// landscape, so the cart never hides behind a tab.
const orderSplitMinWidth = 840.0;

double orderCartPaneWidth(double maxWidth) =>
    (maxWidth * 0.36).clamp(340.0, 440.0);

/// Keeps the slim phone [TabBar] pinned while the title bar, search box,
/// customer bar and category chips scroll away to give dishes more room.
class OrderPinnedTabBarDelegate extends SliverPersistentHeaderDelegate {
  const OrderPinnedTabBarDelegate({
    required this.tabBar,
    required this.backgroundColor,
  });

  final TabBar tabBar;
  final Color backgroundColor;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => ColoredBox(color: backgroundColor, child: tabBar);

  @override
  bool shouldRebuild(covariant OrderPinnedTabBarDelegate oldDelegate) =>
      tabBar != oldDelegate.tabBar ||
      backgroundColor != oldDelegate.backgroundColor;
}

/// Title row of the cart pane in the side-by-side layout.
class OrderCartPaneHeader extends StatelessWidget {
  const OrderCartPaneHeader({super.key, required this.title, this.count});
  final String title;

  /// Lines in the cart, shown as a pill after [title].
  final int? count;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Theme.of(context).colorScheme.surface,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xxl,
        AppSpacing.lg,
        AppSpacing.xxl,
        AppSpacing.md,
      ),
      child: Row(
        children: [
          Flexible(
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          if (count != null) ...[
            const SizedBox(width: AppSpacing.sm),
            OrderCartCount(count!),
          ],
        ],
      ),
    ),
  );
}

/// How many lines the cart holds: blue once there is something to send.
class OrderCartCount extends StatelessWidget {
  const OrderCartCount(this.count, {super.key});
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final has = count > 0;
    return Semantics(
      label: context.l10n.orderCartSemanticsCount(count),
      child: ExcludeSemantics(
        child: DecoratedBox(
          key: const ValueKey('cart-count'),
          decoration: BoxDecoration(
            color: has ? colors.primary : colors.surfaceContainerHighest,
            borderRadius: AppRadius.pillAll,
          ),
          // Never stretched by a tall parent such as a tab: a 20px pill,
          // round while the count has one digit.
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Text(
                  '$count',
                  textHeightBehavior: const TextHeightBehavior(
                    applyHeightToFirstAscent: false,
                    applyHeightToLastDescent: false,
                  ),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: has ? colors.onPrimary : colors.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                    height: 1,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

typedef RemovedOrderLine = ({OrderDraftLine line, int index});

/// Keeps the last removed cart line for a few seconds so it can be put back.
/// The undo sits in the cart where the line was, not in a snack bar that
/// would cover the send button.
mixin OrderCartUndo<T extends StatefulWidget> on State<T> {
  static const undoWindow = Duration(seconds: 6);
  RemovedOrderLine? removedLine;
  Timer? _undoTimer;

  /// Call after the controller dropped [line] from [index].
  void rememberRemoved(OrderDraftLine line, int index) {
    HapticFeedback.mediumImpact();
    _undoTimer?.cancel();
    setState(() => removedLine = (line: line, index: index));
    _undoTimer = Timer(undoWindow, () {
      if (mounted) setState(() => removedLine = null);
    });
  }

  /// The line to put back, clearing it so a second tap does nothing.
  RemovedOrderLine? takeRemoved() {
    final removed = removedLine;
    forgetRemoved();
    return removed;
  }

  void forgetRemoved() {
    _undoTimer?.cancel();
    _undoTimer = null;
    if (removedLine != null && mounted) setState(() => removedLine = null);
  }

  /// [tiles] with the undo row placed where the removed line used to be.
  List<Widget> withUndoTile(
    List<Widget> tiles, {
    required bool enabled,
    required VoidCallback onUndo,
  }) {
    final removed = removedLine;
    if (removed == null || !enabled) return tiles;
    return [...tiles]..insert(
      removed.index.clamp(0, tiles.length),
      OrderRemovedLineTile(
        key: ValueKey('cart-removed-${removed.line.id}'),
        name: removed.line.item.name,
        onUndo: onUndo,
      ),
    );
  }

  @override
  void dispose() {
    _undoTimer?.cancel();
    super.dispose();
  }
}

class OrderRemovedLineTile extends StatelessWidget {
  const OrderRemovedLineTile({
    super.key,
    required this.name,
    required this.onUndo,
  });
  final String name;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: AppRadius.buttonAll,
        border: Border.all(color: AppColors.grey300),
      ),
      child: Row(
        children: [
          const Icon(Icons.delete_outline, size: 18, color: AppColors.grey600),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.l10n.orderRemovedItem(name),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.grey700),
            ),
          ),
          TextButton.icon(
            key: const ValueKey('cart-undo-remove'),
            onPressed: onUndo,
            icon: const Icon(Icons.undo, size: 18),
            label: Text(context.l10n.orderUndo),
          ),
        ],
      ),
    ),
  );
}
