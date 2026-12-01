import 'package:flutter/material.dart';

import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/staff_member.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';

/// "14/11/2026 12:28", or "Chưa đăng nhập".
String staffDate(DateTime? value, [AppLocalizations? l10n]) {
  final date = value?.toLocal();
  if (date == null) return (l10n ?? currentL10n).staffNeverLoggedIn;
  String twoDigits(int number) => number.toString().padLeft(2, '0');
  return '${twoDigits(date.day)}/${twoDigits(date.month)}/${date.year} '
      '${twoDigits(date.hour)}:${twoDigits(date.minute)}';
}

/// Initials on a tinted disc; decorative, the name is read next to it.
class StaffAvatar extends StatelessWidget {
  const StaffAvatar({super.key, required this.name, this.radius = 22});
  final String name;
  final double radius;

  String get _initials {
    final words = name.trim().split(RegExp(r'\s+'));
    if (words.first.isEmpty) return '?';
    final initials = words.length > 1
        ? '${words.first.characters.first}${words.last.characters.first}'
        : words.first.characters.first;
    return initials.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExcludeSemantics(
      child: CircleAvatar(
        radius: radius,
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
        child: Text(
          _initials,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          textScaler: TextScaler.noScaling,
        ),
      ),
    );
  }
}

/// Role and status, each with a word and an icon.
class StaffBadges extends StatelessWidget {
  const StaffBadges({super.key, required this.staff});
  final StaffMember staff;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: AppSpacing.sm - 2,
      runSpacing: AppSpacing.xs,
      children: [
        StatusBadge(
          icon: Icons.badge_outlined,
          label: staff.role.name,
          maxLines: 3,
        ),
        StatusBadge(
          icon: staff.active
              ? Icons.check_circle_outline
              : Icons.block_outlined,
          label: staff.active
              ? l10n.staffStatusActive
              : l10n.staffStatusDisabled,
          tone: staff.active ? AppTone.success : AppTone.neutral,
        ),
      ],
    );
  }
}

/// One staff member as a compact row: tapping it opens the details, the
/// actions sit behind [trailing]. A protected account has no actions and
/// says why in [protectedReason].
class StaffMemberCard extends StatelessWidget {
  const StaffMemberCard({
    super.key,
    required this.staff,
    required this.onTap,
    this.trailing,
    this.protectedReason,
  });

  final StaffMember staff;
  final VoidCallback onTap;
  final Widget? trailing;
  final String? protectedReason;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          trailing == null ? AppSpacing.lg : AppSpacing.xs,
          AppSpacing.md,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StaffAvatar(name: staff.name),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    staff.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(staff.email, style: muted),
                  const SizedBox(height: AppSpacing.xs + 2),
                  StaffBadges(staff: staff),
                  const SizedBox(height: AppSpacing.xs),
                  _Line(
                    icon: Icons.schedule_outlined,
                    text: staff.lastLoginAt == null
                        ? l10n.staffNeverLoggedIn
                        : l10n.staffLastLoginPrefix(
                            staffDate(staff.lastLoginAt, l10n),
                          ),
                  ),
                  if (protectedReason != null) ...[
                    const SizedBox(height: AppSpacing.xs),
                    _Line(icon: Icons.lock_outline, text: protectedReason!),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 14, color: color),
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
