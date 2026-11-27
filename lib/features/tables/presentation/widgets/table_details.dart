import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../../core/ui/widgets/qr_preview.dart';
import '../../domain/entities/table_entities.dart';
import '../controllers/table_controller.dart';
import 'table_dialogs.dart';
import 'table_actions.dart';
import 'table_area_picker.dart';
import 'table_navigation.dart';
import 'table_session_form.dart';
import 'table_transfer_dialog.dart';

class TableDetails extends ConsumerStatefulWidget {
  const TableDetails({super.key, required this.id});
  final String id;
  @override
  ConsumerState<TableDetails> createState() => _TableDetailsState();
}

class _TableDetailsState extends ConsumerState<TableDetails> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        ref.read(tableSessionControllerProvider(widget.id)).loadCurrent();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = ref.watch(tableDetailControllerProvider(widget.id)), t = c.value;
    final sessions = ref.watch(tableSessionControllerProvider(widget.id));
    final theme = Theme.of(context);
    return TableFormLayout(
      title: t == null ? 'Chi tiết bàn' : t.name,
      busy: false,
      onSubmit: null,
      showSubmit: false,
      children: [
        if (c.loading) const LinearProgressIndicator(),
        TableFailurePanel(failure: c.failure, onReload: c.load),
        if (t != null) ...[
          // The code apart from the title; the actions stay one tap away.
          Row(
            children: [
              Expanded(
                child: Text(
                  'Mã bàn ${t.code}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              TableActionMenu(table: t),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TableBadges(table: t),
          const SizedBox(height: AppSpacing.sm),
          TableInfoRow(
            icon: Icons.layers_outlined,
            label: 'Khu vực',
            value: t.area?.name ?? 'Chưa gán khu vực',
          ),
          TableInfoRow(
            icon: Icons.event_seat_outlined,
            label: 'Sức chứa',
            value: '${t.capacity} người',
          ),
          TableInfoRow(
            icon: Icons.format_list_numbered,
            label: 'Thứ tự hiển thị',
            value: '${t.displayOrder}',
          ),
          TableInfoRow(
            icon: Icons.event_outlined,
            label: 'Tạo',
            value: tableDate(t.createdAt),
          ),
          TableInfoRow(
            icon: Icons.update,
            label: 'Cập nhật',
            value: tableDate(t.updatedAt),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Phiên hiện tại',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (sessions.currentLoading) const LinearProgressIndicator(),
          TableFailurePanel(
            failure: sessions.currentFailure,
            onReload: sessions.loadCurrent,
          ),
          if (!sessions.currentLoading &&
              sessions.currentFailure == null &&
              sessions.current == null)
            const Text('Bàn chưa có phiên đang mở.'),
          if (sessions.current != null)
            TableSessionCard(session: sessions.current!),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => showTableDialog(
                context,
                ref,
                permission: 'TABLE_VIEW',
                child: TableSessionHistory(tableId: widget.id),
              ),
              icon: const Icon(Icons.history),
              label: const Text('Xem lịch sử phiên'),
            ),
          ),
        ],
      ],
    );
  }
}

/// Configured state and service state, each with a word and an icon.
class TableBadges extends StatelessWidget {
  const TableBadges({super.key, required this.table});
  final RestaurantTable table;
  @override
  Widget build(BuildContext context) {
    final available = table.status == TableStatus.available;
    final guests = table.currentSession?.guestCount;
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: [
        StatusBadge(
          label: available ? 'Hoạt động' : 'Ngừng hoạt động',
          tone: available ? AppTone.success : AppTone.neutral,
          icon: available
              ? Icons.check_circle_outline
              : Icons.pause_circle_outline,
        ),
        StatusBadge(
          label: table.occupied
              ? 'Có khách${guests == null ? '' : ' · $guests người'}'
              : 'Trống',
          tone: table.occupied ? AppTone.warning : AppTone.info,
          icon: table.occupied
              ? Icons.groups_outlined
              : Icons.event_seat_outlined,
        ),
      ],
    );
  }
}

