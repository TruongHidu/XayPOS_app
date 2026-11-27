import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/features/kitchen/data/dto/kitchen_dto.dart';
import 'package:pos_saas_app/features/kitchen/presentation/widgets/kitchen_cards.dart';
import 'kitchen_fakes.dart';
import 'kitchen_widget_test.dart' show pumpKitchen;

/// One dish still to cook (o1) and one ready dish (o2).
FakeKitchen _repo() => FakeKitchen()
  ..rows = [
    KitchenDto.item(kitchenJson()),
    KitchenDto.item(
      kitchenJson(
        orderId: 'o2',
        itemId: 'i2',
        status: 'READY',
        name: 'Coca',
        unit: 'lon',
        quantity: 3,
        table: 'Bàn 2',
      ),
    ),
  ];

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets(
    'phones pick the status from a sheet; search hides behind an icon',
    (tester) async {
      _size(tester, const Size(390, 800));
      await pumpKitchen(tester, _repo());
      expect(find.byType(TextField), findsNothing);
      expect(find.textContaining('Âm báo: Bật'), findsOneWidget);
      expect(find.byKey(const ValueKey('kitchen-item-o2/i2')), findsNothing);

      await tester.tap(find.byKey(const ValueKey('kitchen-filter-menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('kitchen-filter-all')));
      await tester.pumpAndSettle();
      // One tap applies the filter and closes the sheet.
      expect(find.byType(BottomSheet), findsNothing);
      expect(find.byKey(const ValueKey('kitchen-item-o2/i2')), findsOneWidget);

      await tester.tap(find.byTooltip('Tìm món, mã đơn, tên bàn'));
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('a landscape tablet keeps the dish summary in its own column', (
    tester,
  ) async {
    _size(tester, const Size(1280, 800));
    await pumpKitchen(tester, _repo());
    final summary = tester.getRect(find.byType(KitchenSummaryBar));
    final card = tester.getRect(
      find.byKey(const ValueKey('kitchen-item-o1/i1')),
    );
    expect(summary.left, greaterThan(card.right));
    expect(summary.width, lessThanOrEqualTo(296));
    // Large buttons for wet or gloved hands.
    expect(
      tester.getSize(find.byKey(const ValueKey('kitchen-action-o1/i1'))).height,
      greaterThanOrEqualTo(56),
    );
    expect(tester.takeException(), isNull);
  });
}
