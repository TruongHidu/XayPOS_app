import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../order/domain/entities/order_entities.dart' show ServiceType;
import '../../../reports/domain/entities/report_date.dart';
import '../../../reports/domain/entities/report_enums.dart';
import '../../domain/entities/reference_margin_filters.dart';
import 'reference_margin_common.dart';
import 'reference_margin_format.dart';

/// Edits the draft query only; nothing is fetched until Apply.
class MarginFilters extends StatefulWidget {
  const MarginFilters({
    super.key,
    required this.filter,
    required this.busy,
    required this.layout,
    required this.onRangeChanged,
    required this.onCurrencyChanged,
    required this.onServiceChanged,
    required this.onSourceChanged,
    required this.onApply,
    required this.onReset,
    required this.onRefresh,
    this.dirty = false,
    this.validationError,
  });
  final ReferenceMarginFilter filter;
  final bool busy, dirty;
  final MarginLayout layout;
  final String? validationError;
  final ValueChanged<ReportDateRange> onRangeChanged;
  final ValueChanged<String?> onCurrencyChanged;
  final ValueChanged<ServiceType?> onServiceChanged;
  final ValueChanged<ReportSourceChannel?> onSourceChanged;
  final VoidCallback onApply, onReset, onRefresh;

  @override
  State<MarginFilters> createState() => _MarginFiltersState();
}

class _MarginFiltersState extends State<MarginFilters> {
  late final TextEditingController _currency;
  @override
  void initState() {
    super.initState();
    _currency = TextEditingController(text: widget.filter.currencyCode ?? '');
  }

  @override
  void didUpdateWidget(covariant MarginFilters oldWidget) {
    super.didUpdateWidget(oldWidget);
    final current = widget.filter.currencyCode ?? '';
    if (_currency.text.trim().toUpperCase() != current.trim().toUpperCase()) {
      _currency.value = TextEditingValue(
        text: current,
        selection: TextSelection.collapsed(offset: current.length),
      );
    }
  }

  @override
  void dispose() {
    _currency.dispose();
    super.dispose();
  }

