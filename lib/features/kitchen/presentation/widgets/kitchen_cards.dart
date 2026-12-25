import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/formatters/elapsed.dart';
import '../../../../core/ui/widgets/elapsed_text.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../order/domain/entities/order_entities.dart';
import '../../domain/entities/kitchen_queue.dart';

/// Kitchen colours stay as staff know them: orange waits, blue cooks, green
/// is ready. Every status also carries an icon and a word.
abstract final class KitchenStyle {
  static Color color(OrderItemStatus status) => switch (status) {
    OrderItemStatus.pending => AppColors.warning,
    OrderItemStatus.cooking => AppColors.infoStrong,
    _ => AppColors.success,
  };

  static AppTone tone(OrderItemStatus status) => switch (status) {
    OrderItemStatus.pending => AppTone.warning,
    OrderItemStatus.cooking => AppTone.info,
    _ => AppTone.success,
  };

  static IconData icon(OrderItemStatus status) => switch (status) {
    OrderItemStatus.pending => Icons.hourglass_empty,
    OrderItemStatus.cooking => Icons.local_fire_department_outlined,
    _ => Icons.check_circle_outline,
  };

  static String label(OrderItemStatus status, [AppLocalizations? l10n]) {
    final t = l10n ?? currentL10n;
    return switch (status) {
      OrderItemStatus.pending => t.kitchenStatusPending,
      OrderItemStatus.cooking => t.kitchenStatusCooking,
      _ => t.orderLabelStatusReady,
    };
  }

  static const warningAfter = Duration(minutes: 20);
}

/// Localized seating text for a kitchen queue item ("Mang đi" / "Takeaway",
/// or table name/code, or "Tại bàn" / "Dine-in").
String kitchenSeatingLabel(AppLocalizations l10n, KitchenQueueItem item) {
  if (item.serviceType == ServiceType.takeaway) {
    return l10n.orderLabelServiceTakeaway;
  }
  return item.seating.isEmpty ? l10n.orderLabelServiceDineIn : item.seating;
}

/// Larger type and buttons on a landscape tablet read from 1–2 m away.
class KitchenDensity extends InheritedWidget {
  const KitchenDensity({super.key, required this.large, required super.child});
  final bool large;

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<KitchenDensity>()?.large ??
      false;

  @override
  bool updateShouldNotify(KitchenDensity old) => old.large != large;
}

double _buttonHeight(BuildContext context) =>
    KitchenDensity.of(context) ? 56 : 48;

/// How long a dish has waited, in the largest units that read naturally.
String kitchenWaited(Duration elapsed, [AppLocalizations? l10n]) =>
    formatElapsed(elapsed, l10n);

class KitchenStatusBadge extends StatelessWidget {
  const KitchenStatusBadge({super.key, required this.status});
  final OrderItemStatus status;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: const Duration(milliseconds: 160),
    switchInCurve: Curves.easeOutCubic,
    switchOutCurve: Curves.easeOutCubic,
    child: StatusBadge(
      key: ValueKey(status),
      label: KitchenStyle.label(status, context.l10n),
      tone: KitchenStyle.tone(status),
      icon: KitchenStyle.icon(status),
    ),
  );
}

/// Where the dish goes (table or takeaway), how long it has waited, when it
/// was sent and the order code to cross-check.
class KitchenQueueContext extends StatelessWidget {
  const KitchenQueueContext({
    super.key,
    required this.item,
    required this.clock,
    this.showSeating = true,
  });
  final KitchenQueueItem item;

  /// The board's clock; the waited time below refreshes each minute.
  final DateTime Function() clock;

  /// Order cards already name the seating in their title.
  final bool showSeating;

  @override
  Widget build(BuildContext context) =>
      MinuteTickerBuilder(builder: (context, _) => _build(context, clock()));

