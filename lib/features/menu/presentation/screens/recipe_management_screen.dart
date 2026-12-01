import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../domain/entities/menu_item.dart';
import '../../domain/entities/recipe.dart';
import '../controllers/recipe_controller.dart';
import '../providers/recipe_providers.dart';
import '../widgets/recipe_details.dart';
import '../widgets/recipe_dialogs.dart';
import '../widgets/recipe_form.dart';
import '../widgets/recipe_application_control.dart';
import '../../../../app/theme/app_tokens.dart';

class RecipeManagementScreen extends ConsumerWidget {
  const RecipeManagementScreen({
    super.key,
    required this.menuItemId,
    this.initialMenuItem,
    this.startSetup = false,
  });
  final String menuItemId;
  final MenuItem? initialMenuItem;

  /// Arriving straight from creating the item: open the form at once.
  final bool startSetup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canRecipe(session, 'RECIPE_VIEW')) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(context.l10n.recipeNoAccessMessage),
        ),
      );
    }
    final scope = AccessPolicy.recipeScope(session);
    return _RecipeWorkspace(
      key: ValueKey((scope, menuItemId)),
      menuItemId: menuItemId,
      startSetup: startSetup,
      initialMenuItem:
          AccessPolicy.canMenu(session, 'MENU_VIEW') &&
              initialMenuItem?.id == menuItemId
          ? initialMenuItem
          : null,
    );
  }
}

class _RecipeWorkspace extends ConsumerStatefulWidget {
  const _RecipeWorkspace({
    super.key,
    required this.menuItemId,
    this.initialMenuItem,
    this.startSetup = false,
  });
  final String menuItemId;
  final MenuItem? initialMenuItem;
  final bool startSetup;
  @override
  ConsumerState<_RecipeWorkspace> createState() => _RecipeWorkspaceState();
}

class _RecipeWorkspaceState extends ConsumerState<_RecipeWorkspace> {
  bool _history = false;
  bool _opening = false;
  late bool _setupPending = widget.startSetup;
  MenuItem? get _menu =>
      ref.read(recipeMenuPriceProvider(widget.menuItemId)).menu;
  Failure? get _menuFailure =>
      ref.read(recipeMenuPriceProvider(widget.menuItemId)).failure;
  late final Object? _scope;
  RecipeController get _controller =>
      ref.read(recipeControllerProvider(widget.menuItemId));

  @override
  void initState() {
    super.initState();
    _scope = AccessPolicy.recipeScope(
      ref.read(authControllerProvider).state.session,
    );
  }

  bool get _current =>
      mounted &&
      _scope ==
          AccessPolicy.recipeScope(
            ref.read(authControllerProvider).state.session,
          );

  Future<void> _loadMenu() async {
    await ref.read(recipeMenuPriceProvider(widget.menuItemId)).load();
  }

