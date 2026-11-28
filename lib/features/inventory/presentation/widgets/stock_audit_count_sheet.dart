import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/stock_audit.dart';
import '../controllers/stock_audit_detail_controller.dart';
import '../providers/stock_audit_providers.dart';
import 'inventory_widgets.dart';
import 'stock_widgets.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/status_badge.dart';

class StockAuditCountSheet extends ConsumerWidget {
  const StockAuditCountSheet({super.key, required this.auditId});
  final String auditId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(stockAuditDetailProvider(auditId)), q = c.query;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Bảng số đếm',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Nhập đúng số lượng đếm được trên kệ, gồm cả hàng đang giữ cho đơn. Tên, đơn vị, tồn hệ thống và giá được lấy tại lúc bắt đầu kiểm kê.',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        StockFilterLayout(
          listenable: c,
          title: 'Bộ lọc dòng kiểm kê',
          activeCount: () =>
              (c.query.counted == null ? 0 : 1) +
              (c.query.differenceOnly ? 1 : 0),
          search: TextFormField(
            key: ValueKey(('audit-item-search', c)),
            initialValue: q.q,
            maxLength: 100,
            decoration: inventoryField(
              'Tìm hàng hóa hoặc SKU trong phiên',
            ).copyWith(prefixIcon: const Icon(Icons.search), counterText: ''),
            onChanged: c.search,
          ),
          filters: () {
            final q = c.query;
            return [
              StockSelect(
                label: 'Số đếm',
                value: q.counted?.toString() ?? 'all',
                items: const {
                  'all': 'Tất cả',
                  'true': 'Đã đếm',
                  'false': 'Chưa đếm',
                },
                changed: (v) => c.filter(
                  q.copyWith(counted: () => v == 'all' ? null : v == 'true'),
                ),
              ),
              StockSelect(
                label: 'Chênh lệch',
                value: q.differenceOnly.toString(),
                items: const {
                  'false': 'Tất cả dòng',
                  'true': 'Chỉ có chênh lệch',
                },
                changed: (v) =>
                    c.filter(q.copyWith(differenceOnly: v == 'true')),
              ),
              StockSelect(
                label: 'Sắp xếp',
                value: q.sortBy,
                items: const {
                  'name': 'Tên hàng hóa',
                  'sku': 'SKU',
                  'systemQuantity': 'Tồn lúc bắt đầu',
                  'countedQuantity': 'Số đếm đã lưu',
                  'differenceQuantity': 'Chênh lệch đã lưu',
                },
                changed: (v) => c.filter(q.copyWith(sortBy: v)),
              ),
              StockSelect(
                label: 'Thứ tự',
                value: q.direction,
                items: const {'asc': 'Tăng dần', 'desc': 'Giảm dần'},
                changed: (v) => c.filter(q.copyWith(direction: v)),
              ),
              StockSelect(
                label: 'Mỗi trang',
                value: '${q.size}',
                items: const {
                  '20': '20 dòng',
                  '50': '50 dòng',
                  '100': '100 dòng',
                },
                changed: (v) => c.filter(q.copyWith(size: int.parse(v))),
              ),
            ];
          },
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (label, counted, difference) in const [
              ('Tất cả', null, false),
              ('Chưa đếm', false, false),
              ('Có chênh lệch', null, true),
            ])
              ChoiceChip(
                key: ValueKey('audit-quick-$label'),
                label: Text(label),
                selected:
                    q.counted == counted && q.differenceOnly == difference,
                onSelected: (_) => c.filter(
                  q.copyWith(
                    counted: () => counted,
                    differenceOnly: difference,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        if (c.hasCountDrafts)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: InventoryBadge(
                '${c.dirtyCount} dòng chưa lưu · trên mọi trang',
                warning: true,
              ),
            ),
          ),
        if (c.itemsLoading) const LinearProgressIndicator(),
        InventoryFailurePanel(
          failure: c.itemFailure,
          retry: c.itemsLoading ? null : c.loadItems,
        ),
        if (c.itemsLoaded && c.rows.isEmpty && c.itemFailure == null)
          // An empty session is not a filter that hides rows.
          (c.audit?.itemCount ?? 0) == 0
              ? const EmptyState(
                  icon: Icons.inventory_2_outlined,
                  message: 'Phiên này không có dòng hàng hóa',
                  hint: 'Bảng số đếm trống (0 dòng).',
                )
              : const EmptyState(
                  icon: Icons.search_off,
                  message: 'Không có hàng hóa nào khớp bộ lọc.',
                ),
        LayoutBuilder(
          builder: (context, box) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            if (box.maxWidth >= 1100 && scale <= 1.3) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: box.maxWidth),
                  child: DataTable(
                    headingRowColor: WidgetStatePropertyAll(
                      Theme.of(context).colorScheme.surfaceContainerLow,
                    ),
                    dataRowMinHeight: 190,
                    dataRowMaxHeight: 260,
                    columns: const [
                      DataColumn(label: Text('Hàng hóa / Đơn vị')),
                      DataColumn(label: Text('Tồn lúc bắt đầu')),
                      DataColumn(label: Text('Số đếm thực tế')),
                      DataColumn(label: Text('Chênh lệch')),
                      DataColumn(label: Text('Giá tham chiếu\nlúc bắt đầu')),
                      DataColumn(label: Text('Ghi chú')),
                    ],
                    rows: [
                      for (final row in c.rows)
                        DataRow(
                          key: ValueKey('audit-row-${row.id}'),
                          cells: [
                            DataCell(
                              SizedBox(
                                width: 220,
                                child: Tooltip(
                                  message: '${row.name}\n${row.sku ?? ''}',
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        row.name,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        'Đơn vị: ${row.unit}',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                inventoryAmount(row.systemQuantity, row.unit),
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 190,
                                child: _QuantityField(controller: c, row: row),
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 160,
                                child: _Difference(controller: c, row: row),
                              ),
                            ),
                            DataCell(
                              Text(
                                '${stockDisplay(row.referenceUnitCostSnapshot)} / ${row.unit}',
                              ),
                            ),
                            DataCell(
                              SizedBox(
                                width: 220,
                                child: _NoteField(controller: c, row: row),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            }
            // One column on phones; tablet cards remain wide enough for touch input.
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final row in c.rows)
                  _CountRow(
                    key: ValueKey('audit-row-${row.id}'),
                    controller: c,
                    row: row,
                  ),
              ],
            );
          },
        ),
        if (c.itemsLoaded)
          InventoryPaging(
            page: q.page,
            totalPages: c.totalPages,
            totalElements: c.totalElements,
            loading: c.itemsLoading || c.busy,
            changed: c.page,
          ),
      ],
    );
  }
}

