import 'package:flutter/material.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/values/ingredient_quantity.dart';
import '../../domain/policies/stock_shortage_summary.dart';
import 'order_ingredient_dialog.dart' show ingredientNumber;
import '../../../../app/theme/app_tokens.dart';

String _amount(IngredientQuantity q, String unit) =>
    '${ingredientNumber(q)} $unit';

/// Lists the dishes the kitchen can't make from stock right now. The refused
/// command changed nothing, so the dialog only informs; the cart stays as is.
///
/// [cart] recovers each line's note; [onEditCart] adds a shortcut to the cart.
Future<void> showStockShortageDialog(
  BuildContext context,
  StockShortage shortage, {
  List<ShortageCartLine> cart = const [],
  VoidCallback? onEditCart,
}) => showDialog<void>(
  context: context,
  builder: (_) => StockShortageDialog(
    dishes: summarizeShortage(shortage, cart: cart),
    onEditCart: onEditCart,
  ),
);

class StockShortageDialog extends StatelessWidget {
  const StockShortageDialog({super.key, required this.dishes, this.onEditCart});
  final List<ShortageDish> dishes;
  final VoidCallback? onEditCart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    void close() => Navigator.of(context).pop();
    return AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      scrollable: true,
      icon: Icon(Icons.inventory_2_outlined, color: scheme.error),
      title: Text(l10n.orderShortageTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              dishes.length == 1
                  ? l10n.orderShortageSingle
                  : l10n.orderShortageMultiple(dishes.length),
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              l10n.orderShortageNothingSent,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            for (final (i, dish) in dishes.indexed) ...[
              if (i > 0) const SizedBox(height: 10),
              _DishCard(dish),
            ],
          ],
        ),
      ),
      actions: [
        if (onEditCart == null)
          FilledButton(onPressed: close, child: Text(l10n.orderShortageGotIt))
        else ...[
          TextButton(onPressed: close, child: Text(l10n.commonClose)),
          FilledButton(
            key: const ValueKey('stock-shortage-edit-cart'),
            onPressed: () {
              close();
              onEditCart!();
            },
            child: Text(l10n.orderShortageEditCart),
          ),
        ],
      ],
    );
  }
}

class _DishCard extends StatelessWidget {
  const _DishCard(this.dish);
  final ShortageDish dish;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final unit = dish.unit;
    final (chip, chipBack, chipFore) = switch (dish.verdict) {
      ShortageVerdict.reduce => (
        l10n.orderShortageReduceChip(_amount(dish.reduceBy!, unit)),
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      ShortageVerdict.soldOut => (
        l10n.orderShortageSoldOutChip,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
      ShortageVerdict.unknown => (
        l10n.orderShortageInsufficientChip,
        scheme.errorContainer,
        scheme.onErrorContainer,
      ),
    };
    final ordered = l10n.orderShortageOrdered(_amount(dish.requested, unit));
    final summary = switch (dish.verdict) {
      ShortageVerdict.reduce => l10n.orderShortageCanMake(
        ordered,
        _amount(dish.canMake!, unit),
      ),
      ShortageVerdict.soldOut => l10n.orderShortageOutOfStockSummary(ordered),
      ShortageVerdict.unknown => l10n.orderShortageInsufficientSummary(ordered),
    };
    final several = dish.portions.length > 1;
    final hints = [
      if (dish.verdict == ShortageVerdict.soldOut)
        l10n.orderShortageRemoveDishHint,
      if (dish.verdict == ShortageVerdict.reduce &&
          several &&
          dish.sharedWith.isEmpty &&
          !dish.mayShareWithOthers)
        l10n.orderShortageReduceAnyHint,
      if (dish.sharedWith.isNotEmpty)
        l10n.orderShortageSharedWithHint(dish.sharedWith.join(', '))
      else if (dish.mayShareWithOthers)
        l10n.orderShortageMayShareHint,
    ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: AppRadius.mdAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  dish.name,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: chipBack,
                    borderRadius: AppRadius.pillAll,
                  ),
                  child: Text(
                    chip,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: chipFore,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(summary, style: theme.textTheme.bodyMedium),
          if (several) ...[
            const SizedBox(height: 6),
            for (final (i, portion) in dish.portions.indexed)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('•  ', style: muted),
                    Expanded(
                      child: Text(
                        !portion.matched
                            ? l10n.orderShortagePortionIndex(i + 1)
                            : portion.note ?? l10n.orderNoNote,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _amount(portion.quantity, unit),
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          for (final hint in hints)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(hint, style: muted),
            ),
          if (dish.ingredients case final rows? when rows.isNotEmpty) ...[
            const SizedBox(height: 8),
            for (final row in rows)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: l10n.orderShortageMissingIngredient(row.name),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(
                        text: l10n.orderShortageIngredientDetail(
                          _amount(row.availableQuantity, row.unit),
                          _amount(row.requiredQuantity, row.unit),
                        ),
                      ),
                    ],
                  ),
                  style: theme.textTheme.bodySmall,
                ),
              ),
          ],
        ],
      ),
    );
  }
}