  void _message(String text) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
    }
  }

  Future<void> _form({Recipe? source}) async {
    if (_opening || _controller.busy) return;
    setState(() => _opening = true);
    final controller = _controller;
    // Reusing history must always read the current baseline, independently of its content.
    if (source != null) await controller.loadActive();
    if (!mounted || !_current) return;
    if (controller.activeFailure != null || !controller.activeLoaded) {
      _message(
        controller.activeFailure?.message ?? context.l10n.recipeLoadActiveFailed,
      );
      setState(() => _opening = false);
      return;
    }
    final baseline = controller.active;
    final permission = baseline == null ? 'RECIPE_CREATE' : 'RECIPE_UPDATE';
    if (!controller.can(permission)) {
      setState(() => _opening = false);
      _message(
        baseline == null
            ? context.l10n.recipeNoCreatePermission
            : context.l10n.recipeNoUpdatePermission,
      );
      return;
    }
    if (baseline == null) {
      // An inactive history does not protect the current menu unit from edits.
      await _loadMenu();
      if (!mounted || !_current) return;
      // Without the item the form cannot set its unit; a failed read is not
      // a missing permission.
      if (_menu == null && _menuFailure != null) {
        setState(() => _opening = false);
        _message(_menuFailure!.message);
        return;
      }
    }
    setState(() => _opening = false);
    await showRecipeDialog<bool>(
      context,
      ref,
      permission: permission,
      child: RecipeForm(
        menuItemId: widget.menuItemId,
        baseline: baseline,
        source: source,
        yieldUnit: _menu?.baseUnit,
        reconcileHistory: source != null,
      ),
    );
  }

  /// Runs once the first read shows there is no recipe to protect.
  void _resumeSetup(RecipeController controller) {
    if (!_setupPending ||
        !controller.activeLoaded ||
        controller.activeLoading) {
      return;
    }
    _setupPending = false;
    if (controller.active != null || controller.activeFailure != null) return;
    if (!controller.can('RECIPE_CREATE')) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_current) unawaited(_form());
    });
  }

  Future<void> _deactivate(Recipe recipe) async {
    if (_opening || _controller.busy || !_controller.can('RECIPE_DELETE')) {
      return;
    }
    final application = ref.read(recipeApplicationProvider(widget.menuItemId));
    // Reconcile the recipe identity independently from the menu lock version.
    await _controller.loadActive();
    if (!mounted || !_current) return;
    final l10n = context.l10n;
    if (_controller.active?.id != recipe.id ||
        _controller.active?.version != recipe.version) {
      _message(l10n.recipeActiveChangedBeforeArchive);
      return;
    }
    if (application.canRead) {
      await application.load();
      if (!mounted || !_current) return;
      if (application.failure != null || application.item == null) {
        _message(
          application.failure?.message ?? l10n.recipeMenuConfigUnverified,
        );
        return;
      }
      if (application.item!.recipeEnabled && !application.canSet(false)) {
        _message(l10n.recipeNeedDisableBeforeArchive);
        return;
      }
    }
    final disabling = application.item?.recipeEnabled == true;
    if (!mounted || !_current) return;
    if (!await confirmRecipeChange(
          context,
          ref,
          permission: 'RECIPE_DELETE',
          title: disabling
              ? l10n.recipeDisableAndArchiveTitle
              : l10n.recipeArchiveTitle,
          message: disabling
              ? l10n.recipeDisableAndArchiveMessage(recipe.recipeVersion)
              : l10n.recipeArchiveMessage(recipe.recipeVersion),
          confirmLabel: disabling
              ? l10n.recipeDisableAndArchiveConfirm
              : l10n.recipeArchiveConfirm,
          cancelLabel: l10n.commonCancelAlt,
        ) ||
        !_current) {
      return;
    }
    setState(() => _opening = true);
    final result = await application.disableAndArchive(
      recipe,
      () => _controller.deactivate(recipe),
    );
    if (!mounted || !_current) return;
    setState(() => _opening = false);
    switch (result) {
      case Success():
        _message(
          _controller.activeFailure == null
              ? l10n.recipeArchivedSuccess(recipe.recipeVersion)
              : l10n.recipeArchivedVerifyFailed(
                  recipe.recipeVersion,
                  _controller.activeFailure!.message,
                ),
        );
      case Error(failure: final failure):
        _message(failure.message);
    }
  }

  Future<void> _detail(RecipeSummary summary) async {
    final result = await showRecipeDialog<Recipe>(
      context,
      ref,
      permission: 'RECIPE_VIEW',
      child: _HistoryDetail(
        menuItemId: widget.menuItemId,
        recipeId: summary.id,
      ),
    );
    if (_current && result != null) await _form(source: result);
  }

  Widget _active(RecipeController controller) {
    final l10n = context.l10n;
    if (controller.activeLoading && !controller.activeLoaded) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (controller.activeFailure != null) {
      return RecipeNotice(
        message: controller.activeFailure!.message,
        error: true,
        action: TextButton(
          onPressed: controller.loadActive,
          child: Text(l10n.commonRetry),
        ),
      );
    }
    final recipe = controller.active;
    if (recipe == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.startSetup)
              RecipeNotice(message: l10n.recipeSavedNoRecipeNotice),
            const Icon(Icons.menu_book_outlined, size: 40),
            const SizedBox(height: 12),
            Text(
              l10n.recipeNoActiveTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(l10n.recipeNoActiveSubtitle),
            if (controller.can('RECIPE_CREATE')) ...[
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed:
                    _opening || controller.busy || !controller.activeLoaded
                    ? null
                    : _form,
                icon: const Icon(Icons.add),
                label: Text(l10n.recipeSetupAction),
              ),
            ],
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.end,
          children: [
            if (controller.can('RECIPE_UPDATE'))
              FilledButton.icon(
                onPressed: _opening || controller.busy ? null : _form,
                icon: const Icon(Icons.edit_note),
                label: Text(l10n.recipeCreateVersionAction),
              ),
            if (controller.can('RECIPE_DELETE'))
              PopupMenuButton<String>(
                tooltip: l10n.recipeActionsTooltip,
                enabled: !controller.busy && !_opening,
                onSelected: (_) => _deactivate(recipe),
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'deactivate',
                    child: Text(l10n.recipeArchiveAction),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: 16),
        RecipeDetails(recipe: recipe),
      ],
    );
  }

  Widget _historyList(RecipeController controller) {
    final l10n = context.l10n;
    final history = controller.history;
    final query = controller.query;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(
              width: 260,
              child: DropdownButtonFormField<String>(
                value: query.sortBy,
                itemHeight: null,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.commonSortBy,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(
                    value: 'recipeVersion',
                    child: Text(l10n.recipeSortVersion),
                  ),
                  DropdownMenuItem(
                    value: 'createdAt',
                    child: Text(l10n.menuSortCreatedAt),
                  ),
                  DropdownMenuItem(
                    value: 'updatedAt',
                    child: Text(l10n.menuSortUpdatedAt),
                  ),
                ],
                onChanged: controller.historyLoading
                    ? null
                    : (value) {
                        if (value != null) {
                          controller.setHistoryQuery(
                            query.copyWith(page: 0, sortBy: value),
                          );
                        }
                      },
              ),
            ),
            SizedBox(
              width: 260,
              child: DropdownButtonFormField<String>(
                value: query.direction,
                itemHeight: null,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: l10n.commonOrder,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(
                    value: 'desc',
                    child: Text(l10n.commonDescending),
                  ),
                  DropdownMenuItem(
                    value: 'asc',
                    child: Text(l10n.commonAscending),
                  ),
                ],
                onChanged: controller.historyLoading
                    ? null
                    : (value) {
                        if (value != null) {
                          controller.setHistoryQuery(
                            query.copyWith(page: 0, direction: value),
                          );
                        }
                      },
              ),
            ),
          ],
        ),
        if (controller.historyLoading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: LinearProgressIndicator(),
          ),
        if (controller.historyFailure != null)
          RecipeNotice(
            message: controller.historyFailure!.message,
            error: true,
            action: TextButton(
              onPressed: controller.loadHistory,
              child: Text(l10n.commonRetry),
            ),
          ),
        if (history != null &&
            history.content.isEmpty &&
            !controller.historyLoading)
          EmptyState(
            icon: Icons.menu_book_outlined,
            message: l10n.recipeNoHistory,
          ),
        const SizedBox(height: 12),
        if (history != null)
          for (final row in history.content)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                key: ValueKey('recipe-history-${row.id}'),
                borderRadius: AppRadius.mdAll,
                onTap: () => _detail(row),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.recipeVersionLabel(row.recipeVersion),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        row.active
                            ? l10n.recipeActiveStatus
                            : l10n.recipeArchivedStatus,
                      ),
                      Text(
                        l10n.recipeYieldLine(
                          '${row.yieldQuantity}',
                          row.yieldUnit,
                        ),
                      ),
                      Text(l10n.recipeIngredientCount(row.ingredientCount)),
                      Text(l10n.recipeUpdatedLine(formatLocalDate(row.updatedAt))),
                      const SizedBox(height: 8),
                      Text(
                        l10n.recipeViewDetails,
                        style: const TextStyle(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        if (history != null)
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              IconButton(
                tooltip: l10n.recipeHistoryPrevPage,
                onPressed: query.page == 0 || controller.historyLoading
                    ? null
                    : () => controller.setHistoryQuery(
                        query.copyWith(page: query.page - 1),
                      ),
                icon: const Icon(Icons.chevron_left),
              ),
              Text(
                l10n.recipeHistoryPageSummary(
                  query.page + 1,
                  history.totalPages < 1 ? 1 : history.totalPages,
                  history.totalElements,
                ),
              ),
              IconButton(
                tooltip: l10n.recipeHistoryNextPage,
                onPressed:
                    query.page + 1 >= history.totalPages ||
                        controller.historyLoading
                    ? null
                    : () => controller.setHistoryQuery(
                        query.copyWith(page: query.page + 1),
                      ),
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = ref.watch(recipeControllerProvider(widget.menuItemId));
    _resumeSetup(controller);
    ref.watch(recipeMenuPriceProvider(widget.menuItemId));
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                IconButton(
                  tooltip: l10n.recipeRefreshTooltip,
                  onPressed: controller.busy ? null : controller.refresh,
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ),
          ),
          if (controller.activeLoading && controller.activeLoaded)
            const LinearProgressIndicator(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: double.infinity),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (_menu != null) ...[
                        Text(
                          _menu!.name,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        if (_menu!.sku?.isNotEmpty == true)
                          Text(l10n.menuSkuLine(_menu!.sku!)),
                        Text(l10n.recipeMenuItemUnitLine(_menu!.baseUnit)),
                      ],
                      if (_menuFailure != null)
                        RecipeNotice(
                          message: l10n.recipeMenuLoadFailed(
                            _menuFailure!.message,
                          ),
                        ),
                      const SizedBox(height: 16),
                      if (_menu != null)
                        RecipeApplicationControl(
                          menuItemId: widget.menuItemId,
                          initialMenuItem: _menu,
                        ),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: Text(l10n.recipeActiveStatus),
                            selected: !_history,
                            onSelected: (_) => setState(() => _history = false),
                          ),
                          ChoiceChip(
                            label: Text(l10n.recipeHistoryTab),
                            selected: _history,
                            onSelected: (_) {
                              setState(() => _history = true);
                              if (controller.history == null &&
                                  !controller.historyLoading) {
                                unawaited(controller.loadHistory());
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _history ? _historyList(controller) : _active(controller),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryDetail extends ConsumerStatefulWidget {
  const _HistoryDetail({required this.menuItemId, required this.recipeId});
  final String menuItemId;
  final String recipeId;
  @override
  ConsumerState<_HistoryDetail> createState() => _HistoryDetailState();
}

class _HistoryDetailState extends ConsumerState<_HistoryDetail> {
  Recipe? _recipe;
  Failure? _failure;
  bool _loading = true;
  @override
  void initState() {
    super.initState();
    Future.microtask(_load);
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failure = null;
    });
    final controller = ref.read(recipeControllerProvider(widget.menuItemId));
    final result = await controller.detail(widget.recipeId);
    if (!mounted || !controller.isCurrent) return;
    setState(() {
      _loading = false;
      switch (result) {
        case Success(value: final recipe):
          _recipe = recipe;
        case Error(failure: final failure):
          _failure = failure;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = ref.watch(recipeControllerProvider(widget.menuItemId));
    return ResponsiveDialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.recipeDetailTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          if (_loading) const LinearProgressIndicator(),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_failure != null)
                    RecipeNotice(
                      message: _failure!.message,
                      error: true,
                      action: TextButton(
                        onPressed: _load,
                        child: Text(l10n.commonRetry),
                      ),
                    ),
                  if (_recipe != null) RecipeDetails(recipe: _recipe!),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.commonClose),
              ),
              if (_recipe != null &&
                  controller.can(
                    controller.active == null
                        ? 'RECIPE_CREATE'
                        : 'RECIPE_UPDATE',
                  ))
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(_recipe),
                  child: Text(l10n.recipeReuseForNewVersion),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
