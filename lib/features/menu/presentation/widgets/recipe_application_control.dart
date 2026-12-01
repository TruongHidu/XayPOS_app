import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/menu_item.dart';
import '../providers/recipe_providers.dart';

/// A menu action; do not place it behind the recipe-screen entitlement gate.
class RecipeApplicationControl extends ConsumerWidget {
  const RecipeApplicationControl({
    super.key,
    required this.menuItemId,
    this.initialMenuItem,
  });
  final String menuItemId;
  final MenuItem? initialMenuItem;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canMenu(session, 'MENU_VIEW')) {
      return const SizedBox.shrink();
    }
    if (!AccessPolicy.canMenu(session, 'MENU_UPDATE')) {
      final item = initialMenuItem;
      return item == null || item.id != menuItemId
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                item.recipeEnabled
                    ? l10n.recipeApplicationOnLine
                    : l10n.recipeApplicationOffLine,
              ),
            );
    }
    final controller = ref.watch(recipeApplicationProvider(menuItemId));
    controller.seed(initialMenuItem);
    final item = controller.item;
    if (item?.trackInventory == true) {
      // Leaving DIRECT must clear both flags in one PATCH, which this toggle can't.
      return Padding(
        key: const ValueKey('recipe-application-direct'),
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(l10n.recipeApplicationDirectNotice),
      );
    }
    final enabled = item?.recipeEnabled ?? false;
    final allowed =
        item != null &&
        controller.canSet(!enabled) &&
        !controller.busy &&
        !controller.loading &&
        !controller.stale &&
        !controller.needsVerification;
    return Card(
      key: ValueKey(('recipe-application', menuItemId)),
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (controller.loading || controller.busy)
            const LinearProgressIndicator(),
          SwitchListTile(
            key: const ValueKey('recipe-application-switch'),
            title: Text(l10n.menuInventoryModeRecipe),
            subtitle: Text(
              item == null
                  ? l10n.recipeMenuConfigNotLoaded
                  : enabled
                  ? l10n.recipeApplicationEnabledSubtitle
                  : l10n.recipeApplicationDisabledSubtitle,
            ),
            value: enabled,
            onChanged: allowed ? (value) => controller.setEnabled(value) : null,
          ),
          if (item != null && !controller.canSet(!enabled))
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Text(
                !AccessPolicy.canMenu(session, 'MENU_UPDATE')
                    ? l10n.menuUpdatePermissionRequired
                    : l10n.recipeApplicationFeatureRequired,
              ),
            ),
          if (controller.failure != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(
                controller.failure!.message,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          if (item == null || controller.failure != null || controller.stale)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: controller.busy || controller.loading
                    ? null
                    : controller.load,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.recipeReloadMenuConfig),
              ),
            ),
        ],
      ),
    );
  }
}
