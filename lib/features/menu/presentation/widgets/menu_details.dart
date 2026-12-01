import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/providers.dart' show currentSessionProvider;
import '../../../../app/router/app_routes.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/app_network_image.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../domain/entities/menu_group.dart';
import '../../domain/entities/menu_item.dart';
import '../providers/menu_providers.dart';
import 'menu_dialogs.dart';
import 'recipe_application_control.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';

/// Displays a menu item image with consistent aspect ratio and placeholder.
///
/// Supports both square (legacy) and aspect-ratio modes. Uses [BoxFit.cover]
/// to fill the area without distortion, and shows a themed placeholder during
/// loading, on error, or when no URL is available.
class MenuImage extends StatelessWidget {
  const MenuImage({
    super.key,
    required this.url,
    this.size,
    this.aspectRatio = 4 / 3,
    this.borderRadius = 12.0,
    this.onTap,
    this.opacity = 1,
  });

  final String? url;

  /// When non-null, creates a square image of this dimension (legacy mode).
  /// When null, uses [aspectRatio] to determine height from available width.
  final double? size;

  /// Width / height ratio used when [size] is null. Defaults to 4:3.
  final double aspectRatio;

  /// Corner radius for the image container.
  final double borderRadius;

  /// Called when the user taps the image. Used for zoom/preview.
  final VoidCallback? onTap;

  /// Below 1 dims the photo, e.g. for a dish that cannot be sold.
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final iconSize = size != null ? size! / 2 : 36.0;
    final placeholder = ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(
        child: Icon(
          Icons.restaurant_outlined,
          size: iconSize,
          color: colors.onSurfaceVariant.withValues(alpha: 0.5),
        ),
      ),
    );

    final picture = AppNetworkImage(
      url: url,
      placeholder: placeholder,
      opacity: opacity,
    );
    final Widget image = size != null
        // Legacy square mode
        ? SizedBox.square(dimension: size, child: picture)
        // Aspect ratio mode
        : AspectRatio(aspectRatio: aspectRatio, child: picture);

    // A square corner needs no clip; the card around it clips already.
    final clipped = borderRadius <= 0
        ? image
        : ClipRRect(
            borderRadius: BorderRadius.circular(borderRadius),
            child: image,
          );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: clipped);
    }
    return clipped;
  }
}

/// Full-screen image preview dialog (tap image to zoom).
class MenuImagePreview extends StatelessWidget {
  const MenuImagePreview({super.key, required this.url});
  final String url;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () => Navigator.of(context).pop(),
    child: Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: InteractiveViewer(
          minScale: 0.5,
          maxScale: 4.0,
          child: AppNetworkImage(
            url: url,
            fit: BoxFit.contain,
            // Room for pinch-zoom: twice the screen, within the 2048 cap.
            oversample: 2,
            placeholder: const CircularProgressIndicator(color: Colors.white54),
            error: const Icon(
              Icons.broken_image_outlined,
              color: Colors.white54,
              size: 64,
            ),
          ),
        ),
      ),
    ),
  );
}

class MenuItemBadges extends StatelessWidget {
  const MenuItemBadges({super.key, required this.item});
  final MenuItem item;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        MenuBadge(
          label: item.active ? l10n.menuStatusActive : l10n.menuStatusInactive,
          positive: item.active,
          icon: item.active ? Icons.storefront : Icons.store_outlined,
        ),
        MenuBadge(
          label: item.availabilityStatus == AvailabilityStatus.available
              ? l10n.menuAvailabilityAvailable
              : l10n.menuAvailabilityOutOfStock,
          positive: item.availabilityStatus == AvailabilityStatus.available,
          icon: item.availabilityStatus == AvailabilityStatus.available
              ? Icons.inventory_2_outlined
              : Icons.remove_shopping_cart_outlined,
        ),
        MenuBadge(
          label: item.sellable ? l10n.menuSellableYes : l10n.menuSellableNo,
          positive: item.sellable,
          icon: item.sellable
              ? Icons.check_circle_outline
              : Icons.block_outlined,
        ),
        if (item.trackInventory)
          MenuBadge(
            label: l10n.menuInventoryModeDirect,
            positive: true,
            icon: Icons.warehouse_outlined,
          ),
      ],
    );
  }
}

