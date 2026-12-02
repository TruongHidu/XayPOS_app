import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/platform/external_link_opener.dart';

/// Compact links to the public Privacy Policy and Terms of Use shown on the
/// login screen so people (and store reviewers) can read them before sign-in.
class LegalLinks extends ConsumerWidget {
  const LegalLinks({super.key});

  Future<void> _open(BuildContext context, WidgetRef ref, String url) async {
    final opened = await openExternalWebLink(
      ref.read(externalLinkOpenerProvider),
      url,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.maybeOf(context)
        ?..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(context.l10n.qrOpenLinkFailed)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final links = ref.watch(legalLinksProvider);
    final hasPrivacy = parseExternalWebUri(links.privacy) != null;
    final hasTerms = parseExternalWebUri(links.terms) != null;
    if (!hasPrivacy && !hasTerms) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final l10n = context.l10n;
    final muted = theme.colorScheme.onSurfaceVariant;

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.xs,
      runSpacing: 0,
      children: [
        if (hasPrivacy)
          _LegalLinkButton(
            key: const ValueKey('login-privacy-link'),
            label: l10n.settingsPrivacyPolicy,
            onTap: () => _open(context, ref, links.privacy),
          ),
        if (hasPrivacy && hasTerms)
          ExcludeSemantics(
            child: Text(
              '·',
              style: theme.textTheme.bodySmall?.copyWith(color: muted),
            ),
          ),
        if (hasTerms)
          _LegalLinkButton(
            key: const ValueKey('login-terms-link'),
            label: l10n.settingsTermsOfUse,
            onTap: () => _open(context, ref, links.terms),
          ),
      ],
    );
  }
}

class _LegalLinkButton extends StatelessWidget {
  const _LegalLinkButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      link: true,
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.smAll,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: AppSpacing.xs,
          ),
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              decoration: TextDecoration.underline,
              decorationColor: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
