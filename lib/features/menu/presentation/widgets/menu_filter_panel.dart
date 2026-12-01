import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/anchored_overlay.dart';
import '../../domain/entities/ingredient_query.dart';
import '../../domain/entities/menu_item.dart';
import '../../domain/entities/menu_query.dart';
import '../controllers/menu_list_controller.dart';
import 'menu_dialogs.dart';
import 'menu_group_picker.dart';
import '../../../../core/ui/widgets/section_header.dart';

/// Filters set in the overlay; the search text stays on the screen.
int menuFilterCount(MenuQuery query, {required bool groups}) => [
  query.active,
  if (!groups) ...[query.groupId, query.availabilityStatus, query.sellable],
].where((value) => value != null).length;

int ingredientFilterCount(IngredientQuery query) =>
    [query.active, query.trackInventory].where((v) => v != null).length;

/// App bar action that opens the filters of the current menu tab.
class MenuFilterAction extends ConsumerWidget {
  const MenuFilterAction({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    final canMenuView = AccessPolicy.canMenu(session, 'MENU_VIEW');
    final canIngredientView = AccessPolicy.canIngredient(
      session,
      'INGREDIENT_VIEW',
    );
    if (!canMenuView && !canIngredientView) return const SizedBox.shrink();

    final tab = resolveMenuTab(
      ref.watch(menuWorkspaceTabProvider),
      canMenuView: canMenuView,
      canIngredientView: canIngredientView,
    );
    final count = switch (tab) {
      MenuWorkspaceTab.menuItems => ref.watch(
        menuItemControllerProvider.select(
          (c) => menuFilterCount(c.state.query, groups: false),
        ),
      ),
      MenuWorkspaceTab.menuGroups => ref.watch(
        menuGroupControllerProvider.select(
          (c) => menuFilterCount(c.state.query, groups: true),
        ),
      ),
      MenuWorkspaceTab.ingredients => ref.watch(
        ingredientControllerProvider.select(
          (c) => ingredientFilterCount(c.state.query),
        ),
      ),
    };

    final l10n = context.l10n;
    return IconButton(
      tooltip: l10n.commonFilter,
      onPressed: () => showAnchoredPanel<void>(
        anchorContext: context,
        barrierLabel: l10n.commonCloseFilter,
        child: const MenuFilterPanel(),
      ),
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: const Icon(Icons.filter_alt_outlined),
      ),
    );
  }
}

/// Filter and sort controls of the current menu tab. Changes apply at once.
class MenuFilterPanel extends ConsumerWidget {
  const MenuFilterPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    final canMenuView = AccessPolicy.canMenu(session, 'MENU_VIEW');
    final canIngredientView = AccessPolicy.canIngredient(
      session,
      'INGREDIENT_VIEW',
    );
    if (!canMenuView && !canIngredientView) return const SizedBox.shrink();

