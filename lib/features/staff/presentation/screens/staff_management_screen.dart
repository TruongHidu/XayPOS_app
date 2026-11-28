import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/ui/widgets/app_search_field.dart';
import '../../../../core/ui/widgets/filter_panel_button.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/endless_list_footer.dart';
import '../../domain/entities/staff_member.dart';
import '../widgets/create_staff_dialog.dart';
import '../widgets/staff_filter_panel.dart';
import '../widgets/staff_member_card.dart';
import '../widgets/edit_staff_dialog.dart';
import '../widgets/staff_permission_dialog.dart';
import '../widgets/toggle_status_dialog.dart';
import '../../../../app/theme/app_tokens.dart';

/// Shows [child] while the signed-in user may still do [permission], and
/// closes it when the scope or the permission goes away.
Future<void> _dialog(
  BuildContext context,
  AppSession session,
  String permission,
  Widget child, {
  StaffMember? target,
}) async {
  final result = await showDialog<Object?>(
    context: context,
    builder: (dialogContext) => Consumer(
      builder: (context, ref, _) {
        final current = ref.watch(currentSessionProvider);
        final allowed = target == null
            ? AccessPolicy.canStaff(current, permission)
            : AccessPolicy.canManageStaff(
                current,
                permission,
                target.id,
                target.role.code,
              );
        if (AccessPolicy.staffScope(current) !=
                AccessPolicy.staffScope(session) ||
            !allowed) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (dialogContext.mounted) Navigator.of(dialogContext).pop();
          });
          return const SizedBox.shrink();
        }
        return child;
      },
    ),
  );
  if (result == true && context.mounted) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Đã lưu thay đổi nhân viên.')));
  }
}

/// What the signed-in user may do to [staff]: 'edit', 'status',
/// 'permissions'. Owners, system admins, custom roles and one's own account
/// get none.
List<String> _staffActions(AppSession? session, StaffMember staff) => [
  for (final (action, permission) in const [
    ('edit', 'STAFF_UPDATE'),
    ('status', 'STAFF_DISABLE'),
    ('permissions', 'STAFF_PERMISSION_MANAGE'),
  ])
    if (AccessPolicy.canManageStaff(
      session,
      permission,
      staff.id,
      staff.role.code,
    ))
      action,
];

/// Why a manager sees no actions on [staff], or null when there is nothing
/// to explain (they have actions, or cannot manage anyone anyway).
String? _protectedReason(AppSession? session, StaffMember staff) {
  if (session == null) return null;
  final manages = const [
    'STAFF_UPDATE',
    'STAFF_DISABLE',
    'STAFF_PERMISSION_MANAGE',
  ].any((p) => AccessPolicy.canStaff(session, p));
  if (!manages || _staffActions(session, staff).isNotEmpty) return null;
  if (staff.id == session.authenticatedUser.id) {
    return 'Tài khoản của bạn: không tự đổi vai trò, trạng thái hay quyền.';
  }
  return switch (staff.role.code) {
    'OWNER' => 'Chủ nhà hàng: tài khoản được bảo vệ.',
    'SUPER_ADMIN' => 'Quản trị hệ thống: tài khoản được bảo vệ.',
    'MANAGER' => 'Chỉ chủ nhà hàng mới quản lý được tài khoản quản lý.',
    'WAITER' ||
    'KITCHEN' ||
    'CASHIER' => 'Bạn chưa được cấp quyền thao tác với tài khoản này.',
    _ => 'Vai trò tùy chỉnh: không chỉnh sửa tại đây.',
  };
}