class MenuBadge extends StatelessWidget {
  const MenuBadge({
    super.key,
    required this.label,
    required this.positive,
    this.icon,
  });
  final String label;
  final bool positive;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => StatusBadge(
    label: label,
    tone: positive ? AppTone.success : AppTone.neutral,
    icon: icon,
    maxLines: 2,
  );
}

class MenuItemDetails extends ConsumerStatefulWidget {
  const MenuItemDetails({super.key, required this.initial});
  final MenuItem initial;
  @override
  ConsumerState<MenuItemDetails> createState() => _MenuItemDetailsState();
}

class _MenuItemDetailsState extends ConsumerState<MenuItemDetails> {
  late MenuItem _item = widget.initial;
  bool _loading = false;
  Failure? _failure;
  int _request = 0;
  Future<void> _reload() async {
    final request = ++_request;
    setState(() => _loading = true);
    final result = await ref.read(menuItemControllerProvider).detail(_item.id);
    if (!mounted || request != _request) return;
    setState(() {
      _loading = false;
      switch (result) {
        case Success(value: final item):
          _item = item;
          _failure = null;
        case Error(failure: final failure):
          _failure = failure;
      }
    });
  }

  void _openImagePreview() {
    final url = _item.imageUrl;
    if (url == null || url.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => MenuImagePreview(url: url),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    ref.listen(
      menuCatalogEventsProvider.select(
        (events) => (events.groupRevision, events.itemRevision),
      ),
      (_, next) => unawaited(_reload()),
    );
    final padding = MediaQuery.sizeOf(context).width < 600 ? 16.0 : 24.0;
    final hasImage = _item.imageUrl?.isNotEmpty == true;
    final canRecipe = AccessPolicy.canRecipe(
      ref.watch(currentSessionProvider),
      'RECIPE_VIEW',
    );
    final hasCost = _item.costConfigured && _item.costPrice != null;
    return Dialog(
      backgroundColor: colors.surface,
      clipBehavior: Clip.antiAlias,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.xlAll),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_failure == null)
                    // A missing photo should not push the details off screen.
                    MenuImage(
                      url: _item.imageUrl,
                      aspectRatio: hasImage ? 16 / 9 : 3,
                      borderRadius: 0,
                      onTap: _openImagePreview,
                    )
                  else
                    Padding(
                      padding: EdgeInsets.fromLTRB(padding, 20, 56, 0),
                      child: Text(
                        l10n.menuItemDetailTitle,
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.all(padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        MenuFailurePanel(failure: _failure, onReload: _reload),
                        if (_failure == null) ...[
                          Text(
                            _item.name,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          MenuItemBadges(item: _item),
                          const SizedBox(height: 16),
                          // Price section
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: colors.primaryContainer.withValues(
                                alpha: 0.3,
                              ),
                              borderRadius: AppRadius.mdAll,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: _priceColumn(
                                    theme,
                                    label: l10n.menuSalePriceLabel,
                                    value:
                                        '${menuMoney(_item.salePrice)} / ${_item.baseUnit}',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                          color: colors.primary,
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _priceColumn(
                                    theme,
                                    label: _item.trackInventory
                                        ? l10n.menuCostPriceLabel
                                        : l10n.menuManualCostLabel,
                                    value: hasCost
                                        ? '${menuMoney(_item.costPrice!)} / ${_item.baseUnit}'
                                        : l10n.menuCostNotConfigured,
                                    style: hasCost
                                        ? theme.textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          )
                                        : theme.textTheme.bodyMedium?.copyWith(
                                            color: colors.onSurfaceVariant,
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (_item.trackInventory) ...[
                            const SizedBox(height: 8),
                            Text(l10n.menuDirectStockNote),
                          ],
                          if (_item.description?.isNotEmpty == true) ...[
                            const SizedBox(height: 16),
                            _sectionLabel(theme, l10n.menuDescriptionLabel),
                            const SizedBox(height: 4),
                            Text(_item.description!),
                          ],
                          const SizedBox(height: 16),
                          _sectionLabel(theme, l10n.menuSectionInfo),
                          const SizedBox(height: 4),
                          _infoRow(
                            context,
                            Icons.qr_code,
                            l10n.menuSkuLabel,
                            _item.sku ?? l10n.menuNotSet,
                          ),
                          _infoRow(
                            context,
                            Icons.folder_outlined,
                            l10n.menuGroupLabel,
                            _item.group == null
                                ? l10n.menuUngrouped
                                : _item.group!.active
                                ? _item.group!.name
                                : l10n.menuGroupInactiveSuffix(
                                    _item.group!.name,
                                  ),
                          ),
                          _infoRow(
                            context,
                            Icons.straighten,
                            l10n.menuUnitLabel,
                            _item.baseUnit,
                          ),
                          _infoRow(
                            context,
                            Icons.event_outlined,
                            l10n.menuSortCreatedAt,
                            menuDate(_item.createdAt),
                          ),
                          _infoRow(
                            context,
                            Icons.update,
                            l10n.menuUpdatedLabel,
                            menuDate(_item.updatedAt),
                          ),
                          RecipeApplicationControl(
                            menuItemId: _item.id,
                            initialMenuItem: _item,
                          ),
                        ],
                        const SizedBox(height: 4),
                        Wrap(
                          alignment: WrapAlignment.end,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (_failure == null && canRecipe)
                              OutlinedButton.icon(
                                icon: const Icon(Icons.menu_book_outlined),
                                label: Text(l10n.menuActionRecipe),
                                onPressed: () {
                                  final router = GoRouter.of(context);
                                  final item = _item;
                                  Navigator.of(context).pop();
                                  router.push(AppRoutes.recipeFor(item.id));
                                },
                              ),
                            TextButton.icon(
                              onPressed: _loading ? null : _reload,
                              icon: const Icon(Icons.refresh, size: 18),
                              label: Text(l10n.commonRefresh),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (_loading)
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: LinearProgressIndicator(),
              ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                tooltip: l10n.commonClose,
                icon: const Icon(Icons.close),
                style: IconButton.styleFrom(
                  backgroundColor: colors.surface.withValues(alpha: 0.92),
                  foregroundColor: colors.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceColumn(
    ThemeData theme, {
    required String label,
    required String value,
    required TextStyle? style,
  }) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
      const SizedBox(height: 4),
      Text(value, style: style),
    ],
  );

  Widget _sectionLabel(ThemeData theme, String text) => Text(
    text,
    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
  );

  Widget _infoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: muted),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(color: muted),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuGroupDetails extends StatelessWidget {
  const MenuGroupDetails({super.key, required this.group});
  final MenuGroup group;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ResponsiveDialog(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(group.name, style: theme.textTheme.titleLarge),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: l10n.commonClose,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 12),
            MenuBadge(
              label: group.active
                  ? l10n.menuGroupActive
                  : l10n.menuGroupInactive,
              positive: group.active,
              icon: group.active
                  ? Icons.check_circle_outline
                  : Icons.pause_circle_outline,
            ),
            const SizedBox(height: 12),
            _detailRow(
              context,
              Icons.reorder,
              l10n.menuDisplayOrder,
              '${group.displayOrder}',
            ),
            const Divider(height: 24),
            Text(
              l10n.menuGroupTimestamps(
                menuDate(group.createdAt),
                menuDate(group.updatedAt),
              ),
              style: theme.textTheme.bodySmall?.copyWith(color: colors.outline),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