  Widget _build(BuildContext context, DateTime now) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final large = KitchenDensity.of(context);
    final elapsed = now.difference(item.queuedAt);
    final local = item.queuedAt.toLocal();
    final time =
        '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
    final delayed = elapsed >= KitchenStyle.warningAfter;
    final danger = context.tone(AppTone.danger).foreground;
    final timeStyle =
        (large ? theme.textTheme.titleMedium : theme.textTheme.titleSmall)
            ?.copyWith(
              color: delayed ? danger : colors.onSurface,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showSeating) KitchenSeating(item: item),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            // Late dishes get a warning icon, not only a red colour.
            Icon(
              delayed ? Icons.warning_amber_rounded : Icons.schedule,
              size: large ? 20 : 18,
              color: delayed ? danger : colors.onSurfaceVariant,
            ),
            Text(kitchenWaited(elapsed, context.l10n), style: timeStyle),
            Text(
              context.l10n.kitchenOrderedAt(time),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          item.orderCode,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

/// "Bàn 1 · B1" or "Mang đi", with its icon.
class KitchenSeating extends StatelessWidget {
  const KitchenSeating({super.key, required this.item, this.title = false});
  final KitchenQueueItem item;

  /// Order cards use it as their heading.
  final bool title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final large = KitchenDensity.of(context);
    final takeaway = item.serviceType == ServiceType.takeaway;
    final style = title
        ? (large ? theme.textTheme.headlineSmall : theme.textTheme.titleLarge)
        : (large ? theme.textTheme.titleLarge : theme.textTheme.titleMedium);
    return Row(
      children: [
        Icon(
          takeaway
              ? Icons.shopping_bag_outlined
              : Icons.table_restaurant_outlined,
          size: large ? 24 : 20,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            kitchenSeatingLabel(context.l10n, item),
            style: style?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

/// A card with a 4px status stripe on top.
class _KitchenCard extends StatelessWidget {
  const _KitchenCard({required this.accent, required this.child});
  final Color accent;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          height: AppSpacing.xs,
          color: accent,
        ),
        Padding(
          padding: EdgeInsets.all(
            KitchenDensity.of(context) ? AppSpacing.xl : AppSpacing.lg,
          ),
          child: child,
        ),
      ],
    ),
  );
}

/// Full note, never cut: it is what the cook must not miss.
class _Note extends StatelessWidget {
  const _Note(this.note);
  final String note;

  @override
  Widget build(BuildContext context) {
    final warning = context.tone(AppTone.warning);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: warning.background,
        borderRadius: AppRadius.smAll,
        border: Border.all(color: warning.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.sticky_note_2_outlined,
              size: 18,
              color: warning.foreground,
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                context.l10n.tableNotePrefix(note),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: warning.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _spinner(Color color) => SizedBox.square(
  dimension: 18,
  child: CircularProgressIndicator(strokeWidth: 2.5, color: color),
);

class KitchenItemCard extends StatelessWidget {
  const KitchenItemCard({
    super.key,
    required this.item,
    required this.clock,
    required this.busy,
    this.onStart,
    this.onReady,
    this.onServe,
    this.showReject = false,
    this.onReject,
  });
  final KitchenQueueItem item;

  /// The board's clock; the waited time below refreshes each minute.
  final DateTime Function() clock;
  final bool busy;
  final bool showReject;
  final VoidCallback? onStart, onReady, onServe, onReject;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final large = KitchenDensity.of(context);
    final statusColor = KitchenStyle.color(item.itemStatus);
    final pending = item.itemStatus == OrderItemStatus.pending;
    final status = context.tone(KitchenStyle.tone(item.itemStatus));
    return _KitchenCard(
      accent: statusColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // What to make and how much: the largest text on the card.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                decoration: BoxDecoration(
                  color: status.background,
                  borderRadius: AppRadius.buttonAll,
                  border: Border.all(color: status.border),
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: large ? 72 : 60),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${item.quantity}',
                          style:
                              (large
                                      ? theme.textTheme.headlineMedium
                                      : theme.textTheme.headlineSmall)
                                  ?.copyWith(
                                    color: status.foreground,
                                    fontWeight: FontWeight.w700,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                        ),
                        Text(
                          item.unit,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: status.foreground,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.itemName,
                      style:
                          (large
                                  ? theme.textTheme.headlineSmall
                                  : theme.textTheme.titleLarge)
                              ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    KitchenStatusBadge(status: item.itemStatus),
                  ],
                ),
              ),
            ],
          ),
          if (item.note?.trim().isNotEmpty == true) ...[
            const SizedBox(height: AppSpacing.md),
            _Note(item.note!),
          ],
          Divider(height: AppSpacing.xxl, color: colors.outlineVariant),
          KitchenQueueContext(item: item, clock: clock),
          const SizedBox(height: AppSpacing.md),
          if (item.itemStatus == OrderItemStatus.ready &&
              (onServe != null || busy))
            KitchenServeButton(
              key: ValueKey('kitchen-serve-${item.key}'),
              busy: busy,
              onPressed: onServe,
            )
          else if (item.itemStatus == OrderItemStatus.ready)
            Row(
              children: [
                Icon(Icons.check_circle_outline, color: status.foreground),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  context.l10n.kitchenReadyToServe,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: status.foreground,
                  ),
                ),
              ],
            )
          else
            FilledButton.icon(
              key: ValueKey('kitchen-action-${item.key}'),
              style: FilledButton.styleFrom(
                minimumSize: Size(double.infinity, _buttonHeight(context)),
                backgroundColor: statusColor,
                foregroundColor: colors.onPrimary,
                disabledBackgroundColor: busy
                    ? statusColor.withValues(alpha: 0.72)
                    : null,
                disabledForegroundColor: busy ? colors.onPrimary : null,
                textStyle: large
                    ? theme.textTheme.titleMedium
                    : theme.textTheme.titleSmall,
              ),
              onPressed: busy ? null : (pending ? onStart : onReady),
              icon: busy
                  ? _spinner(colors.onPrimary)
                  : Icon(
                      pending
                          ? Icons.local_fire_department_outlined
                          : Icons.done,
                    ),
              label: Text(
                busy
                    ? context.l10n.kitchenSending
                    : (pending
                          ? context.l10n.kitchenStartCooking
                          : context.l10n.kitchenMarkDone),
              ),
            ),
          if (item.itemStatus != OrderItemStatus.ready &&
              (showReject || onReject != null)) ...[
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              key: ValueKey('kitchen-reject-${item.key}'),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, _buttonHeight(context) - 4),
                foregroundColor: AppColors.danger,
                side: BorderSide(
                  color: busy || onReject == null
                      ? colors.outlineVariant
                      : AppColors.danger.withValues(alpha: 0.6),
                ),
              ),
              onPressed: busy ? null : onReject,
              icon: const Icon(Icons.block_outlined, size: 18),
              label: Text(context.l10n.kitchenRejectItemAction),
            ),
          ],
        ],
      ),
    );
  }
}

