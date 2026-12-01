import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/providers.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../domain/entities/permission_catalog_item.dart';
import '../../domain/entities/staff_member.dart';
import '../controllers/staff_permission_controller.dart';
import 'staff_permission_labels.dart';
import '../../../../app/theme/app_tokens.dart';

/// One on/off switch per permission, starting from the staff member's role.
/// Grants and denies stay a controller detail so owners never see them.
class StaffPermissionDialog extends ConsumerStatefulWidget {
  const StaffPermissionDialog({super.key, required this.staff});
  final StaffMember staff;
  @override
  ConsumerState<StaffPermissionDialog> createState() =>
      _StaffPermissionDialogState();
}

class _StaffPermissionDialogState extends ConsumerState<StaffPermissionDialog> {
  String _search = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        ref.read(staffPermissionControllerProvider).load(widget.staff.id);
      }
    });
  }

  @override
  void didUpdateWidget(covariant StaffPermissionDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.staff.id != widget.staff.id) {
      Future.microtask(() {
        if (mounted) {
          ref.read(staffPermissionControllerProvider).load(widget.staff.id);
        }
      });
    }
  }

  Future<void> _close(bool dirty) async {
    final navigator = Navigator.of(context);
    if (!dirty) {
      navigator.pop();
      return;
    }
    final l10n = context.l10n;
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.staffPermDiscardTitle),
        content: Text(l10n.staffPermDiscardBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.staffPermKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.commonDiscardChanges),
          ),
        ],
      ),
    );
    if (discard == true && mounted) navigator.pop();
  }

  bool _matches(PermissionCatalogItem item, AppLocalizations l10n) {
    final query = _search.trim().toLowerCase();
    if (query.isEmpty) return true;
    return '${staffPermissionName(item, l10n)} ${item.description ?? ''}'
        .toLowerCase()
        .contains(query);
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(staffPermissionControllerProvider);
    final state = controller.state;
    final valid = state.config?.staffId == widget.staff.id;
    final dirty = valid && state.changedCodes.isNotEmpty;
    return Dialog(
      clipBehavior: Clip.antiAlias,
      backgroundColor: Theme.of(context).colorScheme.surface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.xlAll),
      child: SizedBox(
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height - 48,
        child: PopScope(
          canPop: !dirty && !state.isSaving,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && !state.isSaving) _close(dirty);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _header(context, controller, valid, dirty),
              const Divider(height: 1),
              Expanded(child: _content(context, controller, valid)),
              const Divider(height: 1),
              _footer(context, controller, valid, dirty),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(
    BuildContext context,
    StaffPermissionController controller,
    bool valid,
    bool dirty,
  ) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final state = controller.state;
    final name = widget.staff.name.trim();
    final role = widget.staff.role.name;
    final enabled = state.catalog
        .where((item) => controller.isEnabled(item.code))
        .length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: colors.primaryContainer,
            foregroundColor: colors.onPrimaryContainer,
            child: Text(name.isEmpty ? '?' : name[0].toUpperCase()),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  valid
                      ? l10n.staffPermHeaderCount(
                          role,
                          enabled,
                          state.catalog.length,
                        )
                      : role,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.commonClose,
            onPressed: state.isSaving ? null : () => _close(dirty),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    );
  }

  Widget _content(
    BuildContext context,
    StaffPermissionController controller,
    bool valid,
  ) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final state = controller.state;
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (!valid) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                state.errorMessage ?? l10n.staffPermLoadError,
                textAlign: TextAlign.center,
                style: TextStyle(color: theme.colorScheme.error),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => controller.load(widget.staff.id),
                child: Text(l10n.commonRetry),
              ),
            ],
          ),
        ),
      );
    }
    final colors = theme.colorScheme;
    final muted = colors.onSurfaceVariant;
    final searching = _search.trim().isNotEmpty;
    final groups = groupStaffPermissions(
      state.catalog.where((item) => _matches(item, l10n)),
      l10n,
    );
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Text(
          l10n.staffPermDefaultNotice(widget.staff.role.name),
          style: theme.textTheme.bodySmall?.copyWith(color: muted),
        ),
        const SizedBox(height: 10),
        TextField(
          key: const ValueKey('staff-permission-search'),
          onChanged: (value) => setState(() => _search = value),
          decoration: InputDecoration(
            hintText: l10n.staffPermSearchHint,
            prefixIcon: const Icon(Icons.search),
            isDense: true,
            filled: true,
            fillColor: colors.surfaceContainerHighest.withValues(alpha: 0.4),
            border: const OutlineInputBorder(
              borderRadius: AppRadius.mdAll,
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (groups.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32),
            child: Text(
              l10n.staffPermSearchEmpty,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: muted),
            ),
          ),
        ResponsiveColumns(
          minColumnWidth: 420,
          maxColumns: 2,
          spacing: 8,
          children: [
            for (final (index, group) in groups.indexed)
              _PermissionGroupCard(
                // The key re-applies initiallyExpanded when a search changes.
                key: ValueKey((group.label, searching)),
                group: group,
                controller: controller,
                expanded: searching || index == 0,
              ),
          ],
        ),
      ],
    );
  }

  Widget _footer(
    BuildContext context,
    StaffPermissionController controller,
    bool valid,
    bool dirty,
  ) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final state = controller.state;
    final count = state.changedCodes.length;
    final canEdit = valid && controller.canSave;
    final hasOverrides =
        state.localGrants.isNotEmpty || state.localDenies.isNotEmpty;
    final saveFailed = valid ? state.errorMessage : null;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (saveFailed != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  saveFailed,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.error,
                  ),
                ),
              )
            else if (dirty || state.successMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  dirty
                      ? l10n.staffPermUnsavedCount(count)
                      : state.successMessage!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: dirty
                        ? colors.primary
                        : context.tone(AppTone.success).foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                TextButton(
                  onPressed: canEdit && hasOverrides
                      ? controller.resetAllOverrides
                      : null,
                  child: Text(l10n.staffPermResetToRole),
                ),
                FilledButton(
                  onPressed: canEdit && dirty
                      ? () => controller.saveOverrides(widget.staff.id)
                      : null,
                  // Says how much will be saved.
                  child: Text(
                    state.isSaving
                        ? l10n.staffPermSaving
                        : dirty
                        ? l10n.staffPermSaveCount(count)
                        : l10n.staffSaveChangesBtn,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PermissionGroupCard extends StatelessWidget {
  const _PermissionGroupCard({
    super.key,
    required this.group,
    required this.controller,
    required this.expanded,
  });

  final StaffPermissionGroup group;
  final StaffPermissionController controller;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final codes = [for (final item in group.items) item.code];
    final enabled = codes.where(controller.isEnabled).length;
    final changeable = codes.where(controller.canToggle);
    final canAllOn = changeable.any((code) => !controller.isEnabled(code));
    final canAllOff = changeable.any(controller.isEnabled);
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: ExpansionTile(
        initiallyExpanded: expanded,
        shape: const Border(),
        collapsedShape: const Border(),
        leading: CircleAvatar(
          radius: 18,
          backgroundColor: colors.primaryContainer.withValues(alpha: 0.5),
          child: Icon(group.icon, size: 20, color: colors.primary),
        ),
        title: Text(
          group.label,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              enabled == codes.length
                  ? l10n.staffPermGroupAll(codes.length)
                  : enabled == 0
                  ? l10n.staffPermGroupNone(codes.length)
                  : l10n.staffPermGroupSome(enabled, codes.length),
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 6),
            // How much of the group is on, at a glance.
            ExcludeSemantics(
              child: ClipRRect(
                borderRadius: AppRadius.pillAll,
                child: LinearProgressIndicator(
                  value: codes.isEmpty ? 0 : enabled / codes.length,
                  minHeight: 4,
                  backgroundColor: colors.surfaceContainerHighest,
                ),
              ),
            ),
          ],
        ),
        childrenPadding: const EdgeInsets.only(bottom: 4),
        children: [
          if (codes.length > 1)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Wrap(
                alignment: WrapAlignment.end,
                spacing: 4,
                children: [
                  TextButton(
                    onPressed: canAllOn
                        ? () => controller.setGroupEnabled(codes, true)
                        : null,
                    child: Text(l10n.staffPermEnableGroup),
                  ),
                  TextButton(
                    onPressed: canAllOff
                        ? () => controller.setGroupEnabled(codes, false)
                        : null,
                    child: Text(l10n.staffPermDisableGroup),
                  ),
                ],
              ),
            ),
          for (final item in group.items)
            _PermissionTile(item: item, controller: controller),
        ],
      ),
    );
  }
}

