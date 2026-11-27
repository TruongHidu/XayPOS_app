import 'package:flutter_test/flutter_test.dart';
import 'package:pos_saas_app/features/qr_order/data/dto/qr_request_dto.dart';
import 'package:pos_saas_app/features/qr_order/domain/entities/qr_approval_selection.dart';
import 'package:pos_saas_app/features/qr_order/domain/entities/qr_request.dart';

import '../order/order_fakes.dart' show itemId;
import 'qr_fakes.dart';

QrQuote _quote({Map<String, String> unavailable = const {}}) =>
    QrRequestDto.review(
      qrReviewJson(
        request: qrJson(twoLines: true),
        unavailable: unavailable,
        allowed: unavailable.length < 2,
      ),
    ).quote!;

void main() {
  test('every dish still for sale starts taken', () {
    final selection = QrApprovalSelection.fromQuote(_quote());
    expect(selection.acceptedCount, 2);
    expect(selection.isPartial, false);
    expect(selection.acceptedMinorUnits, 11000000);
    expect(selection.excludedItems, isEmpty);
    expect(selection.isValid, true);
  });

  test('a dish no longer for sale is left out and locked', () {
    final selection = QrApprovalSelection.fromQuote(
      _quote(unavailable: {'ql2': 'ITEM_OUT_OF_STOCK'}),
    );
    expect(selection.isAccepted('ql2'), false);
    expect(selection.isLocked('ql2'), true);
    expect(selection.setAccepted('ql2', true).isAccepted('ql2'), false);
    expect(selection.acceptAllAvailable().isAccepted('ql2'), false);
    expect(selection.acceptedMinorUnits, 10000000);
    expect(selection.excludedItems.single.requestItemId, 'ql2');
    expect(
      selection.excludedItems.single.reason,
      QrApprovalSelection.defaultReason,
    );
  });

  test('leaving out a dish needs a reason of 1 to 500 characters', () {
    var selection = QrApprovalSelection.fromQuote(
      _quote(),
    ).setAccepted('ql1', false);
    expect(selection.isPartial, true);
    expect(selection.reasonError('ql1'), isNull);
    selection = selection.setReason('ql1', '   ');
    expect(selection.reasonError('ql1'), isNotNull);
    expect(selection.isValid, false);
    selection = selection.setReason('ql1', 'a' * 501);
    expect(selection.reasonError('ql1'), contains('500'));
    selection = selection.setReason('ql1', '  Bếp quá tải  ');
    expect(selection.isValid, true);
    expect(selection.excludedItems.single.reason, 'Bếp quá tải');
    // A taken dish needs no reason, whatever is typed.
    expect(
      selection.setAccepted('ql1', true).setReason('ql1', '').isValid,
      true,
    );
  });

  test('choices and reasons survive a fresh review', () {
    final before = QrApprovalSelection.fromQuote(
      _quote(),
    ).setAccepted('ql2', false).setReason('ql2', 'Hết đá');
    final after = QrApprovalSelection.fromQuote(
      _quote(),
      carry: before.choices,
    );
    expect(after.isAccepted('ql2'), false);
    expect(after.choiceOf('ql2').reason, 'Hết đá');
    expect(after.isAccepted('ql1'), true);
  });

  test('a stock refusal leaves out the dishes it named', () {
    final selection = QrApprovalSelection.fromQuote(
      _quote(),
    ).excludeItems({itemId});
    expect(selection.isAccepted('ql1'), false);
    expect(selection.isAccepted('ql2'), true);
    expect(
      selection.setAccepted('ql2', false).noneAccepted,
      true,
      reason: 'leaving out every dish means rejecting instead',
    );
  });
}
