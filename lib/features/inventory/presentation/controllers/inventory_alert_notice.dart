import '../../../../core/l10n/app_l10n.dart';

/// A short-lived display hint, never a substitute for an alert REST response.
class InventoryAlertNotice {
  InventoryAlertNotice({required Set<String> alertIds, this.hasMore = false})
    : alertIds = Set.unmodifiable(alertIds);

  final Set<String> alertIds;
  final bool hasMore;

  String? get singleAlertId =>
      !hasMore && alertIds.length == 1 ? alertIds.single : null;

  String get message {
    if (hasMore) return currentL10n.invAlertNoticeMany;
    if (alertIds.length == 1) return currentL10n.invAlertNoticeSingle;
    return currentL10n.invAlertNoticeCount(alertIds.length);
  }
}
