import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/responsive_sliver_columns.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../domain/entities/ingredient.dart';
import '../../domain/entities/menu_group.dart';
import '../../domain/entities/menu_item.dart';
import '../../domain/entities/menu_query.dart';
import '../controllers/menu_list_controller.dart';
import '../widgets/ingredient_details.dart';
import '../widgets/ingredient_dialogs.dart';
import '../widgets/ingredient_form.dart';
import '../widgets/ingredient_list.dart';
import '../widgets/menu_actions.dart';
import '../widgets/menu_create_fab.dart';
import '../widgets/menu_details.dart';
import '../widgets/menu_dialogs.dart';
import '../widgets/menu_group_form.dart';
import '../widgets/menu_item_card.dart';
import '../widgets/menu_item_form.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';

class MenuManagementScreen extends ConsumerStatefulWidget {
  const MenuManagementScreen({super.key});
  @override
  ConsumerState<MenuManagementScreen> createState() =>
      _MenuManagementScreenState();
}

class _MenuManagementScreenState extends ConsumerState<MenuManagementScreen> {
  // Resolved each build from [menuWorkspaceTabProvider].
  MenuWorkspaceTab _tab = MenuWorkspaceTab.menuItems;
  String? _routeTab;
  bool get _groups => _tab == MenuWorkspaceTab.menuGroups;
  MenuItemGroupSummary? get _filterGroup => ref.read(menuGroupFilterProvider);
  set _filterGroup(MenuItemGroupSummary? value) =>
      ref.read(menuGroupFilterProvider.notifier).state = value;
  final _opening = <String>{};