class _QuantityField extends StatelessWidget {
  const _QuantityField({required this.controller, required this.row});
  final StockAuditDetailController controller;
  final StockAuditItem row;
  @override
  Widget build(BuildContext context) {
    final draft = controller.draft(row.id);
    if (!controller.canManage ||
        controller.audit?.status != StockAuditStatus.counting) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            row.countedQuantity == null
                ? 'Chưa đếm'
                : inventoryAmount(row.countedQuantity!, row.unit),
          ),
          if (draft != null)
            const Text('Còn bản nhập chưa lưu trong phiên làm việc.'),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          key: ValueKey(('audit-count', row.id, controller.epoch(row.id))),
          initialValue:
              draft?.rawQuantity ??
              row.countedQuantity?.toString().replaceAll('.', ',') ??
              '',
          enabled: controller.editable,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration:
              inventoryField(
                'Số đếm thực tế',
                hint: 'Nhập số',
                error: draft?.error,
              ).copyWith(
                suffixText: row.unit,
                enabledBorder: draft == null && row.countedQuantity == null
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context).colorScheme.primary,
                          width: 1.5,
                        ),
                      )
                    : null,
              ),
          onChanged: (v) => controller.edit(row, rawQuantity: v),
        ),
        const SizedBox(height: 6),
        Text(
          draft != null
              ? 'Đã nhập · chưa lưu'
              : row.countedQuantity == null
              ? 'Chưa đếm'
              : 'Đã lưu',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (draft != null)
          Text(
            'Đã lưu trên máy chủ: ${row.countedQuantity == null ? 'Chưa đếm' : inventoryAmount(row.countedQuantity!, row.unit)}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        if (draft != null)
          TextButton(
            onPressed: controller.busy
                ? null
                : () => controller.restore(row.id),
            child: const Text('Khôi phục số đã lưu'),
          ),
      ],
    );
  }
}