class KitchenOrderCard extends StatelessWidget {
  const KitchenOrderCard({
    super.key,
    required this.items,
    required this.clock,
    required this.complete,
    required this.busy,
    required this.actionFor,
    this.showRejectFor,
    this.rejectFor,
    this.onReadyOrder,
    this.onServeOrder,
    this.orderStatus,
  });
  final List<KitchenQueueItem> items;

  /// The board's clock; the waited time below refreshes each minute.
  final DateTime Function() clock;
  final bool complete, busy;
  final OrderStatus? orderStatus;
  final VoidCallback? onReadyOrder;

  /// Hands over the dishes that are ready; null when the user can't.
  final VoidCallback? onServeOrder;
  final VoidCallback? Function(KitchenQueueItem) actionFor;
  final bool Function(KitchenQueueItem)? showRejectFor;
  final VoidCallback? Function(KitchenQueueItem)? rejectFor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final large = KitchenDensity.of(context);
    // Progress counts only the lines in the queue, never the order's history.
    final ready = items
        .where((r) => r.itemStatus == OrderItemStatus.ready)
        .length;
    final allReady = ready == items.length;
    final hasCooking = items.any(
      (r) => r.itemStatus == OrderItemStatus.cooking,
    );
    final success = context.tone(AppTone.success);
    final accent = allReady
        ? AppColors.success
        : hasCooking
        ? AppColors.infoStrong
        : AppColors.warning;