Future<void> _open(
  BuildContext context,
  WidgetRef ref,
  StaffMember row,
  String action,
) async {
  final controller = ref.read(staffListControllerProvider);
  final session = ref.read(authControllerProvider).state.session;
  final staff = await controller.detail(row.id);
  if (!context.mounted ||
      AccessPolicy.staffScope(session) !=
          AccessPolicy.staffScope(
            ref.read(authControllerProvider).state.session,
          )) {
    return;
  }
  if (staff == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          controller.lastFailure?.message ??
              'Không thể tải chi tiết nhân viên.',
        ),
      ),
    );
    return;
  }
  final permission = switch (action) {
    'edit' => 'STAFF_UPDATE',
    'status' => 'STAFF_DISABLE',
    'permissions' => 'STAFF_PERMISSION_MANAGE',
    _ => 'STAFF_VIEW',
  };
  if (action != 'detail' &&
      !AccessPolicy.canManageStaff(
        session,
        permission,
        staff.id,
        staff.role.code,
      )) {
    return;
  }
  final child = switch (action) {
    'edit' => EditStaffDialog(
      staff: staff,
      roles: controller.state.roles,
      fieldErrors: () => controller.lastFailure?.fieldErrors ?? {},
      onSubmit: controller.editStaff,
    ),
    'status' => ToggleStatusDialog(
      staff: staff,
      fieldErrors: () => controller.lastFailure?.fieldErrors ?? {},
      onSubmit: controller.toggleStatus,
    ),
    'permissions' => StaffPermissionDialog(staff: staff),
    _ => _StaffDetails(
      staff: staff,
      actions: _staffActions(session, staff),
      rolesReady: controller.state.roles.isNotEmpty,
      // The details close first, so the next form is the only dialog.
      onAction: (next) => _open(context, ref, staff, next),
    ),
  };
  await _dialog(
    context,
    session!,
    permission,
    child,
    target: action == 'detail' ? null : staff,
  );
}

/// Refreshes the staff list from the app bar.
class StaffRefreshAction extends ConsumerWidget {
  const StaffRefreshAction({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!AccessPolicy.canStaff(
      ref.watch(currentSessionProvider),
      'STAFF_VIEW',
    )) {
      return const SizedBox.shrink();
    }
    final loading = ref.watch(
      staffListControllerProvider.select((c) => c.state.isLoading),
    );
    return IconButton(
      tooltip: 'Làm mới',
      onPressed: loading
          ? null
          : () => ref.read(staffListControllerProvider).loadInitial(),
      icon: const Icon(Icons.refresh),
    );
  }
}

class StaffManagementScreen extends ConsumerStatefulWidget {
  const StaffManagementScreen({super.key});

  @override
  ConsumerState<StaffManagementScreen> createState() =>
      _StaffManagementScreenState();
}

