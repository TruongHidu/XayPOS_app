import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart' show currentSessionProvider;
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/anchored_overlay.dart';
import '../../../reports/domain/entities/report_date.dart';
import '../../domain/entities/cashbook_filters.dart';
import '../providers/cashbook_providers.dart';
import 'cashbook_format.dart';

/// App bar action that opens the shared range filter as an overlay panel.
class CashbookFilterAction extends ConsumerWidget {
  const CashbookFilterAction({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canCashbook(session, 'CASHBOOK_VIEW')) {
      return const SizedBox.shrink();
    }
    final filtered = ref.watch(
      cashbookRangeProvider.select((c) => c.isFiltered),
    );
    return IconButton(
      key: const ValueKey('cashbook-filter-action'),
      tooltip: context.l10n.cashbookFilterTitle,
      onPressed: () => _open(context, ref),
      icon: Badge(
        isLabelVisible: filtered,
        smallSize: 8,
        child: const Icon(Icons.filter_alt_outlined),
      ),
    );
  }

  Future<void> _open(BuildContext context, WidgetRef ref) =>
      openCashbookFilters(context, ref);
}

/// Opens the period filters: a bottom sheet on phones, the panel anchored
/// to [context] on wider screens. Used by the app bar action and by the
/// period summary at the top of the screen.
Future<void> openCashbookFilters(BuildContext context, WidgetRef ref) async {
  final phone = MediaQuery.sizeOf(context).width < 600;
  final Future<bool?> opened = phone
      ? showModalBottomSheet<bool>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          useSafeArea: true,
          builder: (sheet) => Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.viewInsetsOf(sheet).bottom,
            ),
            child: const SingleChildScrollView(child: CashbookFilterPanel()),
          ),
        )
      : showAnchoredPanel<bool>(
          anchorContext: context,
          barrierLabel: context.l10n.reportFilterCloseBarrier,
          child: const CashbookFilterPanel(),
        );
  final applied = await opened;
  // Dismissed without applying: drop the unapplied draft.
  if (applied != true && context.mounted) {
    ref.read(cashbookRangeProvider).discardDraft();
  }
}

class CashbookFilterPanel extends ConsumerWidget {
  const CashbookFilterPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = ref.watch(cashbookRangeProvider);
    final today = cashbookToday(c.meta?.timezone);
    final presets = <(String, ReportDateRange)>[
      (l10n.reportPresetToday, ReportDateRange.today(today)),
      (l10n.reportPresetLast7Days, ReportDateRange.last7Days(today)),
      (l10n.reportPresetLast30Days, ReportDateRange.last30Days(today)),
      (l10n.reportPresetThisMonth, ReportDateRange.thisMonth(today)),
      (l10n.cashbookPresetLastMonth, cashbookLastMonth(today)),
    ];
    final range = c.draft.range;
    return OverlayPanel(
      title: l10n.cashbookFilterTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Label(l10n.reportFilterDateRange),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final (label, preset) in presets)
                ChoiceChip(
                  label: Text(label),
                  selected: range == preset,
                  onSelected: (selected) {
                    if (selected) c.setDraftRange(preset);
                  },
                ),
            ],
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            icon: const Icon(Icons.date_range, size: 18),
            label: Text(
              l10n.cashbookRangeWithDays(
                cashbookRangeLabel(range),
                range.inclusiveDays,
              ),
            ),
            onPressed: () => _pickRange(context, ref, range, today),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.cashbookDateRangeHelper,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 20),
          _Label(l10n.cashbookCurrencySection),
          const SizedBox(height: 8),
          _CurrencyField(
            initial: c.draft.currencyCode ?? '',
            hint: c.meta?.currencyCode ?? 'VND',
            onChanged: c.setDraftCurrency,
          ),
          if (c.validationError != null) ...[
            const SizedBox(height: 8),
            Text(
              c.validationError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    c.reset();
                    Navigator.of(context).pop(true);
                  },
                  child: Text(l10n.commonReset),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  key: const ValueKey('cashbook-filter-apply'),
                  icon: const Icon(Icons.filter_alt, size: 18),
                  label: Text(l10n.commonApply),
                  onPressed: () {
                    if (c.apply()) Navigator.of(context).pop(true);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _pickRange(
    BuildContext context,
    WidgetRef ref,
    ReportDateRange range,
    ReportDate today,
  ) async {
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: DateTimeRange(
        start: range.fromDate.toDateTime(),
        end: range.toDate.toDateTime(),
      ),
      firstDate: DateTime(2020),
      lastDate: today.toDateTime(),
    );
    if (picked == null) return;
    ref
        .read(cashbookRangeProvider)
        .setDraftRange(
          ReportDateRange(
            fromDate: ReportDate.fromDateTime(picked.start),
            toDate: ReportDate.fromDateTime(picked.end),
          ),
        );
  }
}

class _CurrencyField extends StatefulWidget {
  const _CurrencyField({
    required this.initial,
    required this.hint,
    required this.onChanged,
  });
  final String initial, hint;
  final ValueChanged<String> onChanged;

  @override
  State<_CurrencyField> createState() => _CurrencyFieldState();
}

class _CurrencyFieldState extends State<_CurrencyField> {
  late final _text = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _text,
    maxLength: 3,
    textCapitalization: TextCapitalization.characters,
    decoration: InputDecoration(
      isDense: true,
      border: const OutlineInputBorder(),
      hintText: widget.hint,
      helperText: context.l10n.cashbookCurrencyHelper,
      counterText: '',
    ),
    onChanged: widget.onChanged,
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: Theme.of(
      context,
    ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
  );
}