/// A label on the left and its value on the right, on a hairline.
class TableInfoRow extends StatelessWidget {
  const TableInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label, value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 40),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Row(
            children: [
              Icon(icon, size: 20, color: colors.onSurfaceVariant),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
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

class TableSessionCard extends ConsumerStatefulWidget {
  const TableSessionCard({super.key, required this.session});
  final TableSession session;
  @override
  ConsumerState<TableSessionCard> createState() => _TableSessionCardState();
}

class _TableSessionCardState extends ConsumerState<TableSessionCard> {
  bool _opening = false;
  Future<void> _action(String action) async {
    setState(() => _opening = true);
    try {
      final result = await ref
          .read(tableSessionControllerProvider(widget.session.tableId))
          .getDetail(widget.session.id);
      if (!mounted) return;
      if (result case Error(failure: final f)) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(f.message)));
        return;
      }
      final b = (result as Success<TableSession>).value;
      if (action == 'transfer') {
        await showTableTransferDialog(context, ref, sessionId: b.id);
        return;
      }
      if (action == 'transferHistory') {
        await showTableDialog(
          context,
          ref,
          permission: 'TABLE_VIEW',
          child: TableTransferHistoryView(sessionId: b.id),
        );
        return;
      }
      await showTableDialog(
        context,
        ref,
        permission: action == 'detail'
            ? 'TABLE_VIEW'
            : action == 'cancel'
            ? 'TABLE_CLOSE'
            : 'TABLE_OPEN',
        child: action == 'detail'
            ? TableFormLayout(
                title: b.sessionCode,
                busy: false,
                onSubmit: null,
                showSubmit: false,
                children: [
                  ...sessionInfo(b),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (b.status == TableSessionStatus.open &&
                          ref
                              .read(tableSessionControllerProvider(b.tableId))
                              .can('TABLE_TRANSFER'))
                        FilledButton.tonalIcon(
                          onPressed: () => showTableTransferDialog(
                            context,
                            ref,
                            sessionId: b.id,
                          ),
                          icon: const Icon(Icons.swap_horiz),
                          label: const Text('Chuyển bàn'),
                        ),
                      OutlinedButton.icon(
                        onPressed: () => showTableDialog(
                          context,
                          ref,
                          permission: 'TABLE_VIEW',
                          child: TableTransferHistoryView(sessionId: b.id),
                        ),
                        icon: const Icon(Icons.history),
                        label: const Text('Lịch sử chuyển bàn'),
                      ),
                    ],
                  ),
                ],
              )
            : TableSessionForm(session: b, cancel: action == 'cancel'),
      );
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.session,
        c = ref.watch(tableSessionControllerProvider(s.tableId));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...sessionInfo(s),
            Wrap(
              spacing: 8,
              children: [
                TextButton(
                  onPressed: _opening ? null : () => _action('detail'),
                  child: const Text('Chi tiết phiên'),
                ),
                if (s.status == TableSessionStatus.open && c.can('TABLE_OPEN'))
                  TextButton(
                    onPressed: _opening || c.pending('session:${s.id}')
                        ? null
                        : () => _action('edit'),
                    child: const Text('Sửa phiên'),
                  ),
                if (s.status == TableSessionStatus.open &&
                    c.can('TABLE_TRANSFER'))
                  TextButton.icon(
                    onPressed:
                        _opening ||
                            ref
                                .watch(tableEventsProvider)
                                .sessionTransferBlocked(s.id)
                        ? null
                        : () => _action('transfer'),
                    icon: const Icon(Icons.swap_horiz),
                    label: const Text('Chuyển bàn'),
                  ),
                TextButton(
                  onPressed: _opening ? null : () => _action('transferHistory'),
                  child: const Text('Lịch sử chuyển bàn'),
                ),
                if (s.status == TableSessionStatus.open && c.can('TABLE_CLOSE'))
                  TextButton(
                    onPressed: _opening || c.pending('session:${s.id}')
                        ? null
                        : () => _action('cancel'),
                    child: const Text('Hủy mở nhầm'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

List<Widget> sessionInfo(TableSession s) => [
  Text(
    '${s.tableCode} • ${s.tableName}',
    style: const TextStyle(fontWeight: FontWeight.bold),
  ),
  Text(s.sessionCode),
  Text(
    '${switch (s.status) {
      TableSessionStatus.open => 'Đang phục vụ',
      TableSessionStatus.cancelled => 'Đã hủy',
      TableSessionStatus.closed => 'Đã đóng',
    }} • ${s.guestCount} khách',
  ),
  Text('Mở: ${tableDate(s.openedAt)}'),
  if (s.note != null) Text('Ghi chú: ${s.note}'),
  if (s.closedAt != null) Text('Kết thúc: ${tableDate(s.closedAt!)}'),
  if (s.cancelReason != null) Text('Lý do hủy: ${s.cancelReason}'),
];

class TableSessionHistory extends ConsumerStatefulWidget {
  const TableSessionHistory({super.key, required this.tableId});
  final String tableId;
  @override
  ConsumerState<TableSessionHistory> createState() =>
      _TableSessionHistoryState();
}

class _TableSessionHistoryState extends ConsumerState<TableSessionHistory> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        ref.read(tableSessionControllerProvider(widget.tableId)).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = ref.watch(tableSessionControllerProvider(widget.tableId));
    return TableFormLayout(
      title: 'Lịch sử phiên phục vụ',
      busy: false,
      onSubmit: null,
      showSubmit: false,
      children: [
        DropdownButtonFormField<TableSessionStatus?>(
          isExpanded: true,
          value: c.query.sessionStatus,
          decoration: tableField('Trạng thái phiên'),
          items: [
            const DropdownMenuItem(value: null, child: Text('Tất cả')),
            for (final s in TableSessionStatus.values)
              DropdownMenuItem(
                value: s,
                child: Text(switch (s) {
                  TableSessionStatus.open => 'Đang phục vụ',
                  TableSessionStatus.cancelled => 'Đã hủy',
                  TableSessionStatus.closed => 'Đã đóng',
                }),
              ),
          ],
          onChanged: (v) =>
              c.setQuery(c.query.copyWith(sessionStatus: () => v)),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            TextButton(
              onPressed: () async {
                final range = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now().add(const Duration(days: 366)),
                );
                if (range != null && mounted) {
                  c.setQuery(
                    c.query.copyWith(
                      openedFrom: () => range.start,
                      openedTo: () => range.end
                          .add(const Duration(days: 1))
                          .subtract(const Duration(microseconds: 1)),
                    ),
                  );
                }
              },
              child: Text(
                c.query.openedFrom == null
                    ? 'Lọc ngày mở'
                    : '${tableDate(c.query.openedFrom!)} – ${tableDate(c.query.openedTo!)}',
              ),
            ),
            if (c.query.openedFrom != null)
              TextButton(
                onPressed: () => c.setQuery(
                  c.query.copyWith(
                    openedFrom: () => null,
                    openedTo: () => null,
                  ),
                ),
                child: const Text('Bỏ lọc ngày'),
              ),
            TextButton(
              onPressed: () => c.setQuery(
                c.query.copyWith(
                  direction: c.query.direction == 'desc' ? 'asc' : 'desc',
                ),
              ),
              child: Text(
                c.query.direction == 'desc'
                    ? 'Mới nhất trước'
                    : 'Cũ nhất trước',
              ),
            ),
            IconButton(
              tooltip: 'Tải lại lịch sử',
              onPressed: c.load,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        if (c.loading) const LinearProgressIndicator(),
        TableFailurePanel(failure: c.failure, onReload: c.load),
        if (c.hasLoaded && c.rows.isEmpty) const Text('Chưa có phiên phù hợp.'),
        for (final s in c.rows)
          TableSessionCard(key: ValueKey(s.id), session: s),
        TablePagination(
          page: c.query.page,
          pages: c.totalPages,
          total: c.totalElements,
          onPage: c.setPage,
        ),
      ],
    );
  }
}

class TableQrDialog extends ConsumerWidget {
  const TableQrDialog({super.key, required this.id, this.code});
  final String id;

  /// Table code, used to name saved files when the server's name is hidden.
  final String? code;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(tableQrControllerProvider(id)), q = c.value;
    TableQrFileKey key(QrPicture picture, String token) =>
        (id: id, token: token, code: code, picture: picture);
    return TableFormLayout(
      title: 'Quản lý QR bàn',
      busy: false,
      onSubmit: null,
      showSubmit: false,
      children: [
        if (c.loading) const LinearProgressIndicator(),
        TableFailurePanel(failure: c.failure, onReload: c.load),
        if (q != null) ...[
          const Text(
            'In thẻ và đặt lên bàn. Khách quét mã để xem menu và gọi món tại bàn này.',
          ),
          const SizedBox(height: 16),
          QrPreview(
            source: (picture) => tableQrFileProvider(key(picture, q.qrToken)),
            onRetry: (picture) =>
                ref.invalidate(tableQrFileProvider(key(picture, q.qrToken))),
            menuUrl: q.menuUrl,
          ),
          const SizedBox(height: 8),
          // Changing the code voids every printed card, so it waits behind
          // the technical details and reads as a risky action.
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: const Text('Chi tiết kỹ thuật'),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Mã QR của bàn'),
              SelectableText(q.qrToken),
              const SizedBox(height: 12),
              const Text('Đường dẫn QR'),
              SelectableText(q.qrPath),
              const SizedBox(height: 12),
              Text('Phiên bản mã QR: ${q.version}'),
              const SizedBox(height: 4),
              Text(
                'Đổi mã sẽ làm thẻ đã in theo mã cũ không quét được nữa.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: _RotateQrButton(
                  onPressed: c.loading || c.pending('table:$id')
                      ? null
                      : () => showTableDialog(
                          context,
                          ref,
                          permission: 'TABLE_UPDATE',
                          child: TableConfirmation<TableQrPayload>(
                            title: 'Đổi mã QR?',
                            permission: 'TABLE_UPDATE',
                            initial: q,
                            describe: (_) =>
                                'Mã QR cũ sẽ ngừng hoạt động. Các thẻ đã in theo mã cũ sẽ không quét được nữa và cần in lại.',
                            reload: () async {
                              await c.load();
                              return c.value != null
                                  ? Success(c.value!)
                                  : Error(c.failure ?? TableController.expired);
                            },
                            submit: c.rotateCurrent,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ],
      ],
    );
  }
}

class _RotateQrButton extends StatelessWidget {
  const _RotateQrButton({required this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.error,
        side: BorderSide(
          color: onPressed == null ? colors.outlineVariant : colors.error,
        ),
      ),
      onPressed: onPressed,
      icon: const Icon(Icons.autorenew),
      label: const Text('Đổi mã QR'),
    );
  }
}
