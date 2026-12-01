import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart' show currentSessionProvider;
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../domain/entities/recipe_cost_estimate.dart';
import '../../domain/policies/recipe_cost_comparison.dart';
import '../providers/recipe_providers.dart';
import 'recipe_cost_format.dart';
import 'recipe_dialogs.dart';
import '../../../../app/theme/app_tokens.dart';

class RecipeCostPanel extends ConsumerWidget {
  const RecipeCostPanel({
    super.key,
    required this.menuItemId,
    required this.recipeId,
  });
  final String menuItemId, recipeId;

  String _comparisonReason(AppLocalizations l10n, String reason) =>
      switch (reason) {
        'Chưa có giá bán hiện tại để đối chiếu.' =>
          l10n.recipeCostCompareNoSalePrice,
        'Chưa xác định được hai giá cùng loại tiền.' =>
          l10n.recipeCostCompareCurrencyMismatch,
        'Đơn vị bán khác đơn vị sản lượng; không quy đổi tự động.' =>
          l10n.recipeCostCompareUnitMismatch,
        _ => reason,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final cost = ref.watch(
      recipeCostProvider((menuItemId: menuItemId, recipeId: recipeId)),
    );
    final sale = ref.watch(recipeMenuPriceProvider(menuItemId));
    if (!cost.current) return const SizedBox.shrink();
    final value = cost.value, item = sale.menu;
    // Both resources are current reads in the same tenant scope. Menu prices
    // use the restaurant currency; the estimate supplies its authoritative code.
    final comparison =
        value == null ||
            cost.stale ||
            cost.loading ||
            cost.failure != null ||
            sale.failure != null
        ? null
        : RecipeCostComparison.evaluate(
            value,
            sale.stale || sale.loading ? null : item,
            saleCurrencyCode: item == null ? null : value.currencyCode,
          );
    final difference = comparison?.differenceCents;
    final warning = difference?.isNegative == true;
    return Card(
      key: ValueKey(('recipe-cost-panel', menuItemId, recipeId)),
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l10n.recipeCostPanelTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                OutlinedButton.icon(
                  key: const ValueKey('refresh-recipe-cost'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(48, 48),
                  ),
                  onPressed: cost.loading || sale.loading
                      ? null
                      : () async {
                          await Future.wait([cost.load(), sale.load()]);
                        },
                  icon: const Icon(Icons.refresh),
                  label: Text(l10n.recipeCostRefreshAction),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (cost.loading || sale.loading) const LinearProgressIndicator(),
            if (cost.failure != null)
              RecipeNotice(
                message: cost.failure!.message,
                // A missing ingredient price is something to fix, not an
                // error: orange with a way to fix it.
                error: cost.failure!.code != 'INGREDIENT_COST_NOT_CONFIGURED',
                warning: cost.failure!.code == 'INGREDIENT_COST_NOT_CONFIGURED',
                action:
                    cost.failure!.code == 'INGREDIENT_COST_NOT_CONFIGURED' &&
                        AccessPolicy.canIngredient(
                          ref.watch(currentSessionProvider),
                          'INGREDIENT_VIEW',
                        ) &&
                        GoRouter.maybeOf(context) != null
                    ? TextButton(
                        onPressed: () =>
                            context.go('/app/menu?tab=ingredients'),
                        child: Text(l10n.recipeCostConfigureIngredient),
                      )
                    : TextButton(
                        onPressed: cost.loading ? null : cost.load,
                        child: Text(l10n.recipeCostRetryCost),
                      ),
              ),
            if (sale.failure != null)
              RecipeNotice(
                message: l10n.recipeCostSaleLoadFailed(sale.failure!.message),
                action: TextButton(
                  onPressed: sale.loading ? null : sale.load,
                  child: Text(l10n.recipeCostRetrySale),
                ),
              ),
            if (value != null && (cost.stale || cost.loading))
              RecipeNotice(message: l10n.recipeCostStaleNotice),
            if (sale.stale)
              RecipeNotice(message: l10n.recipeCostSaleStaleNotice),
            // One label–value table instead of five large cards.
            Builder(
              builder: (context) {
                final rows = <Widget>[
                  _Metric(
                    label: item == null
                        ? l10n.recipeCostCurrentSaleLabel
                        : l10n.recipeCostCurrentSaleUnitLabel(item.baseUnit),
                    value: item == null
                        ? (sale.loading
                              ? l10n.recipeCostLoading
                              : l10n.recipeCostNoData)
                        : recipeCostCents(
                            BigInt.from(item.salePrice.minorUnits),
                            value?.currencyCode ?? '',
                          ),
                    note: !sale.allowed
                        ? l10n.recipeCostNoMenuPermission
                        : value == null && item != null
                        ? l10n.recipeCostCurrencyPending
                        : null,
                    icon: Icons.sell_outlined,
                  ),
                  _Metric(
                    label: l10n.menuManualRefCostLabel,
                    value: item == null
                        ? l10n.recipeCostNoData
                        : !item.costConfigured || item.costPrice == null
                        ? l10n.menuCostNotConfigured
                        : recipeCostCents(
                            BigInt.from(item.costPrice!.minorUnits),
                            value?.currencyCode ?? '',
                          ),
                    note: l10n.recipeCostManualNote,
                    icon: Icons.edit_note_outlined,
                  ),
                  _Metric(
                    label: value == null
                        ? l10n.recipeCostEstimatedLabel
                        : l10n.recipeCostEstimatedUnitLabel(value.yieldUnit),
                    value: value == null
                        ? (cost.loading
                              ? l10n.recipeCostLoading
                              : l10n.recipeCostNoData)
                        : recipeCostMoney(
                            value.costPerYieldUnit,
                            value.currencyCode,
                          ),
                    icon: Icons.calculate_outlined,
                  ),
                  _Metric(
                    label: l10n.recipeCostMarginLabel,
                    value: difference == null
                        ? l10n.recipeCostNotComparable
                        : recipeCostCents(difference, value!.currencyCode),
                    note: value == null ? null : '/ ${value.yieldUnit}',
                    warning: warning,
                    icon: Icons.compare_arrows,
                  ),
                  _Metric(
                    label: l10n.recipeCostRatioLabel,
                    value: comparison?.comparable != true
                        ? l10n.recipeCostCannotCompute
                        : comparison!.costPercentTenths == null
                        ? l10n.recipeCostNotApplicable
                        : recipeCostPercent(comparison.costPercentTenths!),
                    note: l10n.recipeCostRatioFormula,
                    icon: Icons.pie_chart_outline,
                  ),
                ];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, row) in rows.indexed) ...[
                      if (i > 0) const Divider(height: AppSpacing.lg),
                      row,
                    ],
                  ],
                );
              },
            ),
            if (comparison?.reason != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(_comparisonReason(l10n, comparison!.reason!)),
              ),
            if (warning)
              RecipeNotice(
                message: l10n.recipeCostHigherThanSaleWarning,
                error: true,
              ),
            const SizedBox(height: 12),
            Text(l10n.recipeCostExcludesOtherCosts),
            if (value != null) ...[
              const Divider(height: 32),
              Wrap(
                spacing: 24,
                runSpacing: 12,
                children: [
                  Text(
                    l10n.recipeCostTotalBatch(
                      recipeCostMoney(value.totalBatchCost, value.currencyCode),
                    ),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    l10n.recipeYieldLine(
                      recipeCostNumber(value.yieldQuantity),
                      value.yieldUnit,
                    ),
                  ),
                  Text(
                    l10n.recipeCostVersionStatus(
                      value.recipeVersion,
                      value.recipeActive
                          ? l10n.recipeActiveStatus
                          : l10n.recipeArchivedStatus,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(l10n.recipeCostBasisNote),
              if (!value.recipeActive)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(l10n.recipeCostHistoricalNote),
                ),
              Text(
                l10n.recipeCostEstimatedAt(formatLocalDate(value.estimatedAt)),
              ),
              if (value.warnings.isNotEmpty)
                RecipeNotice(
                  message: l10n.recipeCostWarningsHeader(
                    value.warnings
                        .map(
                          (w) =>
                              '${value.ingredients.firstWhere((i) => i.ingredientId == w.ingredientId).name}: ${w.message}',
                        )
                        .join('\n'),
                  ),
                ),
              const SizedBox(height: 16),
              ExpansionTile(
                key: PageStorageKey((
                  'recipe-cost-breakdown',
                  menuItemId,
                  recipeId,
                )),
                tilePadding: EdgeInsets.zero,
                title: Text(
                  l10n.recipeCostBreakdownTitle(value.ingredients.length),
                ),
                children: [_IngredientCosts(estimate: value)],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.icon,
    this.note,
    this.warning = false,
  });
  final String label, value;
  final String? note;
  final IconData icon;
  final bool warning;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final accent = warning ? colors.error : colors.primary;
    // Label (and its note) on the left, the value on the right; with large
    // text the value drops under the label.
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: accent),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            overflowAlignment: OverflowBarAlignment.end,
            spacing: AppSpacing.md,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(label, style: theme.textTheme.bodyMedium),
                  if (note != null)
                    Text(
                      note!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
              Text(
                value,
                textAlign: TextAlign.end,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: warning ? colors.error : null,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IngredientCosts extends StatelessWidget {
  const _IngredientCosts({required this.estimate});
  final RecipeCostEstimate estimate;
  bool warned(String id) => estimate.warnings.any((e) => e.ingredientId == id);
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, box) {
        final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
        if (box.maxWidth >= 1100 && scale <= 1.3) {
          return SingleChildScrollView(
            key: PageStorageKey((
              'recipe-cost-lines-scroll',
              estimate.menuItemId,
              estimate.recipeId,
            )),
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: [
                DataColumn(label: Text(l10n.recipeCostColIngredientSku)),
                DataColumn(label: Text(l10n.recipeCostColUnit)),
                DataColumn(label: Text(l10n.recipeCostColQuantity)),
                DataColumn(label: Text(l10n.recipeCostColWaste)),
                DataColumn(label: Text(l10n.recipeCostColGrossQuantity)),
                DataColumn(label: Text(l10n.recipeCostColUnitCost)),
                DataColumn(label: Text(l10n.recipeCostColLineCost)),
              ],
              dataRowMinHeight: 72,
              dataRowMaxHeight: 128,
              rows: [
                for (final row in estimate.ingredients)
                  DataRow(
                    cells: [
                      DataCell(
                        SizedBox(
                          width: 220,
                          child: Text(
                            '${row.name}${row.sku == null ? '' : '\n${row.sku}'}${warned(row.ingredientId) ? '\n${l10n.recipeCostCheckRefPrice}' : ''}',
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      DataCell(Text(row.unit)),
                      DataCell(Text(recipeCostNumber(row.quantity))),
                      DataCell(Text('${recipeCostNumber(row.wastePercent)}%')),
                      DataCell(Text(recipeCostNumber(row.grossQuantity))),
                      DataCell(
                        Text(
                          '${recipeCostMoney(row.unitCost, estimate.currencyCode)}/${row.unit}',
                        ),
                      ),
                      DataCell(
                        Text(
                          recipeCostMoney(row.lineCost, estimate.currencyCode),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final row in estimate.ingredients)
              Container(
                key: ValueKey(('recipe-cost-line', row.ingredientId)),
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: AppRadius.mdAll,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      row.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (row.sku != null) Text(l10n.menuSkuLine(row.sku!)),
                    const SizedBox(height: 8),
                    Text(
                      l10n.recipeQuantityLine(
                        recipeCostNumber(row.quantity),
                        row.unit,
                      ),
                    ),
                    Text(
                      l10n.recipeWasteLine(recipeCostNumber(row.wastePercent)),
                    ),
                    Text(
                      l10n.recipeCostGrossQuantityLine(
                        recipeCostNumber(row.grossQuantity),
                        row.unit,
                      ),
                    ),
                    Text(
                      l10n.recipeCostUnitPriceLine(
                        recipeCostMoney(row.unitCost, estimate.currencyCode),
                        row.unit,
                      ),
                    ),
                    Text(
                      l10n.recipeCostLineTotal(
                        recipeCostMoney(row.lineCost, estimate.currencyCode),
                      ),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    if (warned(row.ingredientId))
                      Text(l10n.recipeCostCheckRefPrice),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