    return _KitchenCard(
      accent: accent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          KitchenSeating(item: items.first, title: true),
          KitchenQueueContext(
            item: items.first,
            clock: clock,
            showSeating: false,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: AppRadius.pillAll,
                  child: LinearProgressIndicator(
                    value: items.isEmpty ? 0 : ready / items.length,
                    minHeight: 6,
                    color: success.foreground,
                    backgroundColor: colors.surfaceContainer,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Flexible(
                flex: 2,
                child: Text(
                  '${context.l10n.kitchenProgressItems(ready, items.length)}${complete ? '' : context.l10n.kitchenIncompleteSuffix}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          for (final item in items) ...[
            Divider(height: AppSpacing.xl, color: colors.outlineVariant),
            Text(
              '${item.quantity} ${item.unit} · ${item.itemName}',
              style:
                  (large
                          ? theme.textTheme.titleLarge
                          : theme.textTheme.titleMedium)
                      ?.copyWith(fontWeight: FontWeight.w700),
            ),
            if (item.note?.trim().isNotEmpty == true) ...[
              const SizedBox(height: AppSpacing.xs),
              _Note(item.note!),
            ],
            const SizedBox(height: AppSpacing.sm),
            // Badge left, the dish's button right.
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                KitchenStatusBadge(status: item.itemStatus),
                if (item.itemStatus != OrderItemStatus.ready)
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if ((showRejectFor?.call(item) ?? false) ||
                          rejectFor?.call(item) != null)
                        TextButton.icon(
                          key: ValueKey('kitchen-order-reject-${item.key}'),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.danger,
                            minimumSize: Size(48, _buttonHeight(context)),
                          ),
                          onPressed: busy ? null : rejectFor?.call(item),
                          icon: const Icon(Icons.block_outlined, size: 18),
                          label: Text(context.l10n.kitchenRejectItemAction),
                        ),
                      _lineButton(context, item),
                    ],
                  ),
              ],
            ),
          ],
          Divider(height: AppSpacing.xl, color: colors.outlineVariant),
          if (orderStatus == OrderStatus.served)
            Text(
              context.l10n.kitchenOrderServed,
              style: theme.textTheme.titleSmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            )
          else if ((allReady || orderStatus == OrderStatus.ready) &&
              (onServeOrder != null || busy))
            KitchenServeButton(
              key: ValueKey('serve-order-${items.first.orderId}'),
              busy: busy,
              onPressed: onServeOrder,
            )
          else if (allReady || orderStatus == OrderStatus.ready)
            Row(
              children: [
                Icon(Icons.check_circle_outline, color: success.foreground),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  context.l10n.kitchenWaitingToServe,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: success.foreground,
                  ),
                ),
              ],
            )
          // A button that can't be pressed is noise; it appears once
          // the whole order can be marked ready.
          else if (onReadyOrder != null || busy)
            FilledButton.icon(
              key: ValueKey('ready-order-${items.first.orderId}'),
              style: FilledButton.styleFrom(
                minimumSize: Size(double.infinity, _buttonHeight(context)),
                disabledBackgroundColor: busy
                    ? colors.primary.withValues(alpha: 0.72)
                    : null,
                disabledForegroundColor: busy ? colors.onPrimary : null,
                textStyle: large
                    ? theme.textTheme.titleMedium
                    : theme.textTheme.titleSmall,
              ),
              onPressed: busy ? null : onReadyOrder,
              icon: busy
                  ? _spinner(colors.onPrimary)
                  : const Icon(Icons.done_all),
              label: Text(
                busy
                    ? context.l10n.kitchenSending
                    : context.l10n.kitchenReadyWholeOrder,
              ),
            ),
        ],
      ),
    );
  }

  /// Outlined in the status colour, with its icon.
  Widget _lineButton(BuildContext context, KitchenQueueItem item) {
    final l10n = context.l10n;
    final pending = item.itemStatus == OrderItemStatus.pending;
    final color = KitchenStyle.color(item.itemStatus);
    final onPressed = busy ? null : actionFor(item);
    return OutlinedButton.icon(
      key: ValueKey('kitchen-order-action-${item.key}'),
      style: OutlinedButton.styleFrom(
        minimumSize: Size(64, _buttonHeight(context)),
        foregroundColor: color,
        side: BorderSide(
          color: onPressed == null
              ? Theme.of(context).colorScheme.outlineVariant
              : color,
          width: 1.5,
        ),
      ),
      onPressed: onPressed,
      icon: Icon(pending ? Icons.local_fire_department_outlined : Icons.done),
      label: Text(pending ? l10n.kitchenStartCooking : l10n.kitchenMarkDone),
    );
  }
}

/// Green "Đã giao" button shared by order cards and the serving list.
class KitchenServeButton extends StatelessWidget {
  const KitchenServeButton({
    super.key,
    required this.busy,
    this.onPressed,
    this.compact = false,
  });
  final bool busy, compact;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.success,
        foregroundColor: colors.onPrimary,
        disabledBackgroundColor: busy
            ? AppColors.success.withValues(alpha: 0.72)
            : null,
        disabledForegroundColor: busy ? colors.onPrimary : null,
        minimumSize: Size(
          compact ? 64 : double.infinity,
          _buttonHeight(context),
        ),
      ),
      onPressed: busy ? null : onPressed,
      icon: busy
          ? _spinner(colors.onPrimary)
          : const Icon(Icons.room_service_outlined),
      label: Text(busy ? l10n.kitchenSending : l10n.kitchenDelivered),
    );
  }
}

