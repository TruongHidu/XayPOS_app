import 'package:flutter/material.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../domain/entities/ingredient.dart';
import '../controllers/ingredient_controller.dart';
import 'menu_details.dart';
import 'menu_dialogs.dart';
import '../../../../app/theme/app_tokens.dart';

class IngredientList extends StatefulWidget {
  const IngredientList({
    super.key,
    required this.controller,
    required this.canCreate,
    required this.canUpdate,
    required this.canDelete,
    required this.opening,
    required this.onAction,
  });

  final IngredientController controller;
  final bool canCreate, canUpdate, canDelete;
  final Set<String> opening;
  final Future<void> Function(Ingredient, String) onAction;

  @override
  State<IngredientList> createState() => _IngredientListState();
}

class _IngredientListState extends State<IngredientList> {
  IngredientController get controller => widget.controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = controller.state;
    final query = state.query;
    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;

    return LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LoadingStrip(loading: state.loading),
          MenuFailurePanel(
            failure: state.failure,
            onReload: controller.load,
            reloadLabel: l10n.commonRetry,
          ),
          if (state.loading && !state.hasLoaded) const ListSkeleton(),
          if (state.hasLoaded &&
              !state.loading &&
              state.failure == null &&
              state.rows.isEmpty)
            EmptyState(
              icon: Icons.kitchen_outlined,
              message: query.hasFilters
                  ? l10n.menuNoFilterResults
                  : l10n.menuNoIngredients,
              hint: widget.canCreate && !query.hasFilters
                  ? l10n.menuAddFabHint
                  : null,
            ),
          if (state.rows.isNotEmpty) ...[
            const SizedBox(height: 8),
            if (constraints.maxWidth >= 900 * textScale)
              _table(constraints.maxWidth, textScale)
            else
              ResponsiveColumns(
                minColumnWidth: 300 * textScale.clamp(1.0, double.infinity),
                maxColumns: 4,
                spacing: 12,
                children: [for (final item in state.rows) _card(item)],
              ),
          ],
        ],
      ),
    );
  }

  bool _busy(Ingredient item) =>
      controller.isPending(item.id) || widget.opening.contains(item.id);

  Widget _actions(Ingredient item) {
    final l10n = context.l10n;
    return PopupMenuButton<String>(
      tooltip: l10n.menuIngredientActionsTooltip,
      enabled: !_busy(item),
      onSelected: (action) => widget.onAction(item, action),
      itemBuilder: (_) => [
        PopupMenuItem(value: 'view', child: Text(l10n.menuActionDetails)),
        if (widget.canUpdate) ...[
          PopupMenuItem(value: 'edit', child: Text(l10n.menuActionEditInfo)),
          PopupMenuItem(
            value: 'status',
            child: Text(
              item.active
                  ? l10n.menuIngredientInactive
                  : l10n.menuActionEnableIngredient,
            ),
          ),
        ],
        if (widget.canDelete)
          PopupMenuItem(
            value: 'delete',
            child: Text(l10n.menuDeleteIngredientLabel),
          ),
      ],
      icon: _busy(item)
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.more_vert),
    );
  }

  Widget _card(Ingredient item) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: InkWell(
        onTap: _busy(item) ? null : () => widget.onAction(item, 'view'),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 4, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  _actions(item),
                ],
              ),
              Text(
                item.costConfigured
                    ? l10n.menuIngredientRefCost(
                        menuMoney(item.costPrice),
                        item.baseUnit,
                      )
                    : l10n.menuCostNotConfigured,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: item.costConfigured
                      ? colors.primary
                      : colors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  MenuBadge(
                    label: item.active
                        ? l10n.menuIngredientActive
                        : l10n.menuIngredientInactive,
                    positive: item.active,
                  ),
                  MenuBadge(
                    label: item.trackInventory
                        ? l10n.menuTrackInventory
                        : l10n.menuNoTrackInventory,
                    positive: item.trackInventory,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _table(double width, double textScale) {
    final l10n = context.l10n;
    return Card(
      margin: EdgeInsets.zero,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: width),
          child: DataTable(
            showCheckboxColumn: false,
            headingRowHeight: 56 * textScale,
            dataRowMinHeight: 64,
            dataRowMaxHeight: double.infinity,
            columns: [
              DataColumn(label: Text(l10n.menuColIngredientName)),
              DataColumn(label: Text(l10n.menuSkuLabel)),
              DataColumn(label: Text(l10n.menuColBaseUnit)),
              DataColumn(label: Text(l10n.menuColCostPerUnit), numeric: true),
              DataColumn(label: Text(l10n.menuTrackInventory)),
              DataColumn(label: Text(l10n.menuStatusLabel)),
              DataColumn(label: Text(l10n.menuActionTooltip)),
            ],
            rows: [
              for (final item in controller.state.rows)
                DataRow(
                  key: ValueKey(item.id),
                  onSelectChanged: _busy(item)
                      ? null
                      : (_) => widget.onAction(item, 'view'),
                  cells: [
                    DataCell(Text(item.name)),
                    DataCell(Text(item.sku ?? '—')),
                    DataCell(Text(item.baseUnit)),
                    DataCell(
                      Text(
                        item.costConfigured
                            ? menuMoney(item.costPrice)
                            : l10n.menuCostNotConfigured,
                      ),
                    ),
                    DataCell(
                      Text(item.trackInventory ? l10n.menuYes : l10n.menuNo),
                    ),
                    DataCell(
                      Text(
                        item.active
                            ? l10n.menuIngredientActive
                            : l10n.menuIngredientInactive,
                      ),
                    ),
                    DataCell(_actions(item)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
