import 'package:flutter/material.dart';

import '../../domain/entities/report_money.dart';
import '../../../../core/ui/widgets/stat_tile.dart';

class ReportKpiCard extends StatelessWidget {
  final String title;
  final String valueText;
  final String? subtitle;
  final String? tooltip;
  final IconData icon;
  final Color? color;
  final String? secondaryText;
  final StatTileSize size;

  const ReportKpiCard({
    super.key,
    required this.title,
    required this.valueText,
    required this.icon,
    this.subtitle,
    this.tooltip,
    this.color,
    this.secondaryText,
    this.size = StatTileSize.regular,
  });

  factory ReportKpiCard.money({
    Key? key,
    required String title,
    required ReportMoney money,
    required IconData icon,
    String? subtitle,
    String? tooltip,
    Color? color,
    String? secondaryText,
    StatTileSize size = StatTileSize.regular,
  }) {
    return ReportKpiCard(
      key: key,
      title: title,
      valueText: money.formatted,
      subtitle: subtitle,
      tooltip: tooltip,
      icon: icon,
      color: color,
      secondaryText: secondaryText,
      size: size,
    );
  }

  factory ReportKpiCard.count({
    Key? key,
    required String title,
    required int count,
    required IconData icon,
    String? subtitle,
    String? tooltip,
    Color? color,
    String? secondaryText,
    String unit = '',
    StatTileSize size = StatTileSize.regular,
  }) {
    final text = unit.isNotEmpty ? '$count $unit' : '$count';
    return ReportKpiCard(
      key: key,
      title: title,
      valueText: text,
      subtitle: subtitle,
      tooltip: tooltip,
      icon: icon,
      color: color,
      secondaryText: secondaryText,
      size: size,
    );
  }

  @override
  Widget build(BuildContext context) => Padding(
    // The outer gap the tile had as a Card, so grids keep their spacing.
    padding: const EdgeInsets.all(4),
    child: StatTile(
      label: title,
      value: valueText,
      hint: secondaryText ?? subtitle,
      icon: icon,
      color: color ?? Theme.of(context).colorScheme.primary,
      tooltip: tooltip,
      size: size,
      // Rows of regular tiles keep one height; other sizes size to content.
      minHeight: size == StatTileSize.regular ? 132 : 0,
    ),
  );
}
