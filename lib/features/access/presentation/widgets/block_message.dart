import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../auth/presentation/widgets/brand_logo.dart';

/// One layout for every screen that stops the user before the app: a simple
/// picture, a title, a short reason in plain words, the one thing to do next
/// and how to reach support. No error codes.
class BlockMessage extends StatelessWidget {
  const BlockMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.tone = AppTone.primary,
    this.account,
    this.notice,
    this.actions = const [],
    this.footer,
  });

  final IconData icon;
  final AppTone tone;
  final String title, message;

  /// Who is signed in, above the picture, when that matters.
  final Widget? account;

  /// A short status under the buttons, e.g. "Chưa thấy gói hoạt động".
  final Widget? notice;

  /// The main button first; the rest are quieter.
  final List<Widget> actions;

  /// Support links at the bottom of the screen.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final t = context.tone(tone);
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.surface,
                border: Border(
                  bottom: BorderSide(color: colors.outlineVariant),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: XayPosWordmark(height: 28),
                ),
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) => SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: (box.maxHeight - 2 * AppSpacing.xl).clamp(
                        0,
                        double.infinity,
                      ),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (account != null) ...[
                              account!,
                              const SizedBox(height: AppSpacing.lg),
                            ],
                            Center(
                              child: ExcludeSemantics(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: t.background,
                                    shape: BoxShape.circle,
                                  ),
                                  child: SizedBox.square(
                                    dimension: 72,
                                    child: Icon(
                                      icon,
                                      size: 34,
                                      color: t.foreground,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Semantics(
                              header: true,
                              child: Text(
                                title,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              message,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            for (final (index, action) in actions.indexed) ...[
                              if (index > 0)
                                const SizedBox(height: AppSpacing.md),
                              action,
                            ],
                            if (notice != null) ...[
                              const SizedBox(height: AppSpacing.md),
                              notice!,
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (footer != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.xs,
                  AppSpacing.lg,
                  AppSpacing.lg,
                ),
                child: footer,
              ),
          ],
        ),
      ),
    );
  }
}

/// A numbered step: the order in which to do things is part of the message.
class BlockStep extends StatelessWidget {
  const BlockStep({
    super.key,
    required this.number,
    required this.child,
    required this.caption,
    this.current = false,
  });

  final int number;
  final Widget child;
  final String caption;

  /// The step to do now: a filled number.
  final bool current;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: CircleAvatar(
              radius: 14,
              backgroundColor: current
                  ? colors.primary
                  : colors.primaryContainer,
              foregroundColor: current
                  ? colors.onPrimary
                  : colors.onPrimaryContainer,
              child: Text(
                '$number',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: current ? colors.onPrimary : colors.onPrimaryContainer,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              child,
              const SizedBox(height: AppSpacing.xs + 2),
              Text(
                caption,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// A short status in a tinted box, read out when it appears.
class BlockNotice extends StatelessWidget {
  const BlockNotice({
    super.key,
    required this.title,
    required this.message,
    this.tone = AppTone.warning,
    this.icon = Icons.info_outline,
    this.messageKey,
  });

  final String title, message;
  final AppTone tone;
  final IconData icon;
  final Key? messageKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.tone(tone);
    return Semantics(
      liveRegion: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: t.background,
          border: Border.all(color: t.border),
          borderRadius: AppRadius.smAll,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: t.foreground),
              const SizedBox(width: AppSpacing.sm + 2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: t.foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      message,
                      key: messageKey,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: t.foreground,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Who am I signed in as": restaurant and email, so nobody pays for the
/// wrong account.
class BlockAccount extends StatelessWidget {
  const BlockAccount({super.key, required this.name, required this.email});
  final String name, email;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outlineVariant),
        borderRadius: AppRadius.smAll,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            ExcludeSemantics(
              child: CircleAvatar(
                radius: 18,
                backgroundColor: colors.primaryContainer,
                foregroundColor: colors.onPrimaryContainer,
                child: Text(
                  name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm + 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    context.l10n.accessSignedInAs(email),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
