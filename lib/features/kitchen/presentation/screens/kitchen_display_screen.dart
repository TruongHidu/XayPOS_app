import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../order/domain/entities/order_entities.dart';
import '../../domain/entities/kitchen_queue.dart';
import '../controllers/kitchen_display_controller.dart';
import '../providers/kitchen_providers.dart';
import '../widgets/kitchen_cards.dart';
import '../widgets/kitchen_action_confirmation_dialog.dart';
import '../widgets/kitchen_reject_item_dialog.dart';
import '../../../../app/theme/app_tokens.dart';

class KitchenDisplayScreen extends ConsumerStatefulWidget {
  const KitchenDisplayScreen({super.key});
  @override
  ConsumerState<KitchenDisplayScreen> createState() =>
      _KitchenDisplayScreenState();
}

class _KitchenDisplayScreenState extends ConsumerState<KitchenDisplayScreen>
    with WidgetsBindingObserver, RouteAware {
  final _search = TextEditingController();
  KitchenDisplayController? _display;
  PageRoute<void>? _route;
  RouteObserver<PageRoute<void>>? _observer;
  bool _servingExpanded = true;

  /// Phones keep search behind an icon until it is needed.
  bool _searchOpen = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final modalRoute = ModalRoute.of<void>(context);
    final route = modalRoute is PageRoute<void> ? modalRoute : null;
    if (_route == route) return;
    _observer?.unsubscribe(this);
    _route = route;
    _observer = ref.read(kitchenRouteObserverProvider);
    if (route != null) _observer!.subscribe(this, route);
  }

  @override
  void didPushNext() => _display?.setVisible(false);
  @override
  void didPopNext() => _display?.setVisible(true);
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) =>
      _display?.setForeground(state == AppLifecycleState.resumed);
  @override
  void dispose() {
    _search.dispose();
    _observer?.unsubscribe(this);
    _display?.setVisible(false);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _showToast(String message, {bool isError = false}) {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: Duration(milliseconds: isError ? 3500 : 1800),
        ),
      );
  }

  Future<void> _act(
    KitchenQueueItem item,
    KitchenAction action, {
    bool wholeOrder = false,
  }) async {
    final actions = ref.read(kitchenActionsProvider);
    unawaited(HapticFeedback.mediumImpact());
    if (action == KitchenAction.markReady) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (_) => KitchenActionConfirmationDialog(
          item: item,
          scope: actions.scope,
          wholeOrder: wholeOrder,
        ),
      );
      if (!mounted || confirm != true || !actions.current) return;
    }
    final response = await (wholeOrder
        ? actions.readyOrder(item.orderId)
        : actions.act(item, action));
    if (!mounted || !actions.current) return;
    final l10n = context.l10n;
    final isError =
        response is Error<OrderDetail> ||
        actions.state(item.orderId)?.failure != null;
    final message = switch (response) {
      Success(value: final order) =>
        actions.state(item.orderId)?.failure?.message ??
            (order.summary.status == OrderStatus.ready
                ? l10n.kitchenToastOrderReady(order.summary.orderCode)
                : action == KitchenAction.markServed
                ? l10n.kitchenToastItemServed(item.itemName)
                : l10n.kitchenToastItemUpdated),
      Error(failure: final failure) => failure.message,
    };
    _showToast(message, isError: isError);
  }

  Future<void> _reject(KitchenQueueItem item) async {
    final actions = ref.read(kitchenActionsProvider);
    unawaited(HapticFeedback.mediumImpact());
    final result = await showDialog<KitchenRejectItemResult>(
      context: context,
      builder: (_) => KitchenRejectItemDialog(
        item: item,
        scope: actions.scope,
      ),
    );
    if (!mounted || result == null || !actions.current) return;
    final l10n = context.l10n;
    _showToast(
      result.markOutOfStock
          ? l10n.kitchenToastItemRejectedOutOfStock(item.itemName)
          : l10n.kitchenToastItemRejected(item.itemName),
    );
  }

  /// Hands over the order's ready dishes. Low risk and undone by nobody, so
  /// no confirmation step, unlike marking dishes ready.
  Future<void> _serve(KitchenQueueItem item) async {
    final actions = ref.read(kitchenActionsProvider);
    unawaited(HapticFeedback.mediumImpact());
    final response = await actions.serveOrder(item.orderId);
    if (!mounted || !actions.current) return;
    final l10n = context.l10n;
    final where = item.serviceType == ServiceType.takeaway
        ? l10n.orderLabelServiceTakeaway
        : (item.seating.isEmpty ? item.orderCode : item.seating);
    _showToast(
      switch (response) {
        Success() => l10n.kitchenToastOrderServed(where),
        Error(failure: final failure) => failure.message,
      },
      isError: response is Error<OrderDetail>,
    );
  }

  @override
  Widget build(BuildContext context) {
    final display = ref.watch(kitchenDisplayProvider);
    if (!identical(_display, display)) {
      _display?.setVisible(false);
      _display = display;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && identical(_display, display)) {
          display.setForeground(
            WidgetsBinding.instance.lifecycleState == null ||
                WidgetsBinding.instance.lifecycleState ==
                    AppLifecycleState.resumed,
          );
          display.setVisible(_route?.isCurrent ?? true);
        }
      });
    }
    if (!display.can('KITCHEN_VIEW')) {
      return SingleChildScrollView(
        child: EmptyState(
          icon: Icons.lock_outline,
          message: context.l10n.kitchenNoPermission,
        ),
      );
    }
    ref.listen(
      kitchenDisplayProvider.select((value) => value.newItemRevision),
      (previous, next) {
        if (previous == null || next <= previous) return;
        final current = ref.read(kitchenDisplayProvider);
        if (current.soundEnabled) {
          unawaited(ref.read(alertSoundProvider).play());
        }
        _showToast(context.l10n.kitchenNewItemsToast(current.newItemCount));
      },
    );
    final rows = display.visibleItems;
    final groups = display.visibleOrders.values.toList();
    final serving = display.servingOrders;
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final phone = width < AppBreakpoints.medium;
          // A landscape tablet keeps the dish summary in a column of its own.
          final split = width >= AppBreakpoints.expanded;
          final large = split;
          final gutter = AppSpacing.pageGutter(width);
          final cardsWidth = split ? width - _summaryWidth : width;
          final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
          // Fewer columns when the text is large.
          final minWidth = (large ? 300.0 : 280.0) * scale.clamp(1, 1.5);
          final columns = ((cardsWidth - 2 * gutter) / (minWidth + 12))
              .floor()
              .clamp(1, 4);
          final count = display.mode == KitchenViewMode.items
              ? rows.length
              : groups.length;
          final summary = KitchenSummaryBar(
            items: display.items,
            complete: display.complete,
          );
          final hasSummary = summarizeKitchenDishes(display.items).isNotEmpty;

          final board = CustomScrollView(
            key: const PageStorageKey('kitchen-scroll'),
            slivers: [
              // Toolbar, notices, cards and summary share one scroll, so a
              // short screen or the keyboard never leaves fixed bars only.
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  gutter,
                  AppSpacing.md,
                  gutter,
                  AppSpacing.sm,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _toolbar(display, phone: phone),
                      ..._displayNotices(display),
                      _troubleNotices(display),
                    ],
                  ),
                ),
              ),
              if (!split && hasSummary)
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    gutter,
                    AppSpacing.xs,
                    gutter,
                    AppSpacing.md,
                  ),
                  sliver: SliverToBoxAdapter(child: summary),
                ),
              if (count == 0 && !display.loading)
                SliverToBoxAdapter(child: _empty(display)),
              if (count == 0 && display.loading && display.items.isEmpty)
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: gutter),
                  sliver: SliverToBoxAdapter(
                    child: ListSkeleton(
                      count: columns * 2,
                      height: 220,
                      minColumnWidth: minWidth,
                      maxColumns: columns,
                    ),
                  ),
                ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  gutter,
                  AppSpacing.sm,
                  gutter,
                  AppSpacing.md,
                ),
                sliver: SliverList.builder(
                  itemCount: (count / columns).ceil(),
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var column = 0; column < columns; column++) ...[
                          if (column > 0) const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: index * columns + column >= count
                                ? const SizedBox.shrink()
                                : display.mode == KitchenViewMode.items
                                ? _itemCard(
                                    display,
                                    rows[index * columns + column],
                                  )
                                : _orderCard(
                                    display,
                                    groups[index * columns + column],
                                  ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  gutter,
                  0,
                  gutter,
                  display.todoOnly && serving.isNotEmpty ? AppSpacing.xxl : 0,
                ),
                sliver: SliverToBoxAdapter(
                  child: AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: display.todoOnly && serving.isNotEmpty
                        ? _servingList(display, serving)
                        : const SizedBox.shrink(),
                  ),
                ),
              ),
            ],
          );

          return KitchenDensity(
            large: large,
            child: split
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: board),
                      SizedBox(
                        width: _summaryWidth,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.fromLTRB(
                            0,
                            AppSpacing.md,
                            gutter,
                            AppSpacing.xxl,
                          ),
                          child: summary,
                        ),
                      ),
                    ],
                  )
                : board,
          );
        },
      ),
    );
  }

  static const double _summaryWidth = 296;

  /// Status filters in order, each with its count; "–" until loaded.
  List<_StatusFilter> _filters(KitchenDisplayController display) {
    final l10n = context.l10n;
    String count(int value) =>
        display.items.isEmpty && display.loading ? '–' : '$value';
    return [
      _StatusFilter(
        key: const ValueKey('kitchen-filter-todo'),
        label: l10n.kitchenFilterTodo,
        count: count(display.todoCount),
        selected: display.todoOnly,
        apply: display.showTodo,
      ),
      _StatusFilter(
        key: const ValueKey('kitchen-filter-all'),
        label: l10n.tableAll,
        count: count(display.items.length),
        selected: !display.todoOnly && display.filter == null,
        apply: () => display.setFilter(null),
      ),
      for (final status in kitchenStatuses)
        _StatusFilter(
          key: ValueKey('kitchen-filter-${status.name}'),
          label: KitchenStyle.label(status, l10n),
          count: count(display.countOf(status)),
          selected: !display.todoOnly && display.filter == status,
          apply: () => display.setFilter(status),
        ),
    ];
  }

  Widget _toolbar(KitchenDisplayController display, {required bool phone}) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final filters = _filters(display);
    final mode = _ModeSwitch(
      mode: display.mode,
      onChanged: display.setMode,
      expand: phone,
    );
    final search = TextField(
      controller: _search,
      onChanged: display.setSearch,
      maxLength: 100,
      autofocus: phone,
      decoration: InputDecoration(
        hintText: l10n.kitchenSearchHint,
        prefixIcon: const Icon(Icons.search),
        counterText: '',
        suffixIcon: phone
            ? IconButton(
                tooltip: l10n.kitchenCloseSearch,
                icon: const Icon(Icons.close),
                onPressed: () {
                  _search.clear();
                  display.setSearch('');
                  setState(() => _searchOpen = false);
                },
              )
            : null,
      ),
    );
    final soundState = display.soundEnabled ? l10n.kitchenOn : l10n.kitchenOff;
    final sound = TextButton.icon(
      onPressed: display.toggleSound,
      icon: Icon(
        display.soundEnabled
            ? Icons.volume_up_outlined
            : Icons.volume_off_outlined,
      ),
      label: Text(l10n.kitchenSoundStatus(soundState)),
    );
    final refresh = IconButton(
      tooltip: l10n.kitchenReloadQueueTooltip,
      onPressed: display.loading ? null : display.refresh,
      icon: display.loading && display.items.isNotEmpty
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.refresh),
    );
    final showSearch = !phone || _searchOpen || _search.text.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            if (showSearch) Expanded(child: search) else const Spacer(),
            if (!showSearch)
              IconButton(
                tooltip: l10n.kitchenSearchTooltip,
                onPressed: () => setState(() => _searchOpen = true),
                icon: const Icon(Icons.search),
              ),
            // Phones show the sound state in the line below instead.
            if (phone)
              IconButton(
                tooltip: display.soundEnabled
                    ? l10n.kitchenMuteTooltip
                    : l10n.kitchenUnmuteTooltip,
                onPressed: display.toggleSound,
                icon: Icon(
                  display.soundEnabled
                      ? Icons.volume_up_outlined
                      : Icons.volume_off_outlined,
                ),
              )
            else
              Tooltip(
                message: display.soundEnabled
                    ? l10n.kitchenMuteTooltip
                    : l10n.kitchenUnmuteTooltip,
                child: sound,
              ),
            refresh,
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            mode,
            if (phone)
              _FilterButton(
                filter: filters.firstWhere(
                  (f) => f.selected,
                  orElse: () => filters.first,
                ),
                onPressed: () => _pickFilter(filters),
              )
            else
              for (final f in filters)
                ChoiceChip(
                  key: f.key,
                  showCheckmark: false,
                  selected: f.selected,
                  onSelected: (_) => f.apply(),
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(f.label),
                      const SizedBox(width: AppSpacing.sm),
                      _CountPill(f.count, strong: f.selected),
                    ],
                  ),
                ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          (display.lastUpdated == null
                  ? l10n.kitchenLoadingQueue
                  : (display.loading
                        ? l10n.kitchenSyncing
                        : l10n.kitchenUpdatedAt(_time(display.lastUpdated!)))) +
              (phone ? ' · ${l10n.kitchenSoundStatus(soundState)}' : ''),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        if (display.items.isNotEmpty)
          SizedBox(
            height: AppSpacing.xs,
            child: display.loading
                ? const LinearProgressIndicator(minHeight: 2)
                : null,
          ),
        if (display.loading && display.items.isEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          const LinearProgressIndicator(),
          const SizedBox(height: AppSpacing.xs),
          Text(
            l10n.kitchenLoadingFullQueue(display.loadedPages),
            style: theme.textTheme.bodySmall,
          ),
        ],
      ],
    );
  }

  /// Phones pick a status from a sheet; one tap applies it and closes.
  Future<void> _pickFilter(List<_StatusFilter> filters) =>
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (sheet) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final f in filters)
                ListTile(
                  key: f.key,
                  minTileHeight: 56,
                  selected: f.selected,
                  leading: Icon(f.selected ? Icons.check : null),
                  title: Text(f.label),
                  trailing: _CountPill(f.count, strong: f.selected),
                  onTap: () {
                    f.apply();
                    Navigator.of(sheet).pop();
                  },
                ),
            ],
          ),
        ),
      );

  List<Widget> _displayNotices(KitchenDisplayController display) {
    final l10n = context.l10n;
    return [
      if (!display.complete && !display.loading)
        _Notice(
          tone: AppTone.warning,
          icon: Icons.cloud_off_outlined,
          message: l10n.kitchenIncompleteNotice,
          action: TextButton(
            onPressed: display.refresh,
            child: Text(l10n.kitchenReload),
          ),
        ),
      if (display.inconsistentOrders.isNotEmpty)
        _Notice(
          tone: AppTone.info,
          icon: Icons.sync_problem_outlined,
          message: l10n.kitchenInconsistentNotice,
        ),
      for (final error in display.failures.entries)
        _Notice(
          tone: AppTone.danger,
          icon: Icons.error_outline,
          message:
              '${KitchenStyle.label(error.key, l10n)}: ${error.value.message}',
          action: TextButton(
            onPressed: display.loading ? null : display.refresh,
            child: Text(l10n.kitchenRetryLoad),
          ),
        ),
    ];
  }

  /// Watches only error/uncertain/review action states so normal busy updates
  /// never rebuild the top notice area or the rest of the screen.
  Widget _troubleNotices(KitchenDisplayController display) => Consumer(
    builder: (context, ref, _) {
      final signature = ref.watch(
        kitchenActionsProvider.select((actions) {
          final buffer = StringBuffer();
          for (final e in actions.states.entries) {
            final s = e.value;
            if (!s.uncertain && !s.needsReview && s.failure == null) continue;
            buffer.write(
              '${e.key}:${s.busy}:${s.uncertain}:${s.needsReview}:${s.failure?.code}:${s.failure?.message}:${actions.canRetry(e.key)};',
            );
          }
          return buffer.toString();
        }),
      );
      if (signature.isEmpty) return const SizedBox.shrink();
      final actions = ref.read(kitchenActionsProvider);
      final l10n = context.l10n;
      final trouble = actions.states.entries
          .where(
            (e) =>
                e.value.uncertain ||
                e.value.needsReview ||
                e.value.failure != null,
          )
          .toList();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final e in trouble)
            _Notice(
              tone: AppTone.warning,
              icon: e.value.busy ? Icons.sync : Icons.report_problem_outlined,
              title: l10n.kitchenOrderPrefix(
                display.forOrder(e.key).firstOrNull?.orderCode ??
                    e.value.lastResponse?.summary.orderCode ??
                    e.key,
              ),
              message: e.value.busy
                  ? l10n.kitchenUpdatingStatus
                  : e.value.uncertain
                  ? l10n.kitchenUncertainNotice
                  : e.value.failure?.message ?? l10n.kitchenReviewNewData,
              action: e.value.uncertain
                  ? TextButton(
                      onPressed: actions.canRetry(e.key)
                          ? () => actions.retry(e.key)
                          : null,
                      child: Text(l10n.kitchenRecheckExactAction),
                    )
                  : e.value.needsReview
                  ? TextButton(
                      onPressed: display.complete && !e.value.busy
                          ? () => actions.review(e.key)
                          : null,
                      child: Text(l10n.kitchenReviewedNewData),
                    )
                  : null,
            ),
        ],
      );
    },
  );

  /// Empty board or filter, with a shortcut to a status that has dishes.
  Widget _empty(KitchenDisplayController display) {
    final l10n = context.l10n;
    final elsewhere = display.search.isNotEmpty
        ? null
        : kitchenStatuses
              .where(
                (s) =>
                    display.countOf(s) > 0 &&
                    (display.todoOnly || display.filter != s),
              )
              .firstOrNull;
    return EmptyState(
      icon: Icons.soup_kitchen_outlined,
      message: display.items.isEmpty && display.complete
          ? l10n.kitchenEmptyBoard
          : display.todoOnly && display.search.isEmpty
          ? l10n.kitchenEmptyTodo
          : display.search.isNotEmpty
          ? l10n.kitchenEmptySearch(display.search)
          : l10n.kitchenEmptyFilter,
      action: display.search.isNotEmpty
          ? OutlinedButton(
              onPressed: () {
                _search.clear();
                display.setSearch('');
              },
              child: Text(l10n.commonClearSearch),
            )
          : elsewhere == null
          ? null
          : TextButton(
              onPressed: () => display.setFilter(elsewhere),
              child: Text(
                l10n.kitchenElsewhereShortcut(
                  KitchenStyle.label(elsewhere, l10n),
                  display.countOf(elsewhere),
                ),
              ),
            ),
    );
  }

  Widget _itemCard(KitchenDisplayController display, KitchenQueueItem row) {
    final l10n = context.l10n;
    final next = row.itemStatus == OrderItemStatus.pending
        ? KitchenAction.startCooking
        : KitchenAction.markReady;
    return Consumer(
      key: ValueKey('kitchen-item-slot-${row.key}'),
      builder: (context, ref, _) {
        final flags = ref.watch(
          kitchenActionsProvider.select(
            (actions) => (
              busy: actions.state(row.orderId)?.busy == true,
              canStart: actions.canAct(row, KitchenAction.startCooking),
              canReady: actions.canAct(row, KitchenAction.markReady),
              canServe: actions.canAct(row, KitchenAction.markServed),
              showReject: actions.showReject(row),
              canReject: actions.canReject(row),
            ),
          ),
        );
        final canSwipe = next == KitchenAction.startCooking
            ? flags.canStart
            : flags.canReady;
        final card = KitchenItemCard(
          key: ValueKey('kitchen-item-${row.key}'),
          item: row,
          clock: display.clock,
          busy: flags.busy,
          onStart: flags.canStart
              ? () => _act(row, KitchenAction.startCooking)
              : null,
          onReady: flags.canReady
              ? () => _act(row, KitchenAction.markReady)
              : null,
          onServe: flags.canServe
              ? () => _act(row, KitchenAction.markServed)
              : null,
          showReject: flags.showReject,
          onReject: flags.canReject ? () => _reject(row) : null,
        );
        // Keep the widget tree shape stable while busy so the card does not
        // unmount/remount or flicker when its order lock toggles.
        return Dismissible(
          key: ValueKey('kitchen-swipe-${row.key}'),
          direction: canSwipe
              ? DismissDirection.startToEnd
              : DismissDirection.none,
          confirmDismiss: (_) async {
            if (!canSwipe) return false;
            unawaited(_act(row, next));
            return false;
          },
          background: _swipeHint(
            next == KitchenAction.startCooking
                ? l10n.kitchenStartCooking
                : l10n.kitchenMarkDone,
          ),
          child: card,
        );
      },
    );
  }

  Widget _orderCard(
    KitchenDisplayController display,
    List<KitchenQueueItem> group,
  ) {
    final orderId = group.first.orderId;
    return Consumer(
      key: ValueKey('kitchen-order-slot-$orderId'),
      builder: (context, ref, _) {
        ref.watch(
          kitchenActionsProvider.select((actions) {
            final buffer = StringBuffer(
              '${actions.state(orderId)?.busy == true}:${actions.canReadyOrder(orderId)}:${actions.canServeOrder(orderId)}:',
            );
            for (final row in group) {
              final action = row.itemStatus == OrderItemStatus.pending
                  ? KitchenAction.startCooking
                  : KitchenAction.markReady;
              buffer.write(
                '${actions.canAct(row, action) ? 1 : 0}${actions.showReject(row) ? 1 : 0}${actions.canReject(row) ? 1 : 0}',
              );
            }
            return buffer.toString();
          }),
        );
        final actions = ref.read(kitchenActionsProvider);
        return KitchenOrderCard(
          key: ValueKey('kitchen-order-$orderId'),
          items: group,
          clock: display.clock,
          complete: display.orderComplete(orderId),
          busy: actions.state(orderId)?.busy == true,
          orderStatus: display.orderStatuses[orderId],
          actionFor: (row) {
            final action = row.itemStatus == OrderItemStatus.pending
                ? KitchenAction.startCooking
                : KitchenAction.markReady;
            return actions.canAct(row, action) ? () => _act(row, action) : null;
          },
          showRejectFor: actions.showReject,
          rejectFor: (row) =>
              actions.canReject(row) ? () => _reject(row) : null,
          onReadyOrder: actions.canReadyOrder(orderId)
              ? () => _act(group.first, KitchenAction.markReady, wholeOrder: true)
              : null,
          onServeOrder: actions.canServeOrder(orderId)
              ? () => _serve(group.first)
              : null,
        );
      },
    );
  }

  Widget _servingList(
    KitchenDisplayController display,
    List<List<KitchenQueueItem>> serving,
  ) => Consumer(
    builder: (context, ref, _) {
      ref.watch(
        kitchenActionsProvider.select((actions) {
          final buffer = StringBuffer();
          for (final group in serving) {
            final id = group.first.orderId;
            buffer.write(
              '$id:${actions.state(id)?.busy == true}:${actions.canServeOrder(id)};',
            );
          }
          return buffer.toString();
        }),
      );
      final actions = ref.read(kitchenActionsProvider);
      return KitchenServingList(
        orders: serving,
        clock: display.clock,
        expanded: _servingExpanded,
        onToggle: () => setState(() => _servingExpanded = !_servingExpanded),
        busy: (id) => actions.state(id)?.busy == true,
        onServe: (id) => actions.canServeOrder(id)
            ? () => _serve(display.forOrder(id).first)
            : null,
      );
    },
  );

  Widget _swipeHint(String label) {
    final success = context.tone(AppTone.success);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: success.foreground,
        borderRadius: AppRadius.mdAll,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          child: Text(
            label,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    );
  }

  String _time(DateTime date) {
    final local = date.toLocal();
    return '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}:${local.second.toString().padLeft(2, '0')}';
  }
}

