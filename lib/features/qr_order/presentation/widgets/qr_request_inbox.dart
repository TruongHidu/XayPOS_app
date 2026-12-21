import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../order/presentation/widgets/order_widgets.dart';
import '../../domain/entities/qr_request.dart';
import '../controllers/qr_inbox_controller.dart';
import '../providers/qr_request_providers.dart';
import 'qr_inbox_visibility.dart';
import 'qr_request_review_dialog.dart';
import 'qr_request_format.dart';

Future<void> showQrRequestInbox(
  BuildContext context,
  WidgetRef ref, {
  String? tableId,
  Map<String, String> tableNames = const {},
  QrEntryType? entryType,
  VoidCallback? onOpenTable,
}) => showOrderDialog<void>(
  context,
  ref,
  permission: 'ORDER_VIEW',
  child: QrRequestInbox(
    tableId: tableId,
    tableNames: tableNames,
    entryType: entryType,
    onOpenTable: onOpenTable,
  ),
);

class QrRequestInbox extends ConsumerStatefulWidget {
  const QrRequestInbox({
    super.key,
    this.tableId,
    this.tableNames = const {},
    this.entryType,
    this.onOpenTable,
  });
  final String? tableId;
  final Map<String, String> tableNames;

  /// Table QR requests, takeaway menu QR requests, or null to show both
  /// synced together with a channel filter.
  final QrEntryType? entryType;

  /// Optional shortcut to open the table's bill/composer directly when the
  /// inbox was opened from a table card with pending QR requests.
  final VoidCallback? onOpenTable;

  @override
  ConsumerState<QrRequestInbox> createState() => _QrRequestInboxState();
}

class _QrRequestInboxState extends ConsumerState<QrRequestInbox> {
  QrEntryType? _filter;

  /// A single table view always belongs to table QR requests.
  QrEntryType? get _scopedEntryType =>
      widget.tableId != null ? QrEntryType.table : widget.entryType;

  bool get _unified => _scopedEntryType == null;

  /// Who a request is for: its table, or the guest picking it up.
  String _title(AppLocalizations l10n, QrRequest row) =>
      row.entryType == QrEntryType.restaurant
      ? (row.customerName?.trim().isNotEmpty == true
            ? row.customerName!.trim()
            : l10n.qrGuestPrefix(shortQrId(row.id)))
      : widget.tableNames[row.tableId] ??
            l10n.qrTablePrefix(shortQrId(row.tableId));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scoped = _scopedEntryType;
    final tableInbox = scoped == null || scoped == QrEntryType.table
        ? ref.watch(qrInboxProvider)
        : null;
    final takeawayInbox = scoped == null || scoped == QrEntryType.restaurant
        ? ref.watch(qrTakeawayInboxProvider)
        : null;
    final activeInboxes = <QrInboxController>[?tableInbox, ?takeawayInbox];
    final tableRows = (tableInbox?.pending ?? const <QrRequest>[])
        .where((r) => widget.tableId == null || r.tableId == widget.tableId)
        .toList(growable: false);
    final takeawayRows = takeawayInbox?.pending ?? const <QrRequest>[];
    final allRows = <QrRequest>[...tableRows, ...takeawayRows]
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    final visibleRows = switch (_unified ? _filter : scoped) {
      QrEntryType.table => tableRows,
      QrEntryType.restaurant => takeawayRows,
      null => allRows,
    };
    final loading = activeInboxes.any((i) => i.loading);
    final coolingDown = activeInboxes.every((i) => i.coolingDown);
    final failure = tableInbox?.failure ?? takeawayInbox?.failure;
    final hasStale = activeInboxes.any(
      (i) => i.failure != null && i.lastUpdated != null,
    );
    Future<void> refreshAll() =>
        Future.wait([for (final inbox in activeInboxes) inbox.refresh()]);
    final selectedName = widget.tableNames[widget.tableId];
    final heading = selectedName != null
        ? l10n.qrInboxTableNamedTitle(selectedName)
        : switch (scoped) {
            QrEntryType.restaurant => l10n.qrInboxTakeawayTitle,
            QrEntryType.table => l10n.qrInboxTableTitle,
            null => l10n.qrInboxAllTitle,
          };
    final description = scoped == QrEntryType.restaurant
        ? l10n.qrInboxTakeawayDesc
        : l10n.qrInboxTableDesc;