/// Ready dishes waiting to be taken out, one compact row per order, so the
/// to-do view stays about cooking.
class KitchenServingList extends StatelessWidget {
  const KitchenServingList({
    super.key,
    required this.orders,
    required this.clock,
    required this.expanded,
    required this.onToggle,
    required this.busy,
    required this.onServe,
  });
  final List<List<KitchenQueueItem>> orders;

  /// The board's clock; the waited time below refreshes each minute.
  final DateTime Function() clock;
  final bool expanded;
  final VoidCallback onToggle;
  final bool Function(String orderId) busy;

  /// Null for an order the user can't hand over.
  final VoidCallback? Function(String orderId) onServe;

  @override
  Widget build(BuildContext context) {
    final success = context.tone(AppTone.success);
    final dishes = orders.fold(0, (sum, order) => sum + order.length);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: success.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: success.background,
            child: InkWell(
              key: const ValueKey('kitchen-serving-toggle'),
              onTap: onToggle,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: success.foreground,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          context.l10n.kitchenServingHeader(
                            dishes,
                            orders.length,
                          ),
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(color: success.foreground),
                        ),
                      ),
                      Icon(expanded ? Icons.expand_less : Icons.expand_more),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: expanded
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < orders.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        _ServingRow(
                          key: ValueKey(
                            'kitchen-serving-${orders[i].first.orderId}',
                          ),
                          items: orders[i],
                          clock: clock,
                          busy: busy(orders[i].first.orderId),
                          onServe: onServe(orders[i].first.orderId),
                        ),
                      ],
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _ServingRow extends StatelessWidget {
  const _ServingRow({
    super.key,
    required this.items,
    required this.clock,
    required this.busy,
    this.onServe,
  });
  final List<KitchenQueueItem> items;

  /// The board's clock; the waited time below refreshes each minute.
  final DateTime Function() clock;
  final bool busy;
  final VoidCallback? onServe;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final first = items.first;
    // The oldest dish decides how long the order has waited.
    final since = items
        .map((r) => r.queuedAt)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  first.serviceType == ServiceType.takeaway
                      ? context.l10n.orderLabelServiceTakeaway
                      : (first.seating.isEmpty
                            ? first.orderCode
                            : first.seating),
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    for (final r in items)
                      '${r.quantity} ${r.unit} ${r.itemName}',
                  ].join(', '),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                MinuteTickerBuilder(
                  builder: (context, _) {
                    final l10n = context.l10n;
                    final elapsed = clock().difference(since);
                    return Text(
                      l10n.kitchenWaitedPrefix(kitchenWaited(elapsed, l10n)),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: elapsed >= KitchenStyle.warningAfter
                            ? context.tone(AppTone.danger).foreground
                            : colors.onSurfaceVariant,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          if (onServe != null || busy) ...[
            const SizedBox(width: AppSpacing.sm),
            KitchenServeButton(
              key: ValueKey('serve-row-${first.orderId}'),
              busy: busy,
              compact: true,
              onPressed: onServe,
            ),
          ],
        ],
      ),
    );
  }
}

/// What the kitchen still has to cook, dish by dish; read-only.
class KitchenSummaryBar extends StatelessWidget {
  const KitchenSummaryBar({
    super.key,
    required this.items,
    required this.complete,
  });
  final List<KitchenQueueItem> items;
  final bool complete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final large = KitchenDensity.of(context);
    final summaries = summarizeKitchenDishes(items);
    return Card(
      margin: EdgeInsets.zero,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${context.l10n.kitchenSummaryTitle}${complete ? '' : context.l10n.kitchenIncompleteSuffix}',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (summaries.isEmpty)
                Text(
                  context.l10n.kitchenSummaryEmpty,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              for (final summary in summaries)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  // Quantities keep their decimals and units are never merged.
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${summary.quantity} ${summary.unit}',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: colors.primary,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        TextSpan(
                          text:
                              ' · ${summary.name}'
                              '${summary.note?.isNotEmpty == true ? ' · ${summary.note}' : ''}',
                        ),
                      ],
                    ),
                    style: large
                        ? theme.textTheme.titleMedium
                        : theme.textTheme.titleSmall,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