    final tab = resolveMenuTab(
      ref.watch(menuWorkspaceTabProvider),
      canMenuView: canMenuView,
      canIngredientView: canIngredientView,
    );
    return switch (tab) {
      MenuWorkspaceTab.ingredients => _ingredientFilters(context, ref),
      MenuWorkspaceTab.menuGroups => _menuFilters(context, ref, groups: true),
      MenuWorkspaceTab.menuItems => _menuFilters(context, ref, groups: false),
    };
  }

  Widget _menuFilters(
    BuildContext context,
    WidgetRef ref, {
    required bool groups,
  }) {
    final l10n = context.l10n;
    final MenuListController controller = groups
        ? ref.watch(menuGroupControllerProvider)
        : ref.watch(menuItemControllerProvider);
    final query = controller.state.query;
    final count = menuFilterCount(query, groups: groups);

    return OverlayPanel(
      title: groups ? l10n.menuFilterGroupsTitle : l10n.menuFilterItemsTitle,
      onRefresh: controller.state.loading ? null : controller.load,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _select(
            l10n.menuStatusLabel,
            query.active?.toString() ?? 'all',
            {
              'all': l10n.menuFilterAllStatus,
              'true': l10n.menuGroupActive,
              'false': l10n.menuGroupInactive,
            },
            (v) => controller.setQuery(query.copyWith(active: () => _bool(v))),
          ),
          if (!groups) ...[
            const SizedBox(height: 12),
            MenuGroupPicker(
              value: query.groupId == null
                  ? null
                  : ref.watch(menuGroupFilterProvider),
              activeOnly: false,
              permission: 'MENU_VIEW',
              onChanged: (value) {
                ref.read(menuGroupFilterProvider.notifier).state = value;
                controller.setQuery(query.copyWith(groupId: () => value?.id));
              },
            ),
            const SizedBox(height: 12),
            _select(
              l10n.menuFilterAvailability,
              query.availabilityStatus?.code ?? 'all',
              {
                'all': l10n.menuFilterAllAvailability,
                'AVAILABLE': l10n.menuAvailabilityAvailable,
                'OUT_OF_STOCK': l10n.menuAvailabilityOutOfStock,
              },
              (v) => controller.setQuery(
                query.copyWith(
                  availabilityStatus: () =>
                      v == 'all' ? null : AvailabilityStatus.parse(v),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _select(
              l10n.menuFilterSellable,
              query.sellable?.toString() ?? 'all',
              {
                'all': l10n.commonAll,
                'true': l10n.menuSellableYes,
                'false': l10n.menuSellableNo,
              },
              (v) =>
                  controller.setQuery(query.copyWith(sellable: () => _bool(v))),
            ),
          ],
          const SizedBox(height: 20),
          _SectionLabel(l10n.menuSortSection),
          const SizedBox(height: 8),
          _select(
            l10n.commonSortBy,
            query.sortBy,
            {
              'createdAt': l10n.menuSortCreatedAt,
              'updatedAt': l10n.menuSortUpdatedAt,
              'name': l10n.menuSortName,
              if (groups)
                'displayOrder': l10n.menuDisplayOrder
              else
                'salePrice': l10n.menuSalePriceLabel,
            },
            (v) => controller.setQuery(query.copyWith(sortBy: v)),
          ),
          const SizedBox(height: 12),
          _select(
            l10n.menuSortDirection,
            query.direction,
            {'asc': l10n.commonAscending, 'desc': l10n.commonDescending},
            (v) => controller.setQuery(query.copyWith(direction: v)),
          ),
          const SizedBox(height: 24),
          _footer(
            context,
            onClear: count == 0
                ? null
                : () {
                    ref.read(menuGroupFilterProvider.notifier).state = null;
                    controller.setQuery(
                      MenuQuery(
                        q: query.q,
                        size: query.size,
                        sortBy: query.sortBy,
                        direction: query.direction,
                      ),
                    );
                  },
          ),
        ],
      ),
    );
  }

  Widget _ingredientFilters(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final controller = ref.watch(ingredientControllerProvider);
    final query = controller.state.query;

    return OverlayPanel(
      title: l10n.menuFilterIngredientsTitle,
      onRefresh: controller.state.loading ? null : controller.load,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _select(
            l10n.menuStatusLabel,
            query.active?.toString() ?? 'all',
            {
              'all': l10n.menuFilterAllStatus,
              'true': l10n.menuIngredientActive,
              'false': l10n.menuIngredientInactive,
            },
            (v) => controller.setActiveFilter(_bool(v)),
          ),
          const SizedBox(height: 12),
          _select(
            l10n.menuTrackInventory,
            query.trackInventory?.toString() ?? 'all',
            {
              'all': l10n.commonAll,
              'true': l10n.menuFilterTrackYes,
              'false': l10n.menuInventoryModeNone,
            },
            (v) => controller.setTrackInventoryFilter(_bool(v)),
          ),
          const SizedBox(height: 20),
          _SectionLabel(l10n.menuSortSection),
          const SizedBox(height: 8),
          _select(l10n.commonSortBy, query.sortBy, {
            'createdAt': l10n.menuSortCreatedAt,
            'updatedAt': l10n.menuSortUpdatedAt,
            'name': l10n.menuColIngredientName,
            'sku': l10n.menuSkuLabel,
            'costPrice': l10n.menuCostPriceLabel,
          }, controller.setSort),
          const SizedBox(height: 12),
          _select(
            l10n.menuSortDirection,
            query.direction,
            {'asc': l10n.commonAscending, 'desc': l10n.commonDescending},
            (v) => controller.setSort(query.sortBy, direction: v),
          ),
          const SizedBox(height: 24),
          _footer(
            context,
            onClear: ingredientFilterCount(query) == 0
                ? null
                : () => controller.setQuery(
                    IngredientQuery(
                      q: query.q,
                      size: query.size,
                      sortBy: query.sortBy,
                      direction: query.direction,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _footer(BuildContext context, {required VoidCallback? onClear}) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.filter_alt_off, size: 18),
            label: Text(l10n.commonClearFilter),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.menuFilterDone),
          ),
        ),
      ],
    );
  }

  bool? _bool(String value) => value == 'all' ? null : value == 'true';

  Widget _select(
    String label,
    String value,
    Map<String, String> choices,
    ValueChanged<String> changed,
  ) => DropdownButtonFormField<String>(
    key: ValueKey((label, value)),
    value: value,
    isExpanded: true,
    itemHeight: null,
    decoration: menuField(label),
    items: [
      for (final entry in choices.entries)
        DropdownMenuItem(
          value: entry.key,
          child: Text(entry.value, overflow: TextOverflow.ellipsis),
        ),
    ],
    onChanged: (value) {
      if (value != null) changed(value);
    },
  );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => SectionHeader(
    text,
    size: SectionHeaderSize.label,
    padding: EdgeInsets.zero,
  );
}