class _StaffManagementScreenState extends ConsumerState<StaffManagementScreen> {
  late final _search = TextEditingController(
    text: ref.read(staffListControllerProvider).state.query,
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _clearAll() {
    final controller = ref.read(staffListControllerProvider);
    _search.clear();
    controller
      ..setRoleFilter(null)
      ..setStatusFilter(null)
      ..setSearchQuery('');
  }

  void _create(AppSession session) {
    final controller = ref.read(staffListControllerProvider);
    _dialog(
      context,
      session,
      'STAFF_CREATE',
      CreateStaffDialog(
        roles: controller.state.roles,
        fieldErrors: () => controller.lastFailure?.fieldErrors ?? {},
        onSubmit: controller.addStaff,
      ),
    );
  }

  Future<void> _showActions(
    AppSession session,
    StaffMember staff,
    List<String> actions,
  ) async {
    final rolesReady = ref
        .read(staffListControllerProvider)
        .state
        .roles
        .isNotEmpty;
    final action = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _StaffActionSheet(
        staff: staff,
        actions: actions,
        rolesReady: rolesReady,
      ),
    );
    if (action != null && mounted) await _open(context, ref, staff, action);
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canStaff(session, 'STAFF_VIEW')) {
      return const EmptyState(
        icon: Icons.lock_outline,
        message: 'Bạn không có quyền truy cập quản lý nhân viên.',
        hint: 'Chỉ chủ quán hoặc người được cấp quyền mới xem được màn này.',
      );
    }
    final controller = ref.watch(staffListControllerProvider);
    final state = controller.state;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // Roles feed the create form, so adding waits until they are loaded.
    final canAdd = !state.isRolesLoading && state.roles.isNotEmpty;
    final canCreate = AccessPolicy.canStaff(session, 'STAFF_CREATE');
    final filtered =
        state.query.isNotEmpty || StaffFilterButton.activeCount(state) > 0;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return Scaffold(
      floatingActionButton: canCreate
          ? FloatingActionButton(
              tooltip: 'Thêm nhân viên',
              backgroundColor: canAdd ? null : colors.surfaceContainerHighest,
              foregroundColor: canAdd ? null : colors.onSurfaceVariant,
              onPressed: canAdd ? () => _create(session!) : null,
              child: const Icon(Icons.add),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: controller.loadInitial,
        child: CustomScrollView(
          key: const PageStorageKey('staff-list'),
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Search and filters float back on a small scroll up.
            SliverFloatingHeader(
              child: ColoredBox(
                color: theme.scaffoldBackgroundColor,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.md,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  child: SearchFilterRow(
                    search: AppSearchField(
                      controller: _search,
                      hintText: 'Tìm tên, email hoặc số điện thoại',
                      onChanged: controller.setSearchQuery,
                    ),
                    filter: StaffFilterButton(controller: controller),
                  ),
                ),
              ),
            ),
            SliverPadding(
              // Room under the last row for the add button.
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.xs,
                AppSpacing.lg,
                88,
              ),
              sliver: SliverList.list(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 16,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          'Giới hạn nhân viên hoạt động: '
                          '${session!.maxStaff ?? "Không giới hạn"} '
                          '(không tính chủ nhà hàng).',
                          style: muted,
                        ),
                      ),
                    ],
                  ),
                  if (state.rolesError != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    _StaffNotice(
                      icon: Icons.error_outline_rounded,
                      message: state.rolesError!,
                      isError: true,
                      actionLabel: 'Tải lại vai trò',
                      onAction: controller.loadRoles,
                    ),
                  ],
                  if (state.errorMessage != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    _StaffNotice(
                      icon: Icons.error_outline_rounded,
                      message: state.errorMessage!,
                      isError: true,
                      actionLabel: 'Thử lại',
                      onAction: controller.loadInitial,
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Danh sách nhân viên',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text('${state.totalElements} kết quả', style: muted),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (state.isLoading)
                    const ListSkeleton(count: 4, height: 96, maxColumns: 1)
                  else if (state.staffList.isEmpty &&
                      state.errorMessage == null)
                    filtered
                        ? EmptyState(
                            icon: Icons.person_search_outlined,
                            message: state.query.isEmpty
                                ? 'Không có nhân viên phù hợp bộ lọc.'
                                : 'Không có nhân viên khớp “${state.query}”.',
                            hint: 'Thử từ khóa khác, hoặc xóa bộ lọc.',
                            action: OutlinedButton(
                              onPressed: _clearAll,
                              child: const Text('Xóa tìm kiếm và bộ lọc'),
                            ),
                          )
                        : EmptyState(
                            icon: Icons.group_outlined,
                            message: 'Chưa có nhân viên nào.',
                            hint:
                                'Thêm nhân viên để họ đăng nhập và làm việc theo vai trò.',
                            action: canCreate && canAdd
                                ? FilledButton.icon(
                                    onPressed: () => _create(session),
                                    icon: const Icon(Icons.add),
                                    label: const Text('Thêm nhân viên'),
                                  )
                                : null,
                          )
                  else if (state.staffList.isNotEmpty)
                    // One list instead of a tall card per person, so a phone
                    // shows several people at once.
                    Card(
                      margin: EdgeInsets.zero,
                      elevation: 0,
                      clipBehavior: Clip.antiAlias,
                      color: colors.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.mdAll,
                        side: BorderSide(color: colors.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          for (final (index, staff)
                              in state.staffList.indexed) ...[
                            if (index > 0) const Divider(height: 1),
                            _row(session, staff),
                          ],
                        ],
                      ),
                    ),
                  if (state.staffList.isNotEmpty)
                    EndlessListFooter(
                      hasMore: state.page < state.totalPages - 1,
                      failureMessage: controller.endless.failure?.message,
                      endLabel:
                          'Đã hiển thị tất cả ${state.totalElements} nhân viên',
                      onLoadMore: controller.loadMore,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(AppSession session, StaffMember staff) {
    final actions = _staffActions(session, staff);
    return StaffMemberCard(
      key: ValueKey('staff-card-${staff.id}'),
      staff: staff,
      onTap: () => _open(context, ref, staff, 'detail'),
      protectedReason: _protectedReason(session, staff),
      trailing: actions.isEmpty
          ? null
          : IconButton(
              tooltip: 'Thao tác cho ${staff.name}',
              onPressed: () => _showActions(session, staff, actions),
              icon: const Icon(Icons.more_vert),
            ),
    );
  }
}

/// The row's "⋮": the same commands as before, with disabling set apart in
/// red at the end so it is not tapped by mistake.
class _StaffActionSheet extends StatelessWidget {
  const _StaffActionSheet({
    required this.staff,
    required this.actions,
    required this.rolesReady,
  });
  final StaffMember staff;
  final List<String> actions;
  final bool rolesReady;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    void pick(String action) => Navigator.of(context).pop(action);
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      children: [
        ListTile(
          leading: StaffAvatar(name: staff.name, radius: 20),
          title: Text(
            staff.name,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text('${staff.role.name} · ${staff.email}'),
        ),
        const Divider(height: 1),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: const Text('Chi tiết'),
          onTap: () => pick('detail'),
        ),
        if (actions.contains('edit'))
          ListTile(
            enabled: rolesReady,
            leading: const Icon(Icons.edit_outlined),
            title: const Text('Sửa'),
            subtitle: rolesReady ? null : const Text('Đang chờ tải vai trò'),
            onTap: () => pick('edit'),
          ),
        if (actions.contains('permissions'))
          ListTile(
            leading: const Icon(Icons.admin_panel_settings_outlined),
            title: const Text('Phân quyền'),
            onTap: () => pick('permissions'),
          ),
        if (actions.contains('status')) ...[
          const Divider(),
          ListTile(
            leading: Icon(
              staff.active ? Icons.block_outlined : Icons.check_circle_outline,
              color: staff.active ? colors.error : colors.primary,
            ),
            title: Text(
              staff.active ? 'Vô hiệu hóa' : 'Kích hoạt lại',
              style: TextStyle(
                color: staff.active ? colors.error : colors.primary,
              ),
            ),
            onTap: () => pick('status'),
          ),
        ],
      ],
    );
  }
}