/// "Theo món | Theo đơn": two halves of one button. On phones the halves
/// share the full width and their labels may wrap.
class _ModeSwitch extends StatelessWidget {
  const _ModeSwitch({
    required this.mode,
    required this.onChanged,
    required this.expand,
  });
  final KitchenViewMode mode;
  final ValueChanged<KitchenViewMode> onChanged;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final primary = context.tone(AppTone.primary);
    Widget half(KitchenViewMode value, String label, IconData icon) {
      final on = value == mode;
      final child = Semantics(
        selected: on,
        button: true,
        child: InkWell(
          onTap: () => onChanged(value),
          child: ColoredBox(
            color: on ? primary.background : colors.surface,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      on ? Icons.check : icon,
                      size: 18,
                      color: on ? colors.primary : colors.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Flexible(
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: on ? colors.primary : colors.onSurfaceVariant,
                          fontWeight: on ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      return expand ? Expanded(child: child) : child;
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: colors.outline),
        borderRadius: AppRadius.buttonAll,
      ),
      child: ClipRRect(
        borderRadius: AppRadius.buttonAll,
        child: IntrinsicHeight(
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              half(
                KitchenViewMode.items,
                context.l10n.kitchenModeItems,
                Icons.view_list_outlined,
              ),
              VerticalDivider(width: 1, thickness: 1, color: colors.outline),
              half(
                KitchenViewMode.orders,
                context.l10n.kitchenModeOrders,
                Icons.receipt_long_outlined,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusFilter {
  const _StatusFilter({
    required this.key,
    required this.label,
    required this.count,
    required this.selected,
    required this.apply,
  });
  final Key key;
  final String label, count;
  final bool selected;
  final VoidCallback apply;
}

/// The chosen status and its count; opens the full list in a sheet.
class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.filter, required this.onPressed});
  final _StatusFilter filter;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => OutlinedButton(
    key: const ValueKey('kitchen-filter-menu'),
    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48)),
    onPressed: onPressed,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.filter_list, size: 18),
        const SizedBox(width: AppSpacing.sm),
        Flexible(child: Text(filter.label)),
        const SizedBox(width: AppSpacing.sm),
        _CountPill(filter.count, strong: true),
        const Icon(Icons.arrow_drop_down),
      ],
    ),
  );
}

class _CountPill extends StatelessWidget {
  const _CountPill(this.count, {this.strong = false});
  final String count;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: strong ? colors.primary : colors.surfaceContainerHighest,
        borderRadius: AppRadius.pillAll,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(
              count,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: strong ? colors.onPrimary : colors.onSurfaceVariant,
                fontWeight: FontWeight.w700,
                height: 1,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One notice above the board: icon, text and an optional action.
class _Notice extends StatelessWidget {
  const _Notice({
    required this.tone,
    required this.icon,
    required this.message,
    this.title,
    this.action,
  });
  final AppTone tone;
  final IconData icon;
  final String message;
  final String? title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.tone(tone);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Semantics(
        liveRegion: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: AppRadius.buttonAll,
            border: Border.all(color: colors.border),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.xs,
              AppSpacing.sm,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(icon, size: 20, color: colors.foreground),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (title != null)
                        Text(
                          title!,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: colors.foreground,
                          ),
                        ),
                      Text(
                        message,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.foreground,
                        ),
                      ),
                      ?action,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