  Future<void> _pickRange() async {
    final l10n = context.l10n;
    final range = widget.filter.range;
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: DateTimeRange(
        start: range.fromDate.toDateTime(),
        end: range.toDate.toDateTime(),
      ),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: l10n.marginDateRangeHelp,
    );
    if (!mounted || picked == null) return;
    widget.onRangeChanged(
      ReportDateRange(
        fromDate: ReportDate.fromDateTime(picked.start),
        toDate: ReportDate.fromDateTime(picked.end),
      ),
    );
  }

  int get _extraCount => [
    widget.filter.currencyCode,
    widget.filter.serviceType,
    widget.filter.sourceChannel,
  ].where((value) => value != null).length;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final filter = widget.filter;
    final compact = widget.layout == MarginLayout.compact;
    final presets = <(String, ReportDateRange)>[
      (l10n.reportPresetToday, ReportDateRange.today()),
      (l10n.reportPresetYesterday, ReportDateRange.yesterday()),
      (l10n.reportPresetLast7Days, ReportDateRange.last7Days()),
      (l10n.reportPresetLast30Days, ReportDateRange.last30Days()),
      (l10n.reportPresetThisMonth, ReportDateRange.thisMonth()),
    ];
    final range = filter.range;
    final dateButton = OutlinedButton.icon(
      key: const ValueKey('margin-date-range'),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        alignment: Alignment.centerLeft,
      ),
      onPressed: _pickRange,
      icon: const Icon(Icons.date_range),
      label: Text(
        l10n.marginDateRangeDisplay(
          range.fromDate.formatDisplay(),
          range.toDate.formatDisplay(),
          range.daysCount,
        ),
      ),
    );
    final extras = [
      TextFormField(
        key: const ValueKey('margin-currency'),
        controller: _currency,
        textCapitalization: TextCapitalization.characters,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp('[a-zA-Z]')),
          LengthLimitingTextInputFormatter(3),
        ],
        decoration: InputDecoration(
          labelText: l10n.marginCurrencyLabel,
          hintText: l10n.marginCurrencyHint,
          prefixIcon: const Icon(Icons.monetization_on_outlined),
          border: const OutlineInputBorder(),
        ),
        onChanged: (value) => widget.onCurrencyChanged(
          value.trim().isEmpty ? null : value.trim().toUpperCase(),
        ),
      ),
      DropdownButtonFormField<ServiceType?>(
        key: ValueKey(('margin-service', filter.serviceType)),
        value: filter.serviceType,
        isExpanded: true,
        isDense: false,
        itemHeight: null,
        decoration: InputDecoration(
          labelText: l10n.marginServiceTypeLabel,
          border: const OutlineInputBorder(),
        ),
        items: [
          DropdownMenuItem(value: null, child: Text(l10n.commonAll)),
          DropdownMenuItem(
            value: ServiceType.dineIn,
            child: Text(l10n.orderLabelServiceDineIn),
          ),
          DropdownMenuItem(
            value: ServiceType.takeaway,
            child: Text(l10n.orderLabelServiceTakeaway),
          ),
        ],
        onChanged: widget.onServiceChanged,
      ),
      DropdownButtonFormField<ReportSourceChannel?>(
        key: ValueKey(('margin-source', filter.sourceChannel)),
        value: filter.sourceChannel,
        isExpanded: true,
        isDense: false,
        itemHeight: null,
        decoration: InputDecoration(
          labelText: l10n.marginSourceChannelLabel,
          border: const OutlineInputBorder(),
        ),
        items: [
          DropdownMenuItem(value: null, child: Text(l10n.commonAll)),
          for (final source in ReportSourceChannel.values)
            DropdownMenuItem(
              value: source,
              child: Text(marginSourceChannelLabel(source, l10n)),
            ),
        ],
        onChanged: widget.onSourceChanged,
      ),
    ];
    final extraGrid = ResponsiveColumns(
      minColumnWidth: 220 * marginTextScale(context).clamp(1.0, 2.0),
      maxColumns: 3,
      spacing: 12,
      children: extras,
    );
    return MarginSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.reportQuickSelect,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in presets)
                ChoiceChip(
                  label: Text(preset.$1),
                  selected: range == preset.$2,
                  onSelected: (_) => widget.onRangeChanged(preset.$2),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (compact) ...[
            dateButton,
            const SizedBox(height: 4),
            Theme(
              data: theme.copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                key: const PageStorageKey('margin-more-filters'),
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(bottom: 8),
                title: Text(
                  _extraCount == 0
                      ? l10n.marginMoreFilters
                      : l10n.marginMoreFiltersCount(_extraCount),
                ),
                children: [extraGrid],
              ),
            ),
          ] else ...[
            Align(alignment: Alignment.centerLeft, child: dateButton),
            const SizedBox(height: 12),
            extraGrid,
            const SizedBox(height: 12),
          ],
          Wrap(
            alignment: WrapAlignment.end,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              if (widget.dirty)
                Row(
                  key: const ValueKey('margin-filter-dirty'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit_note,
                      size: 20,
                      color: theme.colorScheme.tertiary,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        l10n.marginDirtyFilters,
                        style: TextStyle(color: theme.colorScheme.tertiary),
                      ),
                    ),
                  ],
                ),
              TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: widget.busy ? null : widget.onReset,
                child: Text(l10n.commonReset),
              ),
              OutlinedButton.icon(
                key: const ValueKey('margin-refresh'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(48, 48),
                ),
                onPressed: widget.busy ? null : widget.onRefresh,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.commonRefresh),
              ),
              FilledButton.icon(
                key: const ValueKey('margin-apply'),
                style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: widget.busy ? null : widget.onApply,
                icon: const Icon(Icons.filter_alt_outlined),
                label: Text(l10n.commonApply),
              ),
            ],
          ),
          if (widget.validationError != null)
            MarginNotice(message: widget.validationError!, error: true),
        ],
      ),
    );
  }
}
