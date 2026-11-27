import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
  String _title(QrRequest row) => _takeaway
      ? (row.customerName?.trim().isNotEmpty == true
            ? row.customerName!.trim()
            : 'Khách · ${shortQrId(row.id)}')
      : tableNames[row.tableId] ?? 'Bàn ${shortQrId(row.tableId)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                            ? 'Yêu cầu QR mang đi'
                            : selectedName == null
                            ? 'Yêu cầu QR tại bàn'
                            : 'Yêu cầu QR · $selectedName',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Đóng yêu cầu QR',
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
                            ? 'Khách đang chờ nhà hàng duyệt. Món chưa gửi bếp.'
                            : 'Khách đang chờ nhà hàng duyệt. Món chưa được tính vào hóa đơn hoặc gửi bếp.',
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text('${rows.length} yêu cầu chờ duyệt'),
                          OutlinedButton.icon(
                            onPressed: inbox.loading || inbox.coolingDown
                                ? null
                                : inbox.refresh,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Tải lại yêu cầu'),
                          ),
                        ],
                      ),
                      if (inbox.loading) const LinearProgressIndicator(),
                      OrderFailurePanel(failure: inbox.failure),
                      if (inbox.failure != null && inbox.lastUpdated != null)
                        const Text(
                          'Danh sách đang giữ dữ liệu lần tải trước. Hãy tải lại trước khi đối chiếu.',
                        ),
                      if (!inbox.loading && rows.isEmpty)
                        const EmptyState(
                          icon: Icons.qr_code_2,
                          message: 'Không có yêu cầu QR chờ duyệt.',
                        ),
                      for (final row in rows)
                        _RequestCard(
                          request: row,
                          tableName: _title(row),
                          onTap: () async {
                            await showOrderDialog<void>(
                              context,
                              ref,
                              permission: 'ORDER_VIEW',
                              child: QrRequestReviewDialog(
                                id: row.id,
                                tableName: _takeaway ? 'Mang đi' : _title(row),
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
  Widget build(BuildContext context) => Card(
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
                Text(tableName, style: Theme.of(context).textTheme.titleMedium),
                const Chip(
                  avatar: Icon(Icons.qr_code_2, size: 18),
                  label: Text('Chờ duyệt'),
                ),
                Text('Gửi lúc ${qrRequestTime(request.createdAt)}'),
              ],
            ),
            if (request.entryType == QrEntryType.restaurant)
              Text(
                request.customerPhone?.isNotEmpty == true
                    ? 'Mang đi · SĐT ${request.customerPhone}'
                    : 'Mang đi',
              )
            else if (request.customerName?.isNotEmpty == true)
              Text('Khách: ${request.customerName}'),
            Text(
              request.items
                  .map((line) => '${line.quantity} ${line.unit} ${line.name}')
                  .join(' · '),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            if (request.note?.isNotEmpty == true)
              Text('Ghi chú: ${request.note}'),
            const SizedBox(height: 8),
            Text(
              'Tạm tính yêu cầu: ${orderMoney(BigInt.from(request.estimatedAmount.minorUnits), currency: request.currency)}',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const Text(
              'Xem và duyệt',
              style: TextStyle(fontSize: 13, color: AppColors.infoStrong),
            ),
          ],
        ),
      ),
    ),
  );
}
