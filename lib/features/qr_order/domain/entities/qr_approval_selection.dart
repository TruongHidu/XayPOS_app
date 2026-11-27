import 'qr_request.dart';

/// What staff decided for one line: take it, or leave it out with a reason
/// the guest will read.
class QrLineChoice {
  const QrLineChoice({required this.accepted, required this.reason});
  final bool accepted;
  final String reason;
}

/// The lines staff take when approving a QR request.
///
/// Lines no longer for sale are always left out and cannot be taken back.
/// Every line left out needs a reason the guest will read.
class QrApprovalSelection {
  QrApprovalSelection._(this.lines, Map<String, QrLineChoice> choices)
    : _choices = Map.unmodifiable(choices);

  /// Starts with every line still for sale taken. [carry] keeps what staff
  /// chose before the review was read again, for lines that are still there.
  factory QrApprovalSelection.fromQuote(
    QrQuote quote, {
    Map<String, QrLineChoice> carry = const {},
  }) {
    final choices = <String, QrLineChoice>{};
    for (final line in quote.lines) {
      final before = carry[line.requestItemId];
      choices[line.requestItemId] = QrLineChoice(
        accepted: line.available && (before?.accepted ?? true),
        reason: before?.reason ?? defaultReason,
      );
    }
    return QrApprovalSelection._(List.unmodifiable(quote.lines), choices);
  }

  static const defaultReason = 'Món đã hết';
  static const maxReasonLength = 500;

  /// Ready-made reasons staff can tap instead of typing.
  static const suggestedReasons = [
    'Món đã hết',
    'Bếp không kịp làm',
    'Tạm ngưng phục vụ món này',
  ];

  final List<QrQuoteLine> lines;
  final Map<String, QrLineChoice> _choices;

  /// For [QrApprovalSelection.fromQuote]'s `carry` after a reload.
  Map<String, QrLineChoice> get choices => _choices;

  QrLineChoice choiceOf(String requestItemId) =>
      _choices[requestItemId] ??
      const QrLineChoice(accepted: false, reason: defaultReason);

  bool isAccepted(String requestItemId) => choiceOf(requestItemId).accepted;

  /// A line no longer for sale cannot be taken.
  bool isLocked(String requestItemId) => !_line(requestItemId).available;

  QrQuoteLine _line(String requestItemId) =>
      lines.firstWhere((line) => line.requestItemId == requestItemId);

  QrApprovalSelection _with(String requestItemId, QrLineChoice choice) {
    if (!_choices.containsKey(requestItemId)) return this;
    return QrApprovalSelection._(lines, {..._choices, requestItemId: choice});
  }

  QrApprovalSelection setAccepted(String requestItemId, bool accepted) {
    if (isLocked(requestItemId) || isAccepted(requestItemId) == accepted) {
      return this;
    }
    return _with(
      requestItemId,
      QrLineChoice(accepted: accepted, reason: choiceOf(requestItemId).reason),
    );
  }

  QrApprovalSelection setReason(String requestItemId, String reason) => _with(
    requestItemId,
    QrLineChoice(accepted: isAccepted(requestItemId), reason: reason),
  );

  QrApprovalSelection acceptAllAvailable() {
    var next = this;
    for (final line in lines) {
      if (line.available) next = next.setAccepted(line.requestItemId, true);
    }
    return next;
  }

  /// Leaves out every line of the given menu items, e.g. the ones a stock
  /// refusal named.
  QrApprovalSelection excludeItems(Set<String> menuItemIds) {
    var next = this;
    for (final line in lines) {
      if (menuItemIds.contains(line.itemId)) {
        next = next.setAccepted(line.requestItemId, false);
      }
    }
    return next;
  }

  int get totalCount => lines.length;
  int get acceptedCount =>
      lines.where((line) => isAccepted(line.requestItemId)).length;
  bool get noneAccepted => acceptedCount == 0;
  bool get isPartial => !noneAccepted && acceptedCount < totalCount;

  /// Whether a line still for sale is left out, so taking them all back
  /// makes sense.
  bool get leavesOutAvailable =>
      lines.any((line) => line.available && !isAccepted(line.requestItemId));

  /// What the taken lines cost now, in hundredths (MenuPrice minor units).
  int get acceptedMinorUnits => lines
      .where((line) => isAccepted(line.requestItemId))
      .fold(0, (sum, line) => sum + (line.total?.minorUnits ?? 0));

  /// Null when the reason for a line left out may be sent.
  String? reasonError(String requestItemId) {
    if (isAccepted(requestItemId)) return null;
    final text = choiceOf(requestItemId).reason.trim();
    if (text.isEmpty) return 'Nhập lý do để báo khách.';
    if (text.length > maxReasonLength) {
      return 'Lý do tối đa $maxReasonLength ký tự.';
    }
    return null;
  }

  bool get isValid =>
      lines.every((line) => reasonError(line.requestItemId) == null);

  /// The lines left out, in request order, with trimmed reasons.
  List<QrExcludedItem> get excludedItems => [
    for (final line in lines)
      if (!isAccepted(line.requestItemId))
        QrExcludedItem(
          line.requestItemId,
          choiceOf(line.requestItemId).reason.trim(),
        ),
  ];
}
