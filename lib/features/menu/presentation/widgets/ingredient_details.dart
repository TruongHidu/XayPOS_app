import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../domain/entities/ingredient.dart';
import '../providers/menu_providers.dart';
import 'menu_dialogs.dart';
import '../../../../app/theme/app_tokens.dart';

class IngredientDetailsDialog extends ConsumerStatefulWidget {
  const IngredientDetailsDialog({super.key, required this.initial});

  final Ingredient initial;

  @override
  ConsumerState<IngredientDetailsDialog> createState() =>
      _IngredientDetailsDialogState();
}

class _IngredientDetailsDialogState
    extends ConsumerState<IngredientDetailsDialog> {
  late Ingredient _item;
  bool _loading = false;
  Failure? _failure;

  @override
  void initState() {
    super.initState();
    _item = widget.initial;
  }

  Future<void> _reload() async {
    setState(() {
      _loading = true;
      _failure = null;
    });

    final result = await ref
        .read(ingredientControllerProvider)
        .detail(_item.id);

    if (!mounted) return;

    setState(() {
      _loading = false;
      switch (result) {
        case Success(value: final item):
          _item = item;
        case Error(failure: final failure):
          _failure = failure;
      }
    });
  }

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
                  child: Text(
                    _item.name,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: l10n.commonClose,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_failure != null)
              MenuFailurePanel(failure: _failure, onReload: _reload),
            // Cost price card
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withAlpha(50),
                borderRadius: AppRadius.mdAll,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.payments_outlined,
                    color: colors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _item.costConfigured
                          ? l10n.menuIngredientCostConfigured(
                              menuMoney(_item.costPrice),
                              _item.baseUnit,
                            )
                          : l10n.menuCostNotConfigured,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Badges row
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  avatar: Icon(
                    _item.active
                        ? Icons.check_circle
                        : Icons.pause_circle_outline,
                    size: 16,
                    color: _item.active ? AppColors.success : AppColors.grey500,
                  ),
                  label: Text(
                    _item.active
                        ? l10n.menuIngredientActive
                        : l10n.menuIngredientInactive,
                  ),
                  backgroundColor: _item.active
                      ? AppColors.success.withAlpha(25)
                      : AppColors.grey500.withAlpha(25),
                ),
                Chip(
                  avatar: Icon(
                    _item.trackInventory
                        ? Icons.inventory_2_outlined
                        : Icons.inventory_outlined,
                    size: 16,
                    color: _item.trackInventory
                        ? colors.primary
                        : colors.outline,
                  ),
                  label: Text(
                    _item.trackInventory
                        ? l10n.menuTrackInventory
                        : l10n.menuNoTrackInventory,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _infoRow(
              context,
              Icons.qr_code,
              l10n.menuSkuLine(
                _item.sku?.isNotEmpty == true ? _item.sku! : l10n.menuNotSet,
              ),
            ),
            _infoRow(
              context,
              Icons.straighten,
              l10n.menuBaseUnitLine(_item.baseUnit),
            ),
            if (_item.description?.isNotEmpty == true) ...[
              const SizedBox(height: 12),
              Text(
                l10n.menuDescriptionLabel,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(_item.description!),
            ],
            const Divider(height: 24),
            Text(
              l10n.menuIngredientMetadata(
                _item.version,
                menuDate(_item.createdAt),
                menuDate(_item.updatedAt),
              ),
              style: theme.textTheme.bodySmall?.copyWith(color: colors.outline),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: _loading ? null : _reload,
                icon: const Icon(Icons.refresh, size: 18),
                label: Text(l10n.commonRefresh),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(BuildContext context, IconData icon, String text) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
