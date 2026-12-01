import 'package:timezone/data/latest_all.dart' as timezone_data;
import 'package:timezone/timezone.dart' as timezone;
import '../../../../core/l10n/app_l10n.dart';
import '../../../reports/domain/entities/report_date.dart';
import '../../../reports/domain/entities/report_enums.dart';
import '../../../reports/domain/entities/report_money.dart';
import '../../domain/entities/reference_margin_enums.dart';
import '../../domain/entities/reference_margin_report.dart';

String marginMoney(
  ReportMoney? value,
  String currency, [
  AppLocalizations? l10n,
]) => value?.format(currencyCode: currency) ?? (l10n ?? currentL10n).marginUnknownAmount;

String marginPercent(
  ReferenceMarginPercent? value, [
  AppLocalizations? l10n,
]) => value?.formatted ?? (l10n ?? currentL10n).marginNotApplicable;

String marginCoverageStatusLabel(
  CostCoverageStatus status, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (status) {
    CostCoverageStatus.complete => t.marginCoverageComplete,
    CostCoverageStatus.partial => t.marginCoveragePartial,
    CostCoverageStatus.unavailable => t.marginCoverageUnavailable,
    CostCoverageStatus.noData => t.marginCoverageNoData,
  };
}

String marginCoverageFilterLabel(
  CostCoverageFilter filter, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (filter) {
    CostCoverageFilter.all => t.marginFilterAllOrders,
    CostCoverageFilter.complete => t.marginCoverageComplete,
    CostCoverageFilter.excluded => t.marginFilterMissingCost,
  };
}

String marginOrderSortLabel(
  ReferenceMarginOrderSort sort, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (sort) {
    ReferenceMarginOrderSort.completedAt => t.marginSortCompletedAt,
    ReferenceMarginOrderSort.netSalesAmount => t.marginSortNetSales,
    ReferenceMarginOrderSort.referenceCostAmount => t.marginSortRefCost,
    ReferenceMarginOrderSort.referenceMarginAmount => t.marginSortRefMargin,
  };
}

String marginIssueLabel(
  ReferenceMarginIssue issue, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (issue.code) {
    'INCOMPLETE' => t.marginIssueIncomplete,
    'UNAVAILABLE' => t.marginIssueUnavailable,
    'LEGACY_UNAVAILABLE' => t.marginIssueLegacy,
    'NO_ELIGIBLE_ITEMS' => t.marginIssueNoEligible,
    _ => t.marginIssueOther(issue.code),
  };
}

String marginGranularityLabel(
  ReportGranularity granularity, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (granularity) {
    ReportGranularity.day => t.reportGranularityDay,
    ReportGranularity.month => t.reportGranularityMonth,
  };
}

String marginSourceChannelLabel(
  ReportSourceChannel channel, [
  AppLocalizations? l10n,
]) {
  final t = l10n ?? currentL10n;
  return switch (channel) {
    ReportSourceChannel.cashier => t.reportSourceCashier,
    ReportSourceChannel.waiter => t.reportSourceWaiter,
    ReportSourceChannel.qrStatic => t.reportSourceQrStatic,
    ReportSourceChannel.qrTable => t.reportSourceQrTable,
  };
}

/// Short bucket label for chart axes and tables: dd/MM or MM/yyyy.
String marginBucketLabel(ReportDate date, ReportGranularity granularity) {
  String two(int number) => number.toString().padLeft(2, '0');
  return granularity == ReportGranularity.month
      ? '${two(date.month)}/${date.year}'
      : '${two(date.day)}/${two(date.month)}';
}

bool _zonesReady = false;

/// Uses the report's restaurant timezone, never the device's local timezone.
/// An unsupported zone remains readable and explicitly identifies UTC.
String marginTimestamp(DateTime value, String zone) {
  if (!_zonesReady) {
    timezone_data.initializeTimeZones();
    _zonesReady = true;
  }
  DateTime date;
  var label = zone;
  try {
    date = timezone.TZDateTime.from(value, timezone.getLocation(zone));
  } on Object {
    date = value.toUtc();
    label = 'UTC';
  }
  String two(int number) => number.toString().padLeft(2, '0');
  return '${two(date.day)}/${two(date.month)}/${date.year} '
      '${two(date.hour)}:${two(date.minute)} · $label';
}
