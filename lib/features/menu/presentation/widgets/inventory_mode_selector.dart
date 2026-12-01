import 'package:flutter/material.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/values/inventory_mode.dart';

/// Drafts the final mode; the form sends it in the same request as other edits.
class InventoryModeSelector extends StatelessWidget {
  const InventoryModeSelector({
    super.key,
    required this.session,
    required this.value,
    required this.baseline,
    required this.creating,
    required this.onChanged,
    this.errorText,
  });
  final AppSession? session;
  final InventoryMode value;
  final InventoryMode baseline;
  final bool creating;
  final ValueChanged<InventoryMode> onChanged;
  final String? errorText;

  bool _allowed(InventoryMode mode) => AccessPolicy.canSetInventoryMode(
    session,
    creating: creating,
    from: baseline,
    to: mode,
  );

  String _noneHint(AppLocalizations l10n) => baseline == InventoryMode.recipe
      ? l10n.menuInventoryNoneFromRecipeHint
      : baseline == InventoryMode.direct
      ? l10n.menuInventoryNoneFromDirectHint
      : l10n.menuInventoryNoneHint;

  String _directHint(AppLocalizations l10n) {
    if (!_allowed(InventoryMode.direct)) {
      return l10n.menuInventoryDirectFeatureRequired;
    }
    return baseline == InventoryMode.recipe
        ? l10n.menuInventoryDirectFromRecipeHint
        : l10n.menuInventoryDirectHint;
  }

  String _recipeHint(AppLocalizations l10n) {
    if (creating) {
      return _allowed(InventoryMode.recipe)
          ? l10n.menuInventoryRecipeCreateHint
          : l10n.menuInventoryRecipeCreatePermissionRequired;
    }
    if (!_allowed(InventoryMode.recipe)) {
      return l10n.menuInventoryRecipeFeatureRequired;
    }
    return baseline == InventoryMode.direct
        ? l10n.menuInventoryRecipeFromDirectHint
        : l10n.menuInventoryRecipeHint;
  }

  Widget _option(InventoryMode mode, String title, String hint) =>
      RadioListTile<InventoryMode>(
        key: ValueKey('menu-item-inventory-${mode.code}'),
        contentPadding: EdgeInsets.zero,
        title: Text(title),
        subtitle: Text(hint),
        value: mode,
        groupValue: value,
        onChanged: _allowed(mode)
            ? (selected) {
                if (selected != null) onChanged(selected);
              }
            : null,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.menuTrackInventory, style: theme.textTheme.titleSmall),
        _option(InventoryMode.none, l10n.menuInventoryModeNone, _noneHint(l10n)),
        _option(
          InventoryMode.direct,
          l10n.menuInventoryModeDirect,
          _directHint(l10n),
        ),
        _option(
          InventoryMode.recipe,
          l10n.menuInventoryModeRecipe,
          _recipeHint(l10n),
        ),
        if (!AccessPolicy.canMenu(
          session,
          creating ? 'MENU_CREATE' : 'MENU_UPDATE',
        ))
          Text(l10n.menuUpdatePermissionRequired),
        if (errorText != null)
          Text(errorText!, style: TextStyle(color: theme.colorScheme.error)),
      ],
    );
  }
}
