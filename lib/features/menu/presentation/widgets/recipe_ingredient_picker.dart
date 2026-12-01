import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../domain/entities/ingredient.dart';
import '../providers/recipe_providers.dart';
import 'recipe_dialogs.dart';

class RecipeIngredientPicker extends ConsumerStatefulWidget {
  const RecipeIngredientPicker({
    super.key,
    required this.menuItemId,
    required this.selectedIds,
    required this.permission,
    this.maxSelection = 100,
  });
  final String menuItemId;
  final Set<String> selectedIds;
  final String permission;
  final int maxSelection;

  @override
  ConsumerState<RecipeIngredientPicker> createState() => _PickerState();
}

class _PickerState extends ConsumerState<RecipeIngredientPicker> {
  final _selected = <String, Ingredient>{};

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selector = ref.watch(
      recipeIngredientSelectorProvider(widget.menuItemId),
    );
    return ResponsiveDialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.recipePickerTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (!selector.canRead)
              RecipeNotice(message: l10n.recipePickerPermissionRequired)
            else ...[
              TextFormField(
                key: const ValueKey('recipe-picker-search'),
                initialValue: selector.query.q,
                decoration: InputDecoration(
                  labelText: l10n.recipePickerSearchHint,
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                ),
                onChanged: selector.search,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.recipePickerSelectedCount(
                  _selected.length,
                  widget.maxSelection,
                ),
              ),
              if (selector.loading) const LinearProgressIndicator(),
              if (selector.failure != null)
                RecipeNotice(
                  message: selector.failure!.message,
                  error: true,
                  action: TextButton(
                    onPressed: selector.load,
                    child: Text(l10n.commonRetry),
                  ),
                ),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      if (selector.rows.isEmpty &&
                          !selector.loading &&
                          selector.failure == null)
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(l10n.recipePickerEmpty),
                        ),
                      for (final item in selector.rows)
                        CheckboxListTile(
                          key: ValueKey('recipe-pick-${item.id}'),
                          contentPadding: EdgeInsets.zero,
                          title: Text(item.name),
                          subtitle: Text(
                            [
                              if (item.sku?.isNotEmpty == true)
                                l10n.menuSkuLine(item.sku!),
                              l10n.recipeUnitHelper(item.baseUnit),
                              if (widget.selectedIds.contains(item.id))
                                l10n.recipePickerAlreadyInRecipe,
                            ].join(' • '),
                          ),
                          value:
                              widget.selectedIds.contains(item.id) ||
                              _selected.containsKey(item.id),
                          onChanged:
                              widget.selectedIds.contains(item.id) ||
                                  !item.active ||
                                  (!_selected.containsKey(item.id) &&
                                      _selected.length >= widget.maxSelection)
                              ? null
                              : (value) => setState(() {
                                  if (value == true) {
                                    _selected[item.id] = item;
                                  } else {
                                    _selected.remove(item.id);
                                  }
                                }),
                        ),
                    ],
                  ),
                ),
              ),
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  IconButton(
                    tooltip: l10n.recipePickerPrevPage,
                    onPressed: selector.loading || selector.query.page == 0
                        ? null
                        : () => selector.setPage(selector.query.page - 1),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Text(
                    l10n.menuPageSummary(
                      selector.query.page + 1,
                      selector.totalPages < 1 ? 1 : selector.totalPages,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.recipePickerNextPage,
                    onPressed:
                        selector.loading ||
                            selector.query.page + 1 >= selector.totalPages
                        ? null
                        : () => selector.setPage(selector.query.page + 1),
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.commonCancelAlt),
                ),
                FilledButton(
                  onPressed: !selector.canRead || _selected.isEmpty
                      ? null
                      : () => Navigator.of(
                          context,
                        ).pop(_selected.values.toList()),
                  child: Text(l10n.recipePickerAddCount(_selected.length)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
