import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../menu/domain/entities/menu_item.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/entities/order_quantity.dart';
import '../controllers/order_append_controller.dart';
import '../controllers/order_draft_controller.dart' show OrderDraftLine;
import '../providers/order_providers.dart';
import '../widgets/menu_item_sheet.dart';
import '../widgets/order_cart_layout.dart';
import '../widgets/order_menu_picker.dart';
import '../widgets/order_widgets.dart';
import '../../../../app/theme/app_tokens.dart';

class OrderAppendScreen extends ConsumerStatefulWidget {
  const OrderAppendScreen({
    super.key,
    required this.orderId,
    this.tableName,
    this.backLocation,
  });

  final String orderId;
  final String? tableName;

  /// Where to land when there is nothing to pop back to (a deep link): the
  /// order's page in the section it was opened from. Defaults to the bill in
  /// Gọi món.
  final String? backLocation;

  @override
  ConsumerState<OrderAppendScreen> createState() => _OrderAppendScreenState();
}

class _OrderAppendScreenState extends ConsumerState<OrderAppendScreen>
    with SingleTickerProviderStateMixin, OrderCartUndo {
  // Created up front: side by side it may never be read during build, and
  // creating it lazily in dispose() would look up a deactivated ancestor.
  late final TabController _tabController;
  final _scrollController = ScrollController();
  final _searchFocusNode = FocusNode();

  /// Menu and cart side by side; set on each layout.
  bool _wide = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    Future.microtask(() {
      if (!mounted) return;
      final detail = ref.read(orderDetailProvider(widget.orderId));
      if (detail.order != null) {
        ref.read(orderAppendProvider(widget.orderId)).begin(detail.order!);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  /// Side by side the cart is always in view; only the tabs need a switch.
  void _showCart() {
    if (!_wide) _tabController.animateTo(1);
  }

  void _showMenu() {
    if (!_wide) _tabController.animateTo(0);
  }

  void _focusSearch() {
    _showMenu();
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: AppDurations.fast,
        curve: Curves.easeOut,
      );
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFocusNode.requestFocus();
    });
  }

  void _removeLine(OrderAppendController cart, OrderDraftLine line) {
    final index = cart.lines.indexWhere((l) => l.id == line.id);
    if (index < 0) return;
    cart.remove(line.id);
    if (!cart.lines.any((l) => l.id == line.id)) rememberRemoved(line, index);
  }

  void _undoRemove(OrderAppendController cart) {
    final removed = takeRemoved();
    if (removed != null) cart.restore(removed.line, removed.index);
  }

  /// The dish's own sheet; the menu stays in view behind it.
  void _openItem(OrderAppendController cart, MenuItem item) =>
      showMenuItemSheet(
        context,
        ref,
        item: item,
        cart: cart,
        permission: 'ORDER_UPDATE',
        currencyCode: ref
            .read(orderDetailProvider(widget.orderId))
            .order
            ?.summary
            .currencyCode,
      );

  void _increment(OrderAppendController cart, MenuItem item) {
    final matching = cart.lines.where((l) => l.item.id == item.id).toList();
    if (matching.isEmpty) {
      cart.add(item);
    } else if (matching.length == 1) {
      final line = matching.first;
      cart.edit(line.id, line.quantity + OrderQuantity.one, line.note);
    } else {
      // Several ways of making it: let the cashier pick the line.
      _openItem(cart, item);
    }
  }

  void _decrement(OrderAppendController cart, MenuItem item) {
    final matching = cart.lines.where((l) => l.item.id == item.id).toList();
    if (matching.isEmpty) return;
    if (matching.length == 1) {
      final line = matching.first;
      if (line.quantity.milliUnits <= 1000) {
        cart.remove(line.id);
      } else {
        cart.edit(line.id, line.quantity - OrderQuantity.one, line.note);
      }
    } else {
      // Several ways of making it: let the cashier pick the line.
      _openItem(cart, item);
    }
  }

  Future<void> _edit(OrderAppendController cart, OrderDraftLine line) async {
    final input = await showOrderDialog<(OrderQuantity, String)>(
      context,
      ref,
      permission: 'ORDER_UPDATE',
      child: OrderLineEditor(quantity: line.quantity, note: line.note),
    );
    if (mounted && input != null) cart.edit(line.id, input.$1, input.$2);
  }

  /// Back to the order once leaving is decided (sent, or the cart dropped):
  /// pop when this screen was pushed, otherwise go to
  /// [OrderAppendScreen.backLocation]. A plain pop, never maybePop: the
  /// PopScope here would route straight back into [_back] and loop.
  void _leave() {
    final router = GoRouter.maybeOf(context);
    if (router == null) {
      final navigator = Navigator.of(context);
      if (navigator.canPop()) navigator.pop();
    } else if (router.canPop()) {
      router.pop();
    } else {
      router.go(
        widget.backLocation ??
            '/app/order-create/bill/${Uri.encodeComponent(widget.orderId)}',
      );
    }
  }

  Future<void> _send(OrderAppendController cart, {bool retry = false}) async {
    final result = await (retry ? cart.retry() : cart.send());
    if (mounted && cart.current && result is Success<OrderDetail>) _leave();
  }

  Future<void> _back(OrderAppendController cart) async {
    if (cart.frozen) {
      _leave();
      return;
    }
    final l10n = context.l10n;
    if (cart.dirty &&
        !await confirmOrderAction(
          context,
          ref,
          'ORDER_UPDATE',
          l10n.orderAppendDiscardTitle,
          l10n.orderAppendDiscardBody,
        )) {
      return;
    }
    if (mounted && cart.current) {
      cart.discard();
      _leave();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final detail = ref.watch(orderDetailProvider(widget.orderId));
    final cart = ref.watch(orderAppendProvider(widget.orderId));
    if (detail.order != null && cart.baselineVersion == null) {
      cart.begin(detail.order!);
    }

    final order = detail.order;
    final currency = order?.summary.currencyCode;
    final title =
        widget.tableName ?? order?.summary.orderCode ?? l10n.orderAppendTitle;

    return PopScope(
      canPop: !cart.busy && !cart.uncertain && !cart.dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (!didPop && mounted) {
          await _back(cart);
        }
      },
      child: Material(
        color: AppColors.grey50,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final textGrowth = (MediaQuery.textScalerOf(context).scale(14) - 14)
                .clamp(0.0, 28.0);
            final compact = constraints.maxHeight < 420 + textGrowth * 2;
            _wide = constraints.maxWidth >= orderSplitMinWidth;

            final Widget menuPane = OrderMenuPicker(
              permission: 'ORDER_UPDATE',
              cartLines: cart.lines,
              currencyCode: currency,
              enabled: cart.canPick,
              searchFocusNode: _searchFocusNode,
              onSelect: cart.add,
              onIncrement: (item) => _increment(cart, item),
              onDecrement: (item) => _decrement(cart, item),
              onOpenItem: (item) => _openItem(cart, item),
            );

            final Widget cartPane = ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
              children: [
                if (cart.lines.isEmpty && removedLine == null)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(child: Text(l10n.orderAppendEmpty)),
                  ),
                ...withUndoTile(
                  enabled: cart.canPick,
                  onUndo: () => _undoRemove(cart),
                  [
                    for (final line in cart.lines)
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 8),
                        shape: const RoundedRectangleBorder(
                          borderRadius: AppRadius.buttonAll,
                          side: BorderSide(color: AppColors.grey200),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      line.item.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    orderMoney(
                                      line.previewMinor,
                                      currency: currency,
                                    ),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: OrderPalette.primary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${line.quantity} ${line.item.baseUnit}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.grey600,
                                ),
                              ),
                              if (line.note != null &&
                                  line.note!.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: const BoxDecoration(
                                    color: AppColors.warningSoft,
                                    borderRadius: AppRadius.xsAll,
                                  ),
                                  child: Text(
                                    l10n.orderNotePrefix(line.note!),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.warning,
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 8),
                              SizedBox(
                                width: double.infinity,
                                child: Wrap(
                                  alignment: WrapAlignment.end,
                                  spacing: 4,
                                  children: [
                                    TextButton.icon(
                                      onPressed: cart.canPick
                                          ? () => _edit(cart, line)
                                          : null,
                                      icon: const Icon(
                                        Icons.edit_note,
                                        size: 16,
                                      ),
                                      label: Text(l10n.commonEdit),
                                    ),
                                    TextButton.icon(
                                      onPressed: cart.canPick
                                          ? () => _removeLine(cart, line)
                                          : null,
                                      icon: const Icon(
                                        Icons.delete_outline,
                                        size: 16,
                                      ),
                                      label: Text(l10n.orderRemoveItem),
                                      style: TextButton.styleFrom(
                                        foregroundColor: AppColors.danger,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                if (cart.lines.isNotEmpty) ...[
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      l10n.orderAppendPreviewTotal(
                        orderMoney(cart.previewMinor, currency: currency),
                      ),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    l10n.orderAppendBackendPriceNote,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.grey600,
                    ),
                  ),
                ],
              ],
            );

            final theme = Theme.of(context);
            final colors = theme.colorScheme;
            final headerBar = ColoredBox(
              color: colors.surface,
              child: Padding(
                padding: compact
                    ? const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xs,
                        vertical: AppSpacing.xs,
                      )
                    : const EdgeInsets.fromLTRB(
                        AppSpacing.sm,
                        AppSpacing.sm,
                        AppSpacing.sm,
                        AppSpacing.sm,
                      ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      tooltip: l10n.commonBack,
                      onPressed: () => _back(cart),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (!compact)
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: colors.primaryContainer,
                                borderRadius: AppRadius.mdAll,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.sm,
                                  vertical: 2,
                                ),
                                child: Text(
                                  l10n.orderAppendTitle,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.search),
                      tooltip: l10n.commonSearch,
                      onPressed: _focusSearch,
                    ),
                  ],
                ),
              ),
            );

            final tabBar = TabBar(
              controller: _tabController,
              indicatorColor: colors.primary,
              labelColor: colors.primary,
              unselectedLabelColor: colors.onSurfaceVariant,
              tabs: [
                Tab(text: l10n.orderPickItems),
                Tab(text: l10n.orderAppendCartCount(cart.lines.length)),
              ],
            );

            final notices = <Widget>[
              OrderFailurePanel(
                failure: cart.failure,
                retry: cart.canRetry ? () => _send(cart, retry: true) : null,
                label: l10n.orderRecheckAppend,
                cart: shortageCartOf(cart.lines),
                onEditCart: _showCart,
              ),
              if (cart.uncertain)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Text(l10n.orderAppendUncertainNotice),
                ),
              if (cart.keyConflict)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.sm),
                  child: Text(l10n.orderKeyConflictNotice),
                ),
              if (cart.needsReview)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    children: [
                      if (detail.can('ORDER_VIEW'))
                        TextButton(
                          onPressed: detail.loading || cart.busy
                              ? null
                              : detail.load,
                          child: Text(l10n.orderLoadCurrentState),
                        ),
                      TextButton(
                        onPressed: cart.busy
                            ? null
                            : () {
                                if (!cart.reviewCurrent()) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l10n.orderAppendReviewRequiredSnack,
                                      ),
                                    ),
                                  );
                                }
                              },
                        child: Text(l10n.orderReconciledUseLatest),
                      ),
                    ],
                  ),
                ),
            ];

            final bottomBar = DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surface,
                border: Border(
                  top: BorderSide(color: colors.outlineVariant),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: compact
                      ? const EdgeInsets.fromLTRB(
                          AppSpacing.sm,
                          AppSpacing.xs,
                          AppSpacing.sm,
                          AppSpacing.xs,
                        )
                      : const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.sm,
                          AppSpacing.lg,
                          AppSpacing.sm,
                        ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.xs,
                    children: [
                      if (!compact)
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: 2,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              l10n.orderAppendCartCount(cart.lines.length),
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              l10n.orderSubtotalPrefix(
                                orderMoney(
                                  cart.previewMinor,
                                  currency: currency,
                                ),
                              ),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (!compact && !_wide)
                            OutlinedButton(
                              onPressed: _showCart,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: colors.primary,
                                side: BorderSide(color: colors.primary),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.md,
                                  vertical: AppSpacing.sm,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(
                                      l10n.orderViewAppendItems,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.xs),
                                  const Icon(Icons.arrow_upward, size: 15),
                                ],
                              ),
                            ),
                          FilledButton(
                            onPressed: cart.canPick && cart.lines.isNotEmpty
                                ? () => _send(cart)
                                : null,
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.lg,
                                vertical: AppSpacing.sm,
                              ),
                            ),
                            child: Text(
                              cart.busy
                                  ? l10n.orderProcessingEllipsis
                                  : l10n.orderSendAppendItems,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );

            if (_wide) {
              return SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    headerBar,
                    if (cart.busy) const LinearProgressIndicator(),
                    ...notices,
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: menuPane),
                          VerticalDivider(
                            width: 1,
                            thickness: 1,
                            color: colors.outlineVariant,
                          ),
                          SizedBox(
                            key: const ValueKey('order-cart-pane'),
                            width: orderCartPaneWidth(constraints.maxWidth),
                            child: Column(
                              children: [
                                OrderCartPaneHeader(
                                  title: l10n.orderAppendCartCount(
                                    cart.lines.length,
                                  ),
                                ),
                                Divider(
                                  height: 1,
                                  color: colors.outlineVariant,
                                ),
                                Expanded(child: cartPane),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    bottomBar,
                  ],
                ),
              );
            }

            return SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Expanded(
                    child: NestedScrollView(
                      controller: _scrollController,
                      floatHeaderSlivers: true,
                      headerSliverBuilder: (context, _) => [
                        SliverFloatingHeader(child: headerBar),
                        SliverPersistentHeader(
                          pinned: true,
                          delegate: OrderPinnedTabBarDelegate(
                            tabBar: tabBar,
                            backgroundColor: colors.surface,
                          ),
                        ),
                        if (cart.busy)
                          const SliverToBoxAdapter(
                            child: LinearProgressIndicator(),
                          ),
                        for (final notice in notices)
                          SliverToBoxAdapter(child: notice),
                      ],
                      body: TabBarView(
                        controller: _tabController,
                        children: [menuPane, cartPane],
                      ),
                    ),
                  ),
                  bottomBar,
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
