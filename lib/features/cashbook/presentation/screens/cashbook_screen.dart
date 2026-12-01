import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart' show currentSessionProvider;
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../reports/domain/entities/report_date.dart';
import '../../domain/entities/cashbook_meta.dart';
import '../providers/cashbook_providers.dart';
import '../widgets/cashbook_common.dart';
import '../widgets/cashbook_flow_tab.dart';
import '../widgets/cashbook_format.dart';
import '../widgets/cashbook_filter_panel.dart';
import '../widgets/expense_form_dialog.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';

class CashbookScreen extends ConsumerWidget {
  const CashbookScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (!AccessPolicy.canCashbook(session, 'CASHBOOK_VIEW')) {
      return CashbookAccessDenied(message: context.l10n.cashbookNoAccess);
    }
    return _CashbookWorkspace(
      key: ValueKey(AccessPolicy.cashbookScope(session)),
    );
  }
}

class _CashbookWorkspace extends ConsumerStatefulWidget {
  const _CashbookWorkspace({super.key});

  @override
  ConsumerState<_CashbookWorkspace> createState() => _CashbookWorkspaceState();
}

class _CashbookWorkspaceState extends ConsumerState<_CashbookWorkspace> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(cashbookFlowProvider).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = ref.watch(currentSessionProvider);
    final flow = ref.watch(cashbookFlowProvider);
    final meta = ref.watch(cashbookRangeProvider.select((c) => c.meta));
    final range = ref.watch(cashbookRangeProvider.select((c) => c.applied));
    return Scaffold(
      floatingActionButton: AccessPolicy.canCashbook(session, 'CASHBOOK_CREATE')
          // Icon-only "+" like the other screens; the tooltip names it.
          ? FloatingActionButton(
              key: const ValueKey('cashbook-create-action'),
              tooltip: l10n.cashbookRecordExpenseTitle,
              onPressed: () => showExpenseFormDialog(context),
              child: const Icon(Icons.add),
            )
          : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final gutter = CashbookLayout.of(constraints.maxWidth).gutter;
          return RefreshIndicator(
            onRefresh: flow.refresh,
            child: SingleChildScrollView(
              key: const PageStorageKey('cashbook-workspace'),
              physics: const AlwaysScrollableScrollPhysics(),
              // The bottom inset keeps the list end clear of the floating button.
              padding: EdgeInsets.fromLTRB(gutter, gutter, gutter, 88),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1400),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _ScopeHeader(
                        meta: meta,
                        range: range.range,
                        loading: flow.loading,
                        onRefresh: flow.refresh,
                      ),
                      SizedBox(
                        height: 4,
                        child: flow.loading
                            ? const LinearProgressIndicator()
                            : const SizedBox.shrink(),
                      ),
                      const SizedBox(height: 12),
                      if (flow.accessFailure != null)
                        CashbookAccessDenied(
                          message: flow.accessFailure!.message,
                          checking: flow.checkingAccess,
                          onRetry: flow.retryAccess,
                        )
                      else
                        const CashbookFlowTab(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// What the figures below describe, in one bar that opens the period
/// filters: the applied range and currency, then the restaurant's timezone.
class _ScopeHeader extends ConsumerWidget {
  const _ScopeHeader({
    required this.meta,
    required this.range,
    required this.loading,
    required this.onRefresh,
  });

  final CashbookMeta? meta;
  final ReportDateRange range;
  final bool loading;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final meta = this.meta;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Material(
                key: const ValueKey('cashbook-filter-summary'),
                color: colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.mdAll,
                  side: BorderSide(color: colors.outline),
                ),
                child: InkWell(
                  borderRadius: AppRadius.mdAll,
                  onTap: () => openCashbookFilters(context, ref),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 56),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: context
                                .tone(AppTone.primary)
                                .background,
                            child: Icon(
                              Icons.event_outlined,
                              size: 20,
                              color: colors.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(text: cashbookRangeLabel(range)),
                                      TextSpan(
                                        text: l10n.reportDaysCountDot(
                                          range.daysCount,
                                        ),
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                                if (meta != null)
                                  Text(meta.currencyCode, style: muted),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Icon(Icons.tune, size: 20, color: colors.primary),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            l10n.reportFilterBtn,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: colors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.reportReloadTooltip,
              onPressed: loading ? null : onRefresh,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        if (meta != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Text(
              l10n.cashbookTimezonePrefix(meta.timezone),
              style: muted,
            ),
          ),
      ],
    );
  }
}
