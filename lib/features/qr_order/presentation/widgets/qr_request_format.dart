import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/qr_request.dart';

String shortQrId(String? id) =>
    id == null ? '—' : id.substring(0, id.length.clamp(0, 8));

String qrRequestTime(DateTime value) {
  final local = value.toLocal();
  return '${local.day.toString().padLeft(2, '0')}/${local.month.toString().padLeft(2, '0')} '
      '${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
}

String qrRequestStatusLabel(AppLocalizations l10n, QrRequestStatus status) =>
    switch (status) {
      QrRequestStatus.pending => l10n.qrStatusPending,
      QrRequestStatus.approved => l10n.qrStatusApproved,
      QrRequestStatus.rejected => l10n.qrStatusRejected,
      QrRequestStatus.cancelled => l10n.qrStatusCancelled,
    };

String qrUnavailableLocalizedLabel(AppLocalizations l10n, String? code) =>
    switch (code) {
      'ITEM_OUT_OF_STOCK' => l10n.orderItemStatusOutOfStock,
      'ITEM_NOT_SELLABLE' => l10n.orderItemStatusInactive,
      'MENU_ITEM_NOT_FOUND' => l10n.qrUnavailNotInMenu,
      _ => l10n.qrUnavailNotForSale,
    };
