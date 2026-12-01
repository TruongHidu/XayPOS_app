import 'package:flutter/material.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/reference_margin_enums.dart';
import '../../domain/entities/reference_margin_report.dart';
import 'reference_margin_common.dart';
import 'reference_margin_format.dart';
import '../../../../app/theme/app_tokens.dart';

/// States the scope of every covered figure before the figures themselves.
class MarginCoverageCard extends StatelessWidget {
  const MarginCoverageCard({
    super.key,
    required this.value,
    required this.onExcluded,
  });
  final ReferenceMarginSummary value;
  final VoidCallback onExcluded;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final status = value.costCoverageStatus;
    final style = marginCoverageStyle(context, status);
    final completed = value.completedOrderCount;
    final progress = completed == 0
        ? 0.0
        : (value.fullyCostedOrderCount / completed).clamp(0.0, 1.0);
    final textStyle = TextStyle(color: style.foreground);
    return MarginSectionCard(
      color: style.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(style.icon, color: style.foreground, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.marginCoverageLevelTitle,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: style.foreground,
                      ),
                    ),
                    Text(
                      marginCoverageStatusLabel(status, l10n),
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: style.foreground,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: AppRadius.pillAll,
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              color: style.foreground,
              backgroundColor: style.foreground.withValues(alpha: 0.15),
              semanticsLabel: l10n.marginCoveragePercentSemantics,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.marginCoveragePercentLabel(
              marginPercent(value.orderCoveragePercent, l10n),
            ),
            style: textStyle.copyWith(fontWeight: FontWeight.w600),
          ),
          Text(
            l10n.marginCoverageCounts(
              value.fullyCostedOrderCount,
              value.excludedOrderCount,
            ),
            style: textStyle,
          ),
          if (status == CostCoverageStatus.partial ||
              status == CostCoverageStatus.unavailable) ...[
            const SizedBox(height: 8),
            Text(l10n.marginCoveragePartialNote, style: textStyle),
          ],
          if (status == CostCoverageStatus.noData) ...[
            const SizedBox(height: 8),
            Text(l10n.marginCoverageNoDataNote, style: textStyle),
          ],
          if (value.costIssues.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final issue in value.costIssues)
                  Tooltip(
                    message: issue.code,
                    child: Chip(
                      visualDensity: VisualDensity.compact,
                      backgroundColor: theme.colorScheme.surface,
                      side: BorderSide.none,
                      label: Text(
                        l10n.marginIssueChipText(
                          marginIssueLabel(issue, l10n),
                          issue.orderCount,
                          issue.itemCount,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
          if (value.costIssues.length > 1) ...[
            const SizedBox(height: 6),
            Text(
              l10n.marginMultipleIssuesNote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: style.foreground,
              ),
            ),
          ],
          if (value.excludedOrderCount > 0) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.tonalIcon(
                key: const ValueKey('margin-view-excluded'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(48, 48),
                  backgroundColor: theme.colorScheme.surface,
                  foregroundColor: theme.colorScheme.onSurface,
                ),
                onPressed: onExcluded,
                icon: const Icon(Icons.search),
                label: Text(l10n.marginViewMissingCostBtn),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