class _PermissionTile extends StatelessWidget {
  const _PermissionTile({required this.item, required this.controller});

  final PermissionCatalogItem item;
  final StaffPermissionController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final enabled = controller.isEnabled(item.code);
    final inRole =
        controller.state.config?.rolePermissions.contains(item.code) ?? false;
    final canToggle = controller.canToggle(item.code);
    final unsaved = controller.state.changedCodes.contains(item.code);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final note = enabled == inRole
        ? null
        : enabled
        ? l10n.staffPermCustomGrant
        : l10n.staffPermCustomDeny;
    return SwitchListTile(
      key: ValueKey('staff-permission-${item.code}'),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      visualDensity: VisualDensity.compact,
      title: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: 2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            staffPermissionName(item, l10n),
            style: theme.textTheme.bodyMedium,
          ),
          if (unsaved)
            StatusBadge(label: l10n.staffPermUnsavedBadge, tone: AppTone.info),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item.description?.isNotEmpty == true)
            Text(item.description!, style: muted),
          if (note != null)
            Text(
              note,
              style: theme.textTheme.bodySmall?.copyWith(
                color: enabled
                    ? context.tone(AppTone.success).foreground
                    : colors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          if (!canToggle && controller.canSave)
            Text(l10n.staffPermCannotGrant, style: muted),
        ],
      ),
      value: enabled,
      onChanged: canToggle
          ? (value) => controller.setEnabled(item.code, value)
          : null,
    );
  }
}