class _NoteField extends StatefulWidget {
  const _NoteField({required this.controller, required this.row});
  final StockAuditDetailController controller;
  final StockAuditItem row;

  @override
  State<_NoteField> createState() => _NoteFieldState();
}

class _NoteFieldState extends State<_NoteField> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller, row = widget.row;
    if (!controller.canManage ||
        controller.audit?.status != StockAuditStatus.counting) {
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          row.note ?? 'Không có ghi chú',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      );
    }
    final note = controller.draft(row.id)?.note ?? row.note ?? '';
    if (!_open && note.isEmpty) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: controller.editable
              ? () => setState(() => _open = true)
              : null,
          icon: const Icon(Icons.notes, size: 18),
          label: const Text('Ghi chú dòng'),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: TextFormField(
        key: ValueKey(('audit-count-note', row.id, controller.epoch(row.id))),
        initialValue: note,
        enabled: controller.editable,
        autofocus: _open && note.isEmpty,
        minLines: 1,
        maxLines: 3,
        maxLength: 1000,
        decoration: inventoryField('Ghi chú dòng').copyWith(counterText: ''),
        onChanged: (v) => controller.edit(row, note: v),
      ),
    );
  }
}

class _Difference extends StatelessWidget {
  const _Difference({required this.controller, required this.row});
  final StockAuditDetailController controller;
  final StockAuditItem row;
  @override
  Widget build(BuildContext context) {
    final draft = controller.draft(row.id);
    final quantity = draft == null ? row.countedQuantity : draft.quantity;
    final theme = Theme.of(context);
    final label = Text(
      'Chênh lệch',
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
    if (quantity == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          label,
          Text('—', style: theme.textTheme.titleMedium),
        ],
      );
    }
    final difference = StockAuditDifference.between(
      quantity,
      row.systemQuantity,
    );
    final text = difference.isZero
        ? 'Khớp hệ thống'
        : difference.negative
        ? 'Thiếu ${difference.toString().substring(1).replaceAll('.', ',')} ${row.unit}'
        : 'Thừa +${difference.toString().replaceAll('.', ',')} ${row.unit}';
    final color = context
        .tone(difference.isZero ? AppTone.success : AppTone.warning)
        .foreground;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label,
        Text(
          text,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        if (draft != null)
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Text('Chênh lệch dự kiến · chưa lưu'),
          ),
      ],
    );
  }
}

/// One item while counting: what the system had, the count box with its unit
/// and the difference side by side, and the row note folded away.
class _CountRow extends StatelessWidget {
  const _CountRow({super.key, required this.controller, required this.row});
  final StockAuditDetailController controller;
  final StockAuditItem row;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final counted = row.countedQuantity != null || c.draft(row.id) != null;
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.mdAll,
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    row.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                StatusBadge(
                  label: counted ? 'Đã đếm' : 'Chưa đếm',
                  tone: counted ? AppTone.success : AppTone.neutral,
                  icon: counted
                      ? Icons.check_circle_outline
                      : Icons.radio_button_unchecked,
                ),
              ],
            ),
            Text(
              'Tồn lúc bắt đầu ${inventoryAmount(row.systemQuantity, row.unit)}'
              ' · Giá tham chiếu ${stockDisplay(row.referenceUnitCostSnapshot)} / ${row.unit}',
              style: muted,
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, box) {
                final field = _QuantityField(controller: c, row: row);
                final difference = _Difference(controller: c, row: row);
                // Side by side while there is room; stacked on a narrow
                // phone or with large text.
                if (box.maxWidth >= 300 * scale) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: field),
                      const SizedBox(width: 12),
                      Expanded(flex: 2, child: difference),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [field, const SizedBox(height: 8), difference],
                );
              },
            ),
            _NoteField(controller: c, row: row),
          ],
        ),
      ),
    );
  }
}