  Future<void> _itemAction(MenuItem row, String action) async {
    if (action == 'recipe') {
      final session = ref.read(authControllerProvider).state.session;
      if (!AccessPolicy.canRecipe(session, 'RECIPE_VIEW')) return;
      await context.push(AppRoutes.recipeFor(row.id));
      return;
    }
    final controller = ref.read(menuItemControllerProvider);
    final permission = action == 'view'
        ? 'MENU_VIEW'
        : action == 'delete'
        ? 'MENU_DELETE'
        : action == 'availability'
        ? (controller.can('MENU_AVAILABILITY_UPDATE')
              ? 'MENU_AVAILABILITY_UPDATE'
              : 'MENU_UPDATE')
        : 'MENU_UPDATE';
    if (!controller.can(permission) ||
        controller.isPending(row.id) ||
        !_opening.add(row.id)) {
      return;
    }
    setState(() {});
    final result = await controller.detail(row.id);
    if (!mounted) return;
    setState(() => _opening.remove(row.id));
    if (!controller.can(permission)) return;
    if (result case Error(failure: final failure)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(failure.message)));
      return;
    }
    final item = (result as Success<MenuItem>).value;
    final targetActive = !item.active;
    final targetAvailability =
        item.availabilityStatus == AvailabilityStatus.available
        ? AvailabilityStatus.outOfStock
        : AvailabilityStatus.available;
    final l10n = context.l10n;
    final Widget dialog = switch (action) {
      'view' => MenuItemDetails(initial: item),
      'edit' => MenuItemForm(initial: item),
      'group' => MenuMoveDialog(initial: item),
      'delete' => MenuConfirmDialog<MenuItem>(
        initial: item,
        title: l10n.menuDeleteItemTitle,
        label: l10n.menuDeleteItemLabel,
        permission: permission,
        reload: () => controller.detail(item.id),
        describe: (value) => l10n.menuDeleteItemMessage(value.name),
        submit: (value) => menuDeleteResult(controller.delete(value)),
      ),
      'status' => MenuConfirmDialog<MenuItem>(
        initial: item,
        title: targetActive
            ? l10n.menuEnableItemTitle
            : l10n.menuDisableItemTitle,
        permission: permission,
        reload: () => controller.detail(item.id),
        describe: (value) => targetActive
            ? l10n.menuEnableItemMessage(value.name)
            : l10n.menuDisableItemMessage(value.name),
        submit: (value) => controller.setStatus(value, targetActive),
      ),
      _ => MenuConfirmDialog<MenuItem>(
        initial: item,
        title: l10n.menuChangeAvailabilityTitle,
        permission: permission,
        reload: () => controller.detail(item.id),
        describe: (value) => targetAvailability == AvailabilityStatus.available
            ? l10n.menuMarkAvailableMessage(value.name)
            : l10n.menuMarkOutOfStockMessage(value.name),
        submit: (value) =>
            controller.setAvailability(value, targetAvailability),
      ),
    };
    await showMenuDialog<void>(
      context,
      ref,
      permission: permission,
      child: dialog,
    );
  }

  Future<void> _groupAction(MenuGroup row, String action) async {
    final controller = ref.read(menuGroupControllerProvider);
    final permission = action == 'view'
        ? 'MENU_VIEW'
        : action == 'delete'
        ? 'MENU_DELETE'
        : action == 'availability'
        ? (controller.can('MENU_AVAILABILITY_UPDATE')
              ? 'MENU_AVAILABILITY_UPDATE'
              : 'MENU_UPDATE')
        : 'MENU_UPDATE';
    if (!controller.can(permission) ||
        controller.isPending(row.id) ||
        !_opening.add(row.id)) {
      return;
    }
    setState(() {});
    final result = await controller.detail(row.id);
    if (!mounted) return;
    setState(() => _opening.remove(row.id));
    if (!controller.can(permission)) return;
    if (result case Error(failure: final failure)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(failure.message)));
      return;
    }
    final group = (result as Success<MenuGroup>).value;
    final active = !group.active;
    final l10n = context.l10n;
    final Widget dialog = switch (action) {
      'view' => MenuGroupDetails(group: group),
      'edit' => MenuGroupForm(initial: group),
      'delete' => MenuConfirmDialog<MenuGroup>(
        initial: group,
        title: l10n.menuDeleteGroupTitle,
        label: l10n.menuDeleteGroupLabel,
        permission: permission,
        reload: () => controller.detail(group.id),
        describe: (value) => l10n.menuDeleteGroupMessage(value.name),
        submit: (value) => menuDeleteResult(controller.delete(value)),
      ),
      _ => MenuConfirmDialog<MenuGroup>(
        initial: group,
        title: active ? l10n.menuEnableGroupTitle : l10n.menuDisableGroupTitle,
        permission: permission,
        reload: () => controller.detail(group.id),
        describe: (value) => active
            ? l10n.menuEnableGroupMessage(value.name)
            : l10n.menuDisableGroupMessage(value.name),
        submit: (value) => controller.setStatus(value, active),
      ),
    };
    await showMenuDialog<void>(
      context,
      ref,
      permission: permission,
      child: dialog,
    );
  }

  Future<void> _ingredientAction(Ingredient row, String action) async {
    final controller = ref.read(ingredientControllerProvider);
    final permission = action == 'view'
        ? 'INGREDIENT_VIEW'
        : action == 'delete'
        ? 'INGREDIENT_DELETE'
        : 'INGREDIENT_UPDATE';
    if (!controller.can(permission) ||
        controller.isPending(row.id) ||
        !_opening.add(row.id)) {
      return;
    }
    setState(() {});
    final result = await controller.detail(row.id);
    if (!mounted) return;
    setState(() => _opening.remove(row.id));
    if (!controller.can(permission)) return;
    if (result case Error(failure: final failure)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(failure.message)));
      return;
    }
    final item = (result as Success<Ingredient>).value;
    final targetActive = !item.active;
    final l10n = context.l10n;
    final Widget dialog = switch (action) {
      'view' => IngredientDetailsDialog(initial: item),
      'edit' => IngredientForm(initial: item),
      'delete' => IngredientConfirmDialog(
        initial: item,
        title: l10n.menuDeleteIngredientTitle,
        label: l10n.menuDeleteIngredientLabel,
        permission: permission,
        reload: () => controller.detail(item.id),
        describe: (value) => l10n.menuDeleteIngredientMessage(value.name),
        submit: (value) => ingredientDeleteResult(controller.delete(value)),
      ),
      _ => IngredientConfirmDialog(
        initial: item,
        title: targetActive
            ? l10n.menuEnableIngredientTitle
            : l10n.menuDisableIngredientTitle,
        permission: permission,
        reload: () => controller.detail(item.id),
        describe: (value) => targetActive
            ? l10n.menuEnableIngredientMessage(value.name)
            : l10n.menuDisableIngredientMessage(value.name),
        submit: (value) => controller.setStatus(value, targetActive),
      ),
    };
    await showIngredientDialog<void>(
      context,
      ref,
      permission: permission,
      child: dialog,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    final canMenuView = AccessPolicy.canMenu(session, 'MENU_VIEW');
    final canIngredientView = AccessPolicy.canIngredient(
      session,
      'INGREDIENT_VIEW',
    );

    if (!canMenuView && !canIngredientView) {
      return Center(child: Text(l10n.menuNoAccessMessage));
    }

    var selectedTab = ref.watch(menuWorkspaceTabProvider);
    final routeTab = GoRouter.maybeOf(
      context,
    )?.routeInformationProvider.value.uri.queryParameters['tab'];
    if (routeTab != _routeTab) {
      _routeTab = routeTab;
      if (routeTab == 'ingredients') {
        selectedTab = MenuWorkspaceTab.ingredients;
        // Providers cannot change mid-build; sync the shared tab right after.
        Future.microtask(() {
          if (mounted) {
            ref.read(menuWorkspaceTabProvider.notifier).state =
                MenuWorkspaceTab.ingredients;
          }
        });
      }
    }
    _tab = resolveMenuTab(
      selectedTab,
      canMenuView: canMenuView,
      canIngredientView: canIngredientView,
    );

    final scope = ref.watch(menuScopeProvider);
    final ingredientScope = ref.watch(ingredientScopeProvider);
    ref.watch(menuGroupFilterProvider);

    final canMenuCreate = AccessPolicy.canMenu(session, 'MENU_CREATE');
    final canMenuUpdate = AccessPolicy.canMenu(session, 'MENU_UPDATE');
    final canMenuAvailability =
        AccessPolicy.canMenu(session, 'MENU_AVAILABILITY_UPDATE') ||
        canMenuUpdate;
    final canMenuDelete = AccessPolicy.canMenu(session, 'MENU_DELETE');

    final canIngredientCreate = AccessPolicy.canIngredient(
      session,
      'INGREDIENT_CREATE',
    );
    final canIngredientUpdate = AccessPolicy.canIngredient(
      session,
      'INGREDIENT_UPDATE',
    );
    final canIngredientDelete = AccessPolicy.canIngredient(
      session,
      'INGREDIENT_DELETE',
    );

    final itemController = canMenuView && _tab == MenuWorkspaceTab.menuItems
        ? ref.watch(menuItemControllerProvider)
        : null;
    final groupController = canMenuView && _groups
        ? ref.watch(menuGroupControllerProvider)
        : null;
    final ingredientController =
        canIngredientView && _tab == MenuWorkspaceTab.ingredients
        ? ref.watch(ingredientControllerProvider)
        : null;

    final isIngredientTab = _tab == MenuWorkspaceTab.ingredients;
    final MenuListController? menuController = isIngredientTab
        ? null
        : (_groups ? groupController : itemController);
    final menuState = menuController?.state;
    final menuQuery = menuState?.query;

    ref.listen(menuScopeProvider, (previous, next) {
      if (previous != next) {
        setState(() {
          _opening.clear();
        });
      }
    });

    ref.listen(ingredientScopeProvider, (previous, next) {
      if (previous != next) {
        setState(() {
          _opening.clear();
        });
      }
    });

    if (canMenuView && !isIngredientTab) {
      ref.listen(
        menuCatalogEventsProvider.select((events) => events.groupRevision),
        (_, next) async {
          final selected = _filterGroup;
          if (selected == null) return;
          final groupController = ref.read(menuGroupControllerProvider);
          final result = await groupController.detail(selected.id);
          if (!mounted ||
              !groupController.isCurrent ||
              _filterGroup?.id != selected.id) {
            return;
          }
          setState(() {
            if (result case Success(value: final group)) {
              _filterGroup = MenuItemGroupSummary(
                id: group.id,
                name: group.name,
                active: group.active,
              );
            } else if (itemController?.state.query.groupId == null) {
              _filterGroup = null;
            }
          });
        },
      );
    }

    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      floatingActionButton: canCreateInMenuWorkspace(ref)
          ? const MenuCreateFab()
          : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 600;
          final horizontalPadding = isCompact ? 12.0 : 20.0;

          final availableTabs = [
            if (canMenuView) ...[
              ButtonSegment(
                value: MenuWorkspaceTab.menuItems,
                label: Text(l10n.menuTabItems),
                icon: const Icon(Icons.restaurant_outlined),
              ),
              ButtonSegment(
                value: MenuWorkspaceTab.menuGroups,
                label: Text(l10n.menuTabGroups),
                icon: const Icon(Icons.folder_outlined),
              ),
            ],
            if (canIngredientView)
              ButtonSegment(
                value: MenuWorkspaceTab.ingredients,
                label: Text(l10n.menuTabIngredients),
                icon: const Icon(Icons.kitchen_outlined),
              ),
          ];

          // ── Pinned header: tabs + search (filters live in the app bar) ──
          final header = Material(
            color: theme.scaffoldBackgroundColor,
            child: Container(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                12,
                horizontalPadding,
                12,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: colors.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (availableTabs.length > 1) ...[
                    _WorkspaceTabs(
                      tabs: availableTabs,
                      selected: _tab,
                      onSelected: (value) =>
                          ref.read(menuWorkspaceTabProvider.notifier).state =
                              value,
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (isIngredientTab)
                    _searchField(
                      key: ValueKey((
                        'ingredient-search',
                        ingredientController,
                      )),
                      hint: l10n.menuSearchIngredientHint,
                      initialValue: ingredientController!.state.query.q,
                      onChanged: ingredientController.search,
                      colors: colors,
                    )
                  else
                    _searchField(
                      key: ValueKey(('menu-search', menuController)),
                      hint: _groups
                          ? l10n.menuSearchGroupHint
                          : l10n.menuSearchItemHint,
                      initialValue: menuQuery!.q,
                      onChanged: menuController!.search,
                      colors: colors,
                    ),
                ],
              ),
            ),
          );

          return RefreshIndicator(
            onRefresh: isIngredientTab
                ? ingredientController!.load
                : menuController!.load,
            child: CustomScrollView(
              key: ValueKey(('menu', scope, ingredientScope, _tab)),
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverFloatingHeader(child: header),
                // Separate slivers, not a group: the viewport then shares its
                // cache between them, so the grid builds row by row and the
                // footer (with its spinner) only once the end is near.
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPadding,
                    16,
                    horizontalPadding,
                    0,
                  ),
                  sliver: SliverList.list(
                    children: [
                      if (isIngredientTab) ...[
                        IngredientList(
                          controller: ingredientController!,
                          canUpdate: canIngredientUpdate,
                          canDelete: canIngredientDelete,
                          canCreate: canIngredientCreate,
                          opening: _opening,
                          onAction: _ingredientAction,
                        ),
                        if (ingredientController.state.rows.isNotEmpty)
                          EndlessListFooter(
                            hasMore: ingredientController.state.hasMore,
                            failureMessage:
                                ingredientController.endless.failure?.message,
                            endLabel: l10n.menuAllIngredientsShown(
                              ingredientController.state.totalElements,
                            ),
                            onLoadMore: ingredientController.loadMore,
                          ),
                      ] else ...[
                        // ── Loading indicator ──
                        LoadingStrip(loading: menuState!.loading),

                        if (menuState.loading && !menuState.hasLoaded)
                          const ListSkeleton(
                            minColumnWidth: 140,
                            maxColumns: 6,
                            height: 200,
                          ),

                        // ── Error panel ──
                        MenuFailurePanel(
                          failure: menuState.failure,
                          onReload: menuController!.load,
                          reloadLabel: l10n.commonRetry,
                        ),

                        // ── Empty state ──
                        if (menuState.hasLoaded &&
                            menuState.rows.isEmpty &&
                            menuState.failure == null &&
                            !menuState.loading)
                          _buildEmptyState(
                            theme,
                            colors,
                            menuQuery!,
                            canMenuCreate,
                          ),

                        // ── Content Grid ──
                        // Groups read as one list: a glance covers them all.
                        if (_groups && groupController!.state.rows.isNotEmpty)
                          Card(
                            margin: EdgeInsets.zero,
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                for (final (i, group)
                                    in groupController.state.rows.indexed) ...[
                                  if (i > 0) const Divider(height: 1),
                                  _groupCard(
                                    group,
                                    canMenuUpdate,
                                    canMenuDelete,
                                    groupController.isPending(group.id) ||
                                        _opening.contains(group.id),
                                  ),
                                ],
                              ],
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
                // Item cards build as their rows scroll into view.
                if (!isIngredientTab && !_groups)
                  SliverPadding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    sliver: _buildItemGrid(
                      itemController!,
                      canMenuUpdate,
                      canMenuAvailability,
                      canMenuDelete,
                    ),
                  ),
                // ── End of list ──
                if (!isIngredientTab && menuState!.rows.isNotEmpty)
                  SliverPadding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    sliver: SliverList.list(
                      children: [
                        EndlessListFooter(
                          hasMore: menuState.hasMore,
                          failureMessage:
                              menuController!.endless.failure?.message,
                          endLabel: _groups
                              ? l10n.menuAllGroupsShown(menuState.totalElements)
                              : l10n.menuAllItemsShown(menuState.totalElements),
                          onLoadMore: menuController.loadMore,
                        ),
                      ],
                    ),
                  ),
                // Bottom room so the floating add button never hides the end.
                const SliverToBoxAdapter(child: SizedBox(height: 88)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _searchField({
    required Key key,
    required String hint,
    required String initialValue,
    required ValueChanged<String> onChanged,
    required ColorScheme colors,
  }) {
    return TextFormField(
      key: key,
      initialValue: initialValue,
      maxLength: 100,
      decoration: menuField(hint).copyWith(
        prefixIcon: const Icon(Icons.search),
        counterText: '',
        filled: true,
        fillColor: colors.surfaceContainerHighest.withValues(alpha: 0.3),
        border: const OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(
            color: colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
      ),
      onChanged: onChanged,
    );
  }

  // ── Empty State ──
  Widget _buildEmptyState(
    ThemeData theme,
    ColorScheme colors,
    MenuQuery query,
    bool canCreate,
  ) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(
              _groups ? Icons.folder_open : Icons.restaurant_menu,
              size: 48,
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            query.hasFilters
                ? l10n.menuNoFilterResults
                : _groups
                ? l10n.menuNoGroups
                : l10n.menuNoItems,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (canCreate && !query.hasFilters) ...[
            const SizedBox(height: 4),
            Text(
              l10n.menuAddFabHint,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.outline,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ── Item Grid (responsive card grid) ──
  Widget _buildItemGrid(
    dynamic itemController,
    bool canUpdate,
    bool canAvailability,
    bool canDelete,
  ) {
    final List<MenuItem> rows = itemController.state.rows;
    return ResponsiveSliverColumns(
      // Two columns even on small phones; roomier tiles from tablets up.
      minColumnWidth: MediaQuery.sizeOf(context).width < 600 ? 140 : 190,
      maxColumns: 6,
      spacing: 12,
      itemCount: rows.length,
      itemBuilder: (context, i) => _itemCard(
        rows[i],
        canUpdate,
        canAvailability,
        canDelete,
        itemController.isPending(rows[i].id) || _opening.contains(rows[i].id),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════
  // ── Redesigned Menu Item Card ──
  // ══════════════════════════════════════════════════════════════════
  Widget _itemCard(
    MenuItem item,
    bool update,
    bool availability,
    bool delete,
    bool busy,
  ) {
    final l10n = context.l10n;
    return MenuItemCard(
      item: item,
      busy: busy,
      onTap: () => _itemAction(item, 'view'),
      onAction: (action) => _itemAction(item, action),
      actions: [
        if (AccessPolicy.canRecipe(
          ref.read(authControllerProvider).state.session,
          'RECIPE_VIEW',
        ))
          PopupMenuItem(value: 'recipe', child: Text(l10n.menuActionRecipe)),
        if (update) ...[
          PopupMenuItem(value: 'edit', child: Text(l10n.menuActionEditInfo)),
          PopupMenuItem(
            value: 'status',
            child: Text(
              item.active ? l10n.menuStatusInactive : l10n.menuActionEnableItem,
            ),
          ),
        ],
        if (availability)
          PopupMenuItem(
            value: 'availability',
            enabled: item.active,
            child: Text(
              !item.active
                  ? l10n.menuEnableToChangeAvailability
                  : item.availabilityStatus == AvailabilityStatus.available
                  ? l10n.menuActionMarkOutOfStock
                  : l10n.menuActionMarkAvailable,
            ),
          ),
        if (update)
          PopupMenuItem(value: 'group', child: Text(l10n.menuActionMoveGroup)),
        // Kept apart and in red so it is never tapped instead of a neighbour.
        if (delete) ...[
          const PopupMenuDivider(),
          PopupMenuItem(
            value: 'delete',
            child: _dangerText(l10n.menuDeleteItemLabel),
          ),
        ],
      ],
    );
  }

  // ══════════════════════════════════════════════════════════════════
  // ── Redesigned Group Card ──
  // ══════════════════════════════════════════════════════════════════
  /// One row of the group list: name, display order and state open the
  /// group; the ⋯ actions sit apart on the right.
  Widget _groupCard(MenuGroup group, bool update, bool delete, bool busy) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return InkWell(
      onTap: busy ? null : () => _groupAction(group, 'view'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.xs,
          AppSpacing.md,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: context.tone(AppTone.primary).background,
              child: Icon(Icons.folder_outlined, color: colors.primary),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    group.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.menuDisplayOrderLabel(group.displayOrder),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  MenuBadge(
                    label: group.active
                        ? l10n.menuGroupActive
                        : l10n.menuGroupInactive,
                    positive: group.active,
                    icon: group.active
                        ? Icons.check_circle_outline
                        : Icons.pause_circle_outline,
                  ),
                ],
              ),
            ),
            _actions(busy, (action) => _groupAction(group, action), [
              if (update) ...[
                PopupMenuItem(
                  value: 'edit',
                  child: Text(l10n.menuActionEditInfo),
                ),
                PopupMenuItem(
                  value: 'status',
                  child: Text(
                    group.active
                        ? l10n.menuGroupInactive
                        : l10n.menuActionEnableGroup,
                  ),
                ),
              ],
              if (delete) ...[
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'delete',
                  child: _dangerText(l10n.menuDeleteGroupLabel),
                ),
              ],
            ]),
          ],
        ),
      ),
    );
  }

  Widget _dangerText(String label) =>
      Text(label, style: TextStyle(color: Theme.of(context).colorScheme.error));

  Widget _actions(
    bool busy,
    ValueChanged<String> selected,
    List<PopupMenuEntry<String>> entries,
  ) => busy
      ? const Padding(
          padding: EdgeInsets.all(12),
          child: SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        )
      : entries.isEmpty
      ? const SizedBox.shrink()
      : PopupMenuButton<String>(
          tooltip: context.l10n.menuActionTooltip,
          onSelected: selected,
          itemBuilder: (_) => entries,
        );
}

/// Món bán / Nhóm món / Nguyên liệu as fixed, equal tabs: every label shows
/// on one row instead of wrapping like filter chips. Only the tabs the user
/// may open are passed in.
class _WorkspaceTabs extends StatelessWidget {
  const _WorkspaceTabs({
    required this.tabs,
    required this.selected,
    required this.onSelected,
  });

  final List<ButtonSegment<MenuWorkspaceTab>> tabs;
  final MenuWorkspaceTab selected;
  final ValueChanged<MenuWorkspaceTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.outlineVariant)),
      ),
      // Equal heights even when one label wraps.
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final tab in tabs)
              Expanded(
                child: Semantics(
                  selected: tab.value == selected,
                  button: true,
                  child: InkWell(
                    key: ValueKey('menu-tab-${tab.value.name}'),
                    onTap: () => onSelected(tab.value),
                    child: _TabLabel(tab: tab, on: tab.value == selected),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({required this.tab, required this.on});
  final ButtonSegment<MenuWorkspaceTab> tab;
  final bool on;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final color = on ? colors.primary : colors.onSurfaceVariant;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xs,
              AppSpacing.sm,
              AppSpacing.xs,
              AppSpacing.md,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconTheme.merge(
                  data: IconThemeData(color: color, size: 22),
                  child: tab.icon!,
                ),
                const SizedBox(height: 2),
                DefaultTextStyle.merge(
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: color,
                    fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                  ),
                  child: tab.label!,
                ),
              ],
            ),
          ),
          if (on)
            Positioned(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              bottom: 0,
              height: 3,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppRadius.xs),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
