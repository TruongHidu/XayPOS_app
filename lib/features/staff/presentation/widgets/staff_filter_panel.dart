import 'package:flutter/material.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/filter_panel_button.dart';
import '../controllers/staff_list_controller.dart';

/// The filter button beside the staff search: role, status and sorting in
/// a panel, instead of a section that pushes the list down when opened.
class StaffFilterButton extends StatelessWidget {
  const StaffFilterButton({super.key, required this.controller});

  final StaffListController controller;

  static int activeCount(StaffListState state) =>
      [state.selectedRoleCode, state.selectedActive].nonNulls.length;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FilterPanelButton(
      listenable: controller,
      title: l10n.staffFilterTitle,
      onRefresh: controller.loadInitial,
      activeCount: () => activeCount(controller.state),
      onClear: () {
        controller.setRoleFilter(null);
        controller.setStatusFilter(null);
      },
      filters: () {
        final state = controller.state;
        return [
          DropdownButtonFormField<String>(
            key: ValueKey(('staff-role', state.selectedRoleCode)),
            value: state.selectedRoleCode ?? '',
            isExpanded: true,
            decoration: _decoration(l10n.staffRoleLabel),
            items: [
              DropdownMenuItem(value: '', child: Text(l10n.staffAllRoles)),
              if (state.selectedRoleCode != null &&
                  !state.roles.any((r) => r.code == state.selectedRoleCode))
                DropdownMenuItem(
                  value: state.selectedRoleCode,
                  child: Text(state.selectedRoleCode!),
                ),
              ...state.roles.map(
                (r) => DropdownMenuItem(value: r.code, child: Text(r.name)),
              ),
            ],
            onChanged: (v) => controller.setRoleFilter(v == '' ? null : v),
          ),
          DropdownButtonFormField<String>(
            key: ValueKey(('staff-status', state.selectedActive)),
            value: state.selectedActive?.toString() ?? '',
            isExpanded: true,
            decoration: _decoration(l10n.staffStatusLabel),
            items: [
              DropdownMenuItem(value: '', child: Text(l10n.staffAllStatuses)),
              DropdownMenuItem(
                value: 'true',
                child: Text(l10n.staffStatusActive),
              ),
              DropdownMenuItem(
                value: 'false',
                child: Text(l10n.staffStatusDisabled),
              ),
            ],
            onChanged: (v) =>
                controller.setStatusFilter(v == '' ? null : v == 'true'),
          ),
          DropdownButtonFormField<String>(
            key: ValueKey(('staff-sort', state.sortBy)),
            value: state.sortBy,
            isExpanded: true,
            decoration: _decoration(l10n.commonSortBy),
            items: [
              DropdownMenuItem(
                value: 'createdAt',
                child: Text(l10n.staffCreatedAtLabel),
              ),
              DropdownMenuItem(value: 'name', child: Text(l10n.staffSortName)),
              DropdownMenuItem(
                value: 'email',
                child: Text(l10n.authEmailLabel),
              ),
              DropdownMenuItem(
                value: 'lastLoginAt',
                child: Text(l10n.staffLastLoginLabel),
              ),
            ],
            onChanged: (v) => controller.setSorting(v!, state.direction),
          ),
          DropdownButtonFormField<String>(
            key: ValueKey(('staff-direction', state.direction)),
            value: state.direction,
            isExpanded: true,
            decoration: _decoration(l10n.commonOrder),
            items: [
              DropdownMenuItem(value: 'asc', child: Text(l10n.commonAscending)),
              DropdownMenuItem(
                value: 'desc',
                child: Text(l10n.commonDescending),
              ),
            ],
            onChanged: (v) => controller.setSorting(state.sortBy, v!),
          ),
        ];
      },
    );
  }

  static InputDecoration _decoration(String label) =>
      InputDecoration(labelText: label, border: const OutlineInputBorder());
}