    return QrInboxVisibility(
      entryType: scoped,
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
                        heading,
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
                  onRefresh: refreshAll,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      Text(description),
                      if (_unified) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.xs,
                          children: [
                            ChoiceChip(
                              key: const ValueKey('qr-inbox-filter-all'),
                              label: Text(
                                l10n.qrInboxFilterWithCount(
                                  l10n.orderOccupancyAll,
                                  allRows.length,
                                ),
                              ),
                              selected: _filter == null,
                              onSelected: (_) =>
                                  setState(() => _filter = null),
                            ),
                            ChoiceChip(
                              key: const ValueKey('qr-inbox-filter-table'),
                              label: Text(
                                l10n.qrInboxFilterWithCount(
                                  l10n.orderLabelServiceDineIn,
                                  tableRows.length,
                                ),
                              ),
                              selected: _filter == QrEntryType.table,
                              onSelected: (_) =>
                                  setState(() => _filter = QrEntryType.table),
                            ),
                            ChoiceChip(
                              key: const ValueKey('qr-inbox-filter-takeaway'),
                              label: Text(
                                l10n.qrInboxFilterWithCount(
                                  l10n.orderLabelServiceTakeaway,
                                  takeawayRows.length,
                                ),
                              ),
                              selected: _filter == QrEntryType.restaurant,
                              onSelected: (_) => setState(
                                () => _filter = QrEntryType.restaurant,
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(l10n.qrInboxPendingCount(visibleRows.length)),
                          OutlinedButton.icon(
                            onPressed: loading || coolingDown
                                ? null
                                : refreshAll,
                            icon: const Icon(Icons.refresh),
                            label: Text(l10n.qrInboxReload),
                          ),
                          if (widget.tableId != null &&
                              widget.onOpenTable != null)
                            OutlinedButton.icon(
                              key: const ValueKey('qr-inbox-open-table'),
                              onPressed: () {
                                Navigator.of(context).pop();
                                widget.onOpenTable!();
                              },
                              icon: const Icon(Icons.table_restaurant_outlined),
                              label: Text(l10n.qrInboxOpenTable),
                            ),
                        ],
                      ),
                      if (loading) const LinearProgressIndicator(),
                      OrderFailurePanel(failure: failure),
                      if (hasStale) Text(l10n.qrInboxStaleNotice),
                      if (!loading && visibleRows.isEmpty)
                        EmptyState(
                          icon: Icons.qr_code_2,
                          message: l10n.qrInboxEmpty,
                        ),
                      for (final row in visibleRows)
                        _RequestCard(
                          request: row,
                          tableName: _title(l10n, row),
                          showChannelBadge: _unified,
                          onTap: () async {
                            final isTakeaway =
                                row.entryType == QrEntryType.restaurant;
                            await showOrderDialog<void>(
                              context,
                              ref,
                              permission: 'ORDER_VIEW',
                              child: QrRequestReviewDialog(
                                id: row.id,
                                tableName: isTakeaway
                                    ? l10n.orderLabelServiceTakeaway
                                    : _title(l10n, row),
                              ),
                            );
                            if (!context.mounted) return;
                            final live = [
                              for (final inbox in activeInboxes)
                                if (inbox.current) inbox,
                            ];
                            await Future.wait([
                              for (final inbox in live) inbox.refresh(),
                            ]);
                            // Nothing left to handle in takeaway-only inbox:
                            // close so the board and approval snackbar stay
                            // reachable at once.
                            if (scoped == QrEntryType.restaurant &&
                                takeawayInbox != null &&
                                takeawayInbox.pending.isEmpty &&
                                takeawayInbox.failure == null &&
                                context.mounted) {
                              Navigator.of(context).pop();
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
    this.showChannelBadge = false,
  });
  final QrRequest request;
  final String tableName;
  final VoidCallback onTap;
  final bool showChannelBadge;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isTakeaway = request.entryType == QrEntryType.restaurant;
    return Card(
      margin: const EdgeInsets.only(top: AppSpacing.md),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: ValueKey('qr-request-${request.id}'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(tableName, style: theme.textTheme.titleMedium),
                  if (showChannelBadge)
                    StatusBadge(
                      label: isTakeaway
                          ? l10n.orderLabelServiceTakeaway
                          : l10n.orderLabelServiceDineIn,
                      tone: isTakeaway ? AppTone.orange : AppTone.success,
                      icon: isTakeaway
                          ? Icons.shopping_bag_outlined
                          : Icons.table_restaurant,
                    ),
                  Chip(
                    avatar: const Icon(Icons.qr_code_2, size: 18),
                    label: Text(l10n.qrStatusPending),
                  ),
                  Text(l10n.qrSentAt(qrRequestTime(request.createdAt))),
                ],
              ),
              if (isTakeaway)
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
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.qrEstimatedSubtotal(
                  orderMoney(
                    BigInt.from(request.estimatedAmount.minorUnits),
                    currency: request.currency,
                  ),
                ),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                l10n.qrViewAndApprove,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: context.tone(AppTone.info).foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