/// Details with the next step one tap away: Sửa and Phân quyền.
class _StaffDetails extends StatelessWidget {
  const _StaffDetails({
    required this.staff,
    required this.actions,
    required this.rolesReady,
    required this.onAction,
  });
  final StaffMember staff;
  final List<String> actions;
  final bool rolesReady;
  final ValueChanged<String> onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    void next(String action) {
      Navigator.of(context, rootNavigator: true).pop();
      onAction(action);
    }

    return ResponsiveDialog(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                StaffAvatar(name: staff.name, radius: 26),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        staff.name,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Thông tin nhân viên',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            StaffBadges(staff: staff),
            const SizedBox(height: AppSpacing.md),
            _InfoRow(label: 'Email', value: staff.email),
            _InfoRow(
              label: 'Số điện thoại',
              value: staff.phone?.trim().isNotEmpty == true
                  ? staff.phone!
                  : 'Chưa có số điện thoại',
            ),
            _InfoRow(
              label: 'Đăng nhập cuối',
              value: staffDate(staff.lastLoginAt),
            ),
            _InfoRow(label: 'Ngày tạo', value: staffDate(staff.createdAt)),
            _InfoRow(label: 'Cập nhật', value: staffDate(staff.updatedAt)),
            const SizedBox(height: AppSpacing.lg),
            OverflowBar(
              alignment: MainAxisAlignment.end,
              spacing: AppSpacing.sm,
              overflowAlignment: OverflowBarAlignment.end,
              overflowSpacing: AppSpacing.xs,
              children: [
                TextButton(
                  onPressed: () =>
                      Navigator.of(context, rootNavigator: true).pop(),
                  child: const Text('Đóng'),
                ),
                if (actions.contains('permissions'))
                  OutlinedButton.icon(
                    onPressed: () => next('permissions'),
                    icon: const Icon(Icons.admin_panel_settings_outlined),
                    label: const Text('Phân quyền'),
                  ),
                if (actions.contains('edit'))
                  FilledButton.icon(
                    onPressed: rolesReady ? () => next('edit') : null,
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Sửa'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm + 2),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: AppSpacing.md,
          runSpacing: 2,
          children: [
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StaffNotice extends StatelessWidget {
  const _StaffNotice({
    required this.icon,
    required this.message,
    this.isError = false,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final bool isError;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final foreground = isError
        ? colors.onErrorContainer
        : colors.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isError ? colors.errorContainer : colors.surface,
        borderRadius: AppRadius.mdAll,
        border: Border.all(
          color: isError ? colors.errorContainer : colors.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: foreground),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: foreground,
                  ),
                ),
              ),
            ],
          ),
          if (actionLabel != null)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                style: TextButton.styleFrom(foregroundColor: foreground),
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ),
        ],
      ),
    );
  }
}
