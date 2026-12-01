import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../order/presentation/widgets/order_widgets.dart';
import '../../domain/entities/qr_request.dart';
import '../providers/qr_request_providers.dart';
import 'qr_inbox_visibility.dart';
import 'qr_request_review_dialog.dart';
import 'qr_request_format.dart';
import '../../../../app/theme/app_colors.dart';

Future<void> showQrRequestInbox(
  BuildContext context,
  WidgetRef ref, {
  String? tableId,
  Map<String, String> tableNames = const {},
  QrEntryType entryType = QrEntryType.table,
}) => showOrderDialog<void>(
  context,
  ref,
  permission: 'ORDER_VIEW',
  child: QrRequestInbox(
    tableId: tableId,
    tableNames: tableNames,
    entryType: entryType,
  ),
);

class QrRequestInbox extends ConsumerWidget {
  const QrRequestInbox({
    super.key,
    this.tableId,
    this.tableNames = const {},
    this.entryType = QrEntryType.table,
  });
  final String? tableId;
  final Map<String, String> tableNames;

  /// Table QR requests, or those from the takeaway menu QR.
  final QrEntryType entryType;

  bool get _takeaway => entryType == QrEntryType.restaurant;

  /// Who a request is for: its table, or the guest picking it up.
  String _title(AppLocalizations l10n, QrRequest row) => _takeaway
      ? (row.customerName?.trim().isNotEmpty == true
            ? row.customerName!.trim()
            : l10n.qrGuestPrefix(shortQrId(row.id)))
      : tableNames[row.tableId] ?? l10n.qrTablePrefix(shortQrId(row.tableId));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final inbox = ref.watch(qrInboxFor(entryType));
    final rows = inbox.pending
        .where((r) => tableId == null || r.tableId == tableId)
        .toList();
    final selectedName = tableNames[tableId];
    return QrInboxVisibility(
      entryType: entryType,
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 900,
            maxHeight: MediaQuery.sizeOf(context).height * .86,
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _takeaway
                            ? l10n.qrInboxTakeawayTitle
                            : selectedName == null
                            ? l10n.qrInboxTableTitle
                            : l10n.qrInboxTableNamedTitle(selectedName),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.qrInboxCloseTooltip,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: inbox.refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Text(
                        _takeaway
                            ? l10n.qrInboxTakeawayDesc
                            : l10n.qrInboxTableDesc,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(l10n.qrInboxPendingCount(rows.length)),
                          OutlinedButton.icon(
                            onPressed: inbox.loading || inbox.coolingDown
                                ? null
                                : inbox.refresh,
                            icon: const Icon(Icons.refresh),
                            label: Text(l10n.qrInboxReload),
                          ),
                        ],
                      ),
                      if (inbox.loading) const LinearProgressIndicator(),
                      OrderFailurePanel(failure: inbox.failure),
                      if (inbox.failure != null && inbox.lastUpdated != null)
                        Text(l10n.qrInboxStaleNotice),
                      if (!inbox.loading && rows.isEmpty)
                        EmptyState(
                          icon: Icons.qr_code_2,
                          message: l10n.qrInboxEmpty,
                        ),
                      for (final row in rows)
                        _RequestCard(
                          request: row,
                          tableName: _title(l10n, row),
                          onTap: () async {
                            await showOrderDialog<void>(
                              context,
                              ref,
                              permission: 'ORDER_VIEW',
                              child: QrRequestReviewDialog(
                                id: row.id,
                                tableName: _takeaway
                                    ? l10n.orderLabelServiceTakeaway
                                    : _title(l10n, row),
                              ),
                            );
                            if (context.mounted && inbox.current) {
                              await inbox.refresh();
                              // Nothing left to handle: close, so the takeaway
                              // board (and the "Xem đơn" shortcut of the
                              // approval message) is reachable at once.
                              if (_takeaway &&
                                  inbox.pending.isEmpty &&
                                  inbox.failure == null &&
                                  context.mounted) {
                                Navigator.of(context).pop();
                              }
                            }
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.request,
    required this.tableName,
    required this.onTap,
  });
  final QrRequest request;
  final String tableName;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      margin: const EdgeInsets.only(top: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: ValueKey('qr-request-${request.id}'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    tableName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Chip(
                    avatar: const Icon(Icons.qr_code_2, size: 18),
                    label: Text(l10n.qrStatusPending),
                  ),
                  Text(l10n.qrSentAt(qrRequestTime(request.createdAt))),
                ],
              ),
              if (request.entryType == QrEntryType.restaurant)
                Text(
                  request.customerPhone?.isNotEmpty == true
                      ? l10n.qrTakeawayPhone(request.customerPhone!)
                      : l10n.orderLabelServiceTakeaway,
                )
              else if (request.customerName?.isNotEmpty == true)
                Text(l10n.orderCustomerPrefix(request.customerName!)),
              Text(
                request.items
                    .map((line) => '${line.quantity} ${line.unit} ${line.name}')
                    .join(' · '),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              if (request.note?.isNotEmpty == true)
                Text(l10n.orderNotePrefix(request.note!)),
              const SizedBox(height: 8),
              Text(
                l10n.qrEstimatedSubtotal(
                  orderMoney(
                    BigInt.from(request.estimatedAmount.minorUnits),
                    currency: request.currency,
                  ),
                ),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              Text(
                l10n.qrViewAndApprove,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.infoStrong,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
