import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../domain/entities/menu_group.dart';
import '../providers/menu_providers.dart';
import 'menu_dialogs.dart';

class MenuGroupChoice {
  const MenuGroupChoice(this.group);
  final MenuItemGroupSummary? group;
}

class MenuGroupPicker extends ConsumerWidget {
  const MenuGroupPicker({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeOnly = true,
    this.permission = 'MENU_UPDATE',
    this.errorText,
  });
  final MenuItemGroupSummary? value;
  final ValueChanged<MenuItemGroupSummary?> onChanged;
  final bool activeOnly;
  final String permission;
  final String? errorText;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return OutlinedButton(
      onPressed: () async {
        final choice = await showMenuDialog<MenuGroupChoice>(
          context,
          ref,
          permission: permission,
          child: _GroupSelector(activeOnly: activeOnly, current: value),
        );
        if (choice != null && context.mounted) onChanged(choice.group);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            const Icon(Icons.folder_outlined),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value == null
                        ? (activeOnly ? l10n.menuUngrouped : l10n.menuAllGroups)
                        : value!.name,
                  ),
                  if (value != null && !value!.active)
                    Text(l10n.menuGroupInactiveWarning),
                  if (errorText != null)
                    Text(
                      errorText!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                ],
              ),
            ),
            const Icon(Icons.expand_more),
          ],
        ),
      ),
    );
  }
}

class _GroupSelector extends ConsumerWidget {
  const _GroupSelector({required this.activeOnly, required this.current});
  final bool activeOnly;
  final MenuItemGroupSummary? current;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final controller = ref.watch(menuGroupSelectorProvider(activeOnly));
    final state = controller.state;
    return ResponsiveDialog(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.menuSelectGroupTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            if (current != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  current!.active
                      ? l10n.menuCurrentGroupLine(current!.name)
                      : l10n.menuCurrentGroupInactiveLine(current!.name),
                ),
              ),
            TextFormField(
              key: ObjectKey(controller),
              initialValue: state.query.q,
              maxLength: 100,
              decoration: menuField(l10n.menuSearchGroupLabel),
              onChanged: controller.search,
            ),
            ListTile(
              leading: const Icon(Icons.folder_off_outlined),
              title: Text(
                activeOnly ? l10n.menuUngrouped : l10n.menuAllGroups,
              ),
              onTap: () =>
                  Navigator.of(context).pop(const MenuGroupChoice(null)),
            ),
            if (state.loading) const LinearProgressIndicator(),
            MenuFailurePanel(failure: state.failure, onReload: controller.load),
            if (state.hasLoaded && state.rows.isEmpty && state.failure == null)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(l10n.menuNoMatchingGroup),
              ),
            for (final group in state.rows)
              ListTile(
                leading: const Icon(Icons.folder_outlined),
                title: Text(group.name),
                subtitle: Text(
                  group.active ? l10n.menuGroupActive : l10n.menuGroupInactive,
                ),
                enabled: !state.loading && (!activeOnly || group.active),
                selected: current?.id == group.id,
                onTap: () => Navigator.of(context).pop(
                  MenuGroupChoice(
                    MenuItemGroupSummary(
                      id: group.id,
                      name: group.name,
                      active: group.active,
                    ),
                  ),
                ),
              ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l10n.menuPageSummary(
                    state.query.page + 1,
                    state.totalPages == 0 ? 1 : state.totalPages,
                  ),
                ),
                Wrap(
                  children: [
                    IconButton(
                      tooltip: l10n.menuGroupPrevPage,
                      onPressed: state.loading || state.query.page == 0
                          ? null
                          : () => controller.setPage(state.query.page - 1),
                      icon: const Icon(Icons.chevron_left),
                    ),
                    IconButton(
                      tooltip: l10n.menuGroupNextPage,
                      onPressed:
                          state.loading ||
                              state.query.page >= state.totalPages - 1
                          ? null
                          : () => controller.setPage(state.query.page + 1),
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.menuCloseGroupPicker),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
