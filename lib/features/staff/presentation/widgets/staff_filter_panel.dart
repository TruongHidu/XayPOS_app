import 'package:flutter/material.dart';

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
  Widget build(BuildContext context) => FilterPanelButton(
    listenable: controller,
    title: 'Bộ lọc và sắp xếp',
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
          decoration: _decoration('Vai trò'),
          items: [
            const DropdownMenuItem(value: '', child: Text('Tất cả vai trò')),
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
          decoration: _decoration('Trạng thái'),
          items: const [
            DropdownMenuItem(value: '', child: Text('Tất cả trạng thái')),
            DropdownMenuItem(value: 'true', child: Text('Hoạt động')),
            DropdownMenuItem(value: 'false', child: Text('Đã vô hiệu hóa')),
          ],
          onChanged: (v) =>
              controller.setStatusFilter(v == '' ? null : v == 'true'),
        ),
        DropdownButtonFormField<String>(
          key: ValueKey(('staff-sort', state.sortBy)),
          value: state.sortBy,
          isExpanded: true,
          decoration: _decoration('Sắp xếp theo'),
          items: const [
            DropdownMenuItem(value: 'createdAt', child: Text('Ngày tạo')),
            DropdownMenuItem(value: 'name', child: Text('Tên')),
            DropdownMenuItem(value: 'email', child: Text('Email')),
            DropdownMenuItem(
              value: 'lastLoginAt',
              child: Text('Đăng nhập cuối'),
            ),
          ],
          onChanged: (v) => controller.setSorting(v!, state.direction),
        ),
        DropdownButtonFormField<String>(
          key: ValueKey(('staff-direction', state.direction)),
          value: state.direction,
          isExpanded: true,
          decoration: _decoration('Thứ tự'),
          items: const [
            DropdownMenuItem(value: 'asc', child: Text('Tăng dần')),
            DropdownMenuItem(value: 'desc', child: Text('Giảm dần')),
          ],
          onChanged: (v) => controller.setSorting(state.sortBy, v!),
        ),
      ];
    },
  );

  static InputDecoration _decoration(String label) =>
      InputDecoration(labelText: label, border: const OutlineInputBorder());
}
