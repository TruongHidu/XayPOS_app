import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/errors/failure.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/user_role.dart';
import 'package:pos_saas_app/features/staff/domain/entities/permission_catalog_item.dart';
import 'package:pos_saas_app/features/staff/domain/entities/staff_member.dart';
import 'package:pos_saas_app/features/staff/domain/entities/staff_role.dart';
import 'package:pos_saas_app/features/staff/presentation/screens/staff_management_screen.dart';
import 'package:pos_saas_app/features/staff/presentation/widgets/delete_staff_dialog.dart';
import 'package:pos_saas_app/features/staff/presentation/widgets/staff_permission_labels.dart';

import '../../helpers/auth_fakes.dart';
import 'staff_fakes.dart';

const _managerRole = StaffRole(id: 'r-mgr', code: 'MANAGER', name: 'Quản lý');
const _ownerRole = StaffRole(id: 'r-own', code: 'OWNER', name: 'Chủ nhà hàng');

StaffMember _staff({
  required String id,
  required String name,
  required StaffRole role,
}) => StaffMember(
  id: id,
  name: name,
  email: '$id@example.com',
  active: true,
  role: role,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

void main() {
  group('StaffListController.removeStaff', () {
    test('deletes staff with trimmed reason and reloads list', () async {
      final repo = FakeStaffRepository();
      final controller = listController(repo);
      addTearDown(controller.dispose);

      final error = await controller.removeStaff(
        staffId: 'staff-1',
        reason: '  Nghỉ việc  ',
      );
      expect(error, isNull);
      expect(repo.deletes, 1);
      expect(repo.deletedId, 'staff-1');
      expect(repo.deletedReason, 'Nghỉ việc');
      expect(repo.queries, isNotEmpty);
    });

    test('deletes staff without reason when blank', () async {
      final repo = FakeStaffRepository();
      final controller = listController(repo);
      addTearDown(controller.dispose);

      final error = await controller.removeStaff(
        staffId: 'staff-1',
        reason: '   ',
      );
      expect(error, isNull);
      expect(repo.deletedReason, isNull);
    });

    test('rejects reason longer than 500 characters on client', () async {
      final repo = FakeStaffRepository();
      final controller = listController(repo);
      addTearDown(controller.dispose);

      final error = await controller.removeStaff(
        staffId: 'staff-1',
        reason: 'a' * 501,
      );
      expect(error, isNotNull);
      expect(repo.deletes, 0);
    });

    test('blocks delete when lacking STAFF_DELETE or target is protected', () async {
      final repo = FakeStaffRepository();
      final noDelete = listController(
        repo,
        session: () => makeAppSession(
          role: UserRole.manager,
          permissions: const {'STAFF_VIEW'},
          features: const {'STAFF_MANAGEMENT'},
        ),
      );
      addTearDown(noDelete.dispose);
      expect(await noDelete.removeStaff(staffId: 'staff-1'), isNotNull);
      expect(repo.deletes, 0);

      final selfDelete = listController(repo);
      addTearDown(selfDelete.dispose);
      expect(await selfDelete.removeStaff(staffId: 'user-1'), isNotNull);
      expect(repo.deletes, 0);
    });

    test('reloads list when server responds 404 USER_NOT_FOUND', () async {
      final repo = FakeStaffRepository()
        ..deleteResult = const Error(
          Failure(
            type: FailureType.notFound,
            code: 'USER_NOT_FOUND',
            message: 'Không tìm thấy thông tin nhân viên.',
          ),
        );
      final controller = listController(repo);
      addTearDown(controller.dispose);

      final error = await controller.removeStaff(staffId: 'staff-404');
      expect(error, 'Không tìm thấy thông tin nhân viên.');
      expect(repo.queries, isNotEmpty);
    });
  });

  test('permission label maps STAFF_DELETE to Vietnamese', () {
    expect(
      staffPermissionName(
        const PermissionCatalogItem(
          code: 'STAFF_DELETE',
          module: 'STAFF',
          name: 'Delete staff',
        ),
      ),
      'Xóa vĩnh viễn nhân viên',
    );
  });

  group('StaffManagementScreen & DeleteStaffDialog UI', () {
    Future<FakeStaffRepository> pumpStaffScreen(
      WidgetTester tester, {
      required UserRole actorRole,
      required Set<String> permissions,
      required List<StaffMember> rows,
    }) async {
      final repo = _DetailStaffRepository(rows);
      final authRepo = FakeAuthRepository()
        ..restoreResult = Success(
          makeAuthSession(role: actorRole, permissions: permissions),
        );
      final entitlementRepo = FakeEntitlementRepository()
        ..result = Success(makeEntitlement(features: staffFeatures));
      final auth = makeController(
        authRepository: authRepo,
        entitlementRepository: entitlementRepo,
      );
      await auth.restore();
      await tester.pumpWidget(
        ProviderScope(
          key: ValueKey((actorRole, permissions.length)),
          overrides: [
            authControllerProvider.overrideWith((_) => auth),
            staffRepositoryProvider.overrideWithValue(repo),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            home: const StaffManagementScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return repo;
    }

    testWidgets(
      'OWNER sees delete action for waiter/manager, hides for self and OWNER; confirms deletion',
      (tester) async {
        final waiter = _staff(id: 'w-1', name: 'Trần Phục Vụ', role: waiterRole);
        final owner = _staff(id: 'o-2', name: 'Chủ Khác', role: _ownerRole);
        final self = _staff(id: 'user-1', name: 'Tôi Là Chủ', role: _ownerRole);
        final repo = await pumpStaffScreen(
          tester,
          actorRole: UserRole.owner,
          permissions: staffPermissions,
          rows: [waiter, owner, self],
        );

        // Protected accounts have no trailing overflow button.
        expect(find.byTooltip('Thao tác cho Chủ Khác'), findsNothing);
        expect(find.byTooltip('Thao tác cho Tôi Là Chủ'), findsNothing);
        expect(find.byTooltip('Thao tác cho Trần Phục Vụ'), findsOneWidget);

        // Open action sheet -> Xóa vĩnh viễn -> confirm without reason.
        await tester.tap(find.byTooltip('Thao tác cho Trần Phục Vụ'));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('staff-action-delete')), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('staff-action-delete')));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('delete-staff-warning')), findsOneWidget);

        await tester.enterText(
          find.byKey(const ValueKey('delete-staff-reason-field')),
          'Nghỉ việc',
        );
        await tester.tap(
          find.byKey(const ValueKey('delete-staff-confirm-button')),
        );
        await tester.pumpAndSettle();

        expect(repo.deletes, 1);
        expect(repo.deletedId, 'w-1');
        expect(repo.deletedReason, 'Nghỉ việc');
        expect(
          find.text('Đã xóa vĩnh viễn nhân viên "Trần Phục Vụ".'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'MANAGER with STAFF_DELETE can delete waiter but not another MANAGER',
      (tester) async {
        final waiter = _staff(id: 'w-1', name: 'Phục Vụ A', role: waiterRole);
        final otherManager = _staff(
          id: 'm-2',
          name: 'Quản Lý B',
          role: _managerRole,
        );
        await pumpStaffScreen(
          tester,
          actorRole: UserRole.manager,
          permissions: const {'STAFF_VIEW', 'STAFF_DELETE'},
          rows: [waiter, otherManager],
        );

        expect(find.byTooltip('Thao tác cho Quản Lý B'), findsNothing);
        await tester.tap(find.byTooltip('Thao tác cho Phục Vụ A'));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('staff-action-delete')), findsOneWidget);
      },
    );

    testWidgets('DeleteStaffDialog fits 320px at 200% text scale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2.0)),
            child: child!,
          ),
          home: Scaffold(
            body: DeleteStaffDialog(
              staff: _staff(id: 'w-1', name: 'Nguyễn Văn A', role: waiterRole),
              onSubmit: ({required staffId, reason}) async => null,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('delete-staff-warning')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

class _DetailStaffRepository extends FakeStaffRepository {
  _DetailStaffRepository(List<StaffMember> rows) {
    content = rows;
  }

  @override
  Future<Result<StaffMember>> getStaffDetail(String id) async {
    final found = content?.where((s) => s.id == id).firstOrNull;
    return Success(found ?? member(id));
  }
}
