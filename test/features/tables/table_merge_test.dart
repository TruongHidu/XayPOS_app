import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/app/providers.dart';
import 'package:pos_saas_app/app/theme/app_theme.dart';
import 'package:pos_saas_app/core/auth/app_session.dart';
import 'package:pos_saas_app/core/l10n/app_l10n.dart';
import 'package:pos_saas_app/core/result/result.dart';
import 'package:pos_saas_app/features/auth/domain/entities/login_credentials.dart';
import 'package:pos_saas_app/features/order/presentation/screens/order_service_context_screen.dart';
import 'package:pos_saas_app/features/tables/data/dto/table_dto.dart';
import 'package:pos_saas_app/features/tables/domain/entities/table_entities.dart';
import 'package:pos_saas_app/features/tables/domain/entities/table_inputs.dart';
import 'package:pos_saas_app/features/tables/presentation/controllers/table_events.dart';
import 'package:pos_saas_app/features/tables/presentation/widgets/table_merge_dialog.dart';
import 'package:pos_saas_app/features/tables/presentation/widgets/table_session_form.dart';

import '../../helpers/auth_fakes.dart';
import 'controller_factory.dart';
import 'table_fakes.dart';

const _mergePermissions = {...tablePermissions, 'TABLE_MERGE'};

Map<String, dynamic> _mergedSessionJson({
  int version = 1,
  List<Map<String, dynamic>>? tables,
  String? displayTableLabel,
  String tableId = 't1',
  String tableCode = 'B01',
  String tableName = 'Bàn 01',
}) {
  final list =
      tables ??
      [
        {
          'tableId': 't1',
          'code': 'B01',
          'name': 'Bàn 01',
          'primary': true,
          'attachedAt': '2026-12-21T10:00:00Z',
        },
        {
          'tableId': 't2',
          'code': 'B02',
          'name': 'Bàn 02',
          'primary': false,
          'attachedAt': '2026-12-21T10:05:00Z',
        },
      ];
  return {
    ...sessionJson(
      id: 's1',
      version: version,
      tableId: tableId,
      tableCode: tableCode,
      tableName: tableName,
    ),
    'tables': list,
    'displayTableLabel':
        displayTableLabel ?? list.map((e) => e['code']).join(' + '),
  };
}

Future<ProviderContainer> _pumpMerge(
  WidgetTester tester,
  TableServer s, {
  required Widget child,
  Set<String> permissions = _mergePermissions,
  double textScale = 1.0,
}) async {
  final auth = makeController(
    authRepository: FakeAuthRepository()
      ..loginResult = Success(makeAuthSession(permissions: permissions)),
    entitlementRepository: FakeEntitlementRepository()
      ..result = Success(makeEntitlement(features: {'TABLE_MANAGEMENT'})),
  );
  await auth.login(
    const LoginCredentials(email: 'a@b.com', password: 'password'),
  );
  final container = ProviderContainer(
    overrides: [
      authControllerProvider.overrideWith((ref) => auth),
      restaurantTableRepositoryProvider.overrideWithValue(s.tables),
      tableAreaRepositoryProvider.overrideWithValue(s.areas),
      tableSessionRepositoryProvider.overrideWithValue(s.sessions),
    ],
  );
  addTearDown(container.dispose);
  addTearDown(s.close);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('vi'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, w) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: w!,
        ),
        home: Scaffold(body: child),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

AppSession _session() => makeAppSession(
  permissions: _mergePermissions,
  features: {'TABLE_MANAGEMENT'},
);

void main() {
  group('Multi-table Session API & controller contracts', () {
    test('openMulti posts exact contract to /api/v1/table-sessions', () async {
      final server = TableServer();
      addTearDown(server.close);
      server.respond = (r) async => Response(
        requestOptions: r,
        statusCode: 201,
        data: _mergedSessionJson(),
      );
      final events = TableEvents();
      final c = sessionsController(
        server,
        _session,
        events,
      );
      addTearDown(c.dispose);
      final primary = TableDto.restaurantTable(tableJson(id: 't1', code: 'B01'));

      final res = await c.openMulti(
        primary,
        const OpenMultiTableSessionInput(
          tableIds: ['t1', 't2'],
          guestCount: 8,
          note: 'Nhóm 8 khách',
        ),
      );

      expect(res, isA<Success<TableSession>>());
      final session = (res as Success<TableSession>).value;
      expect(session.tables, hasLength(2));
      expect(session.displayTableLabel, 'B01 + B02');
      final req = server.requests.single;
      expect(req.method, 'POST');
      expect(req.path, '/api/v1/table-sessions');
      expect(req.data, {
        'tableIds': ['t1', 't2'],
        'guestCount': 8,
        'note': 'Nhóm 8 khách',
      });
      expect(events.change?.kind, TableChangeKind.refresh);
      expect(events.change?.relatedTableIds, containsAll(['t1', 't2']));
    });

    test('attachTables validates max 10 tables and posts exact contract', () async {
      final server = TableServer();
      addTearDown(server.close);
      server.respond = (r) async => Response(
        requestOptions: r,
        statusCode: 200,
        data: _mergedSessionJson(
          version: 2,
          tables: [
            {
              'tableId': 't1',
              'code': 'B01',
              'name': 'Bàn 01',
              'primary': true,
              'attachedAt': '2026-12-21T10:00:00Z',
            },
            {
              'tableId': 't2',
              'code': 'B02',
              'name': 'Bàn 02',
              'primary': false,
              'attachedAt': '2026-12-21T10:05:00Z',
            },
            {
              'tableId': 't3',
              'code': 'B03',
              'name': 'Bàn 03',
              'primary': false,
              'attachedAt': '2026-12-21T10:10:00Z',
            },
          ],
        ),
      );
      final events = TableEvents();
      final c = sessionsController(server, _session, events);
      addTearDown(c.dispose);
      final baseline = TableDto.tableSession(_mergedSessionJson(version: 1));

      // Exceeding 10 tables fails client-side without hitting API.
      final tooMany = await c.attachTables(baseline, [
        for (var i = 3; i <= 11; i++) 't$i',
      ]);
      expect(tooMany, isA<Error<TableSession>>());
      expect(
        (tooMany as Error<TableSession>).failure.code,
        'TABLE_SESSION_MAX_TABLES_EXCEEDED',
      );
      expect(server.requests, isEmpty);

      final res = await c.attachTables(baseline, ['t3']);
      expect(res, isA<Success<TableSession>>());
      final req = server.requests.single;
      expect(req.method, 'POST');
      expect(req.path, '/api/v1/table-sessions/s1/tables');
      expect(req.data, {
        'tableIds': ['t3'],
        'expectedVersion': 1,
      });
    });

    test('detachTable blocks last table and posts exact contract', () async {
      final server = TableServer();
      addTearDown(server.close);
      server.respond = (r) async => Response(
        requestOptions: r,
        statusCode: 200,
        data: _mergedSessionJson(
          version: 2,
          tableId: 't2',
          tableCode: 'B02',
          tableName: 'Bàn 02',
          tables: [
            {
              'tableId': 't2',
              'code': 'B02',
              'name': 'Bàn 02',
              'primary': true,
              'attachedAt': '2026-12-21T10:05:00Z',
            },
          ],
          displayTableLabel: 'B02',
        ),
      );
      final events = TableEvents();
      final c = sessionsController(server, _session, events);
      addTearDown(c.dispose);

      // Single-table session cannot detach last table.
      final single = TableDto.tableSession(
        _mergedSessionJson(
          version: 1,
          tables: [
            {
              'tableId': 't1',
              'code': 'B01',
              'name': 'Bàn 01',
              'primary': true,
              'attachedAt': '2026-12-21T10:00:00Z',
            },
          ],
          displayTableLabel: 'B01',
        ),
      );
      final blocked = await c.detachTable(single, 't1');
      expect(blocked, isA<Error<TableSession>>());
      expect(
        (blocked as Error<TableSession>).failure.code,
        'TABLE_SESSION_LAST_TABLE_CANNOT_DETACH',
      );
      expect(server.requests, isEmpty);

      // Detaching primary from 2-table session succeeds.
      final twoTables = TableDto.tableSession(_mergedSessionJson(version: 1));
      final res = await c.detachTable(twoTables, 't1', reason: 'Khách bớt người');
      expect(res, isA<Success<TableSession>>());
      expect((res as Success<TableSession>).value.tableCode, 'B02');
      final req = server.requests.single;
      expect(req.method, 'POST');
      expect(req.path, '/api/v1/table-sessions/s1/tables/t1/detach');
      expect(req.data, {'expectedVersion': 1, 'reason': 'Khách bớt người'});
    });
  });

  group('Multi-table UI flows', () {
    testWidgets('TableMergeDialog attaches, detaches primary, and handles 409', (
      tester,
    ) async {
      final server = TableServer();
      var currentSession = _mergedSessionJson(version: 1);
      var failNextWithConflict = false;
      server.respond = (r) async {
        if (r.method == 'GET' && r.path == '/api/v1/table-sessions/s1') {
          return Response(requestOptions: r, statusCode: 200, data: currentSession);
        }
        if (r.method == 'GET' && r.path == '/api/v1/tables') {
          return Response(
            requestOptions: r,
            statusCode: 200,
            data: pageJson([
              tableJson(id: 't3', code: 'B03', name: 'Bàn 03'),
              tableJson(id: 't4', code: 'B04', name: 'Bàn 04'),
            ]),
          );
        }
        if (r.method == 'POST' && r.path == '/api/v1/table-sessions/s1/tables') {
          if (failNextWithConflict) {
            throw DioException(
              requestOptions: r,
              type: DioExceptionType.badResponse,
              response: Response(
                requestOptions: r,
                statusCode: 409,
                data: {'code': 'CONCURRENT_TABLE_UPDATE', 'message': 'Conflict'},
              ),
            );
          }
          currentSession = _mergedSessionJson(
            version: 2,
            tables: [
              ...(currentSession['tables'] as List).cast<Map<String, dynamic>>(),
              {
                'tableId': 't3',
                'code': 'B03',
                'name': 'Bàn 03',
                'primary': false,
                'attachedAt': '2026-12-21T10:15:00Z',
              },
            ],
          );
          return Response(requestOptions: r, statusCode: 200, data: currentSession);
        }
        if (r.method == 'POST' &&
            r.path == '/api/v1/table-sessions/s1/tables/t1/detach') {
          currentSession = _mergedSessionJson(
            version: 3,
            tableId: 't2',
            tableCode: 'B02',
            tableName: 'Bàn 02',
            tables: [
              {
                'tableId': 't2',
                'code': 'B02',
                'name': 'Bàn 02',
                'primary': true,
                'attachedAt': '2026-12-21T10:05:00Z',
              },
              {
                'tableId': 't3',
                'code': 'B03',
                'name': 'Bàn 03',
                'primary': false,
                'attachedAt': '2026-12-21T10:15:00Z',
              },
            ],
          );
          return Response(requestOptions: r, statusCode: 200, data: currentSession);
        }
        return server.response(r);
      };

      await _pumpMerge(
        tester,
        server,
        child: const TableMergeDialog(sessionId: 's1', tableId: 't1'),
      );

      expect(find.text('B01 + B02'), findsOneWidget);
      expect(find.text('Bàn chính'), findsOneWidget);

      // Select free table B03 and attach.
      await tester.tap(find.byKey(const ValueKey('merge-free-table-t3')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ghép thêm bàn'));
      await tester.pumpAndSettle();

      expect(find.text('B01 + B02 + B03'), findsOneWidget);

      // Detach primary table B01 → shows warning note, promotes B02.
      await tester.tap(find.byKey(const ValueKey('detach-table-t1')));
      await tester.pumpAndSettle();
      expect(find.textContaining('bàn chính'), findsWidgets);
      await tester.enterText(
        find.byKey(const ValueKey('detach-table-reason')),
        'Khách về bớt',
      );
      await tester.tap(find.byKey(const ValueKey('confirm-detach-table')));
      await tester.pumpAndSettle();

      expect(find.text('B02 + B03'), findsOneWidget);

      // Conflict 409 displays reload banner.
      failNextWithConflict = true;
      await tester.tap(find.byKey(const ValueKey('merge-free-table-t4')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ghép thêm bàn'));
      await tester.pumpAndSettle();
      expect(find.text('Tải lại dữ liệu'), findsOneWidget);
    });

    testWidgets('TableSessionForm opens multi-table session when extra selected', (
      tester,
    ) async {
      final server = TableServer();
      server.respond = (r) async {
        if (r.method == 'GET' && r.path == '/api/v1/tables') {
          return Response(
            requestOptions: r,
            statusCode: 200,
            data: pageJson([
              tableJson(id: 't1', code: 'B01', name: 'Bàn 01'),
              tableJson(id: 't2', code: 'B02', name: 'Bàn 02'),
            ]),
          );
        }
        if (r.method == 'POST' && r.path == '/api/v1/table-sessions') {
          return Response(
            requestOptions: r,
            statusCode: 201,
            data: _mergedSessionJson(),
          );
        }
        return server.response(r);
      };

      final primary = TableDto.restaurantTable(
        tableJson(id: 't1', code: 'B01', name: 'Bàn 01'),
      );
      await _pumpMerge(
        tester,
        server,
        child: TableSessionForm(table: primary),
      );

      expect(find.byKey(const ValueKey('open-extra-table-t2')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('open-extra-table-t2')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Lưu'));
      await tester.pumpAndSettle();

      final post = server.requests.lastWhere((r) => r.method == 'POST');
      expect(post.path, '/api/v1/table-sessions');
      expect((post.data as Map)['tableIds'], ['t1', 't2']);
    });

    testWidgets(
      'TableMergeDialog & merged OrderContextCard fit 320px at 200% text scale',
      (tester) async {
        tester.view.physicalSize = const Size(320, 760);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final server = TableServer();
        server.respond = (r) async {
          if (r.method == 'GET' && r.path == '/api/v1/table-sessions/s1') {
            return Response(
              requestOptions: r,
              statusCode: 200,
              data: _mergedSessionJson(),
            );
          }
          if (r.method == 'GET' && r.path == '/api/v1/tables') {
            return Response(
              requestOptions: r,
              statusCode: 200,
              data: pageJson([
                tableJson(id: 't3', code: 'B03', name: 'Bàn 03'),
              ]),
            );
          }
          return server.response(r);
        };

        await _pumpMerge(
          tester,
          server,
          textScale: 2.0,
          child: const TableMergeDialog(sessionId: 's1', tableId: 't1'),
        );
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            locale: const Locale('vi'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, w) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(2.0)),
              child: w!,
            ),
            home: Scaffold(
              body: SizedBox(
                width: 300,
                height: 440,
                child: OrderContextCard(
                  name: 'Bàn 02',
                  code: 'B02',
                  hasOrder: true,
                  guests: 8,
                  seatedSince: DateTime.now().subtract(
                    const Duration(minutes: 25),
                  ),
                  mergedLabel: 'B01 + B02',
                  isPrimaryTable: false,
                  subtitle: 'Đang sử dụng',
                  amount: '450.000 VND',
                  onTap: () {},
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('B01 + B02 · Ghép chung'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
