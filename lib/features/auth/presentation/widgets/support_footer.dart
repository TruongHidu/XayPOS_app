import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/environment.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/platform/external_link_opener.dart';
import '../../../../app/theme/app_tokens.dart';

/// Ways to reach Xây POS: the hotline and, when configured, the website.
/// Used under the login form and on every screen that blocks the app.
class SupportLinks extends ConsumerWidget {
  const SupportLinks({super.key, this.stackActions, this.showWebsite = true});

  /// Null decides from the width and the text size.
  final bool? stackActions;

  /// Whether to show the website link alongside the hotline.
  final bool showWebsite;

  static String get _phone => Environment.supportPhone;

  /// Only a real web address is offered; anything else stays hidden.
  static Uri? get website {
    final uri = Uri.tryParse(Environment.supportWebUrl);
    return uri != null &&
            (uri.scheme == 'https' || uri.scheme == 'http') &&
            uri.host.isNotEmpty
        ? uri
        : null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future<void> open(Uri uri, String fallback) async {
      var opened = false;
      try {
        opened = await ref.read(externalLinkOpenerProvider)(uri);
      } on Object {
        opened = false;
      }
      if (!opened && context.mounted) {
        ScaffoldMessenger.maybeOf(context)
          ?..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(fallback)));
      }
    }

    final l10n = context.l10n;
    final web = showWebsite ? website : null;
    Widget footer(bool stack) => SupportFooter(
      phone: _phone,
      onCall: () => open(
        Uri(scheme: 'tel', path: _phone.replaceAll(RegExp(r'[^0-9+]'), '')),
        l10n.authSupportCallFailed(_phone),
      ),
      webLabel: web?.host.replaceFirst('www.', ''),
      onWeb: web == null
          ? null
          : () => open(web, l10n.authSupportWebFailed(web.host)),
      stackActions: stack,
    );
    // A known answer skips the LayoutBuilder, which cannot report an
    // intrinsic height.
    if (stackActions != null) return footer(stackActions!);
    return LayoutBuilder(
      builder: (context, box) => footer(shouldStack(context, box.maxWidth)),
    );
  }

  /// Hotline and website side by side only when both fit on one line.
  static bool shouldStack(BuildContext context, double width) {
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return width < 370 * scale.clamp(1, 1.5);
  }
}

/// Hotline and website links with a one-line hint. The website link is left
/// out when no address is configured.
class SupportFooter extends StatelessWidget {
  const SupportFooter({
    super.key,
    required this.phone,
    required this.onCall,
    required this.stackActions,
    this.webLabel,
    this.onWeb,
  });

  /// Shown as typed in the configuration, e.g. "1900 6522".
  final String phone;
  final VoidCallback onCall;
  final bool stackActions;

  /// Host shown for the website, e.g. "xaypos.vn"; null hides the link.
  final String? webLabel;
  final VoidCallback? onWeb;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final actions = [
      _FooterAction(
        key: const ValueKey('support-call'),
        icon: Icons.phone_outlined,
        text: l10n.authSupportCallPrefix,
        highlightedText: phone,
        semanticsLabel: l10n.authSupportCallSemantics(phone),
        onTap: onCall,
      ),
      if (webLabel != null && onWeb != null)
        _FooterAction(
          key: const ValueKey('support-web'),
          icon: Icons.language,
          text: '',
          highlightedText: webLabel,
          semanticsLabel: l10n.authSupportWebSemantics(webLabel!),
          onTap: onWeb!,
        ),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (stackActions || actions.length == 1)
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.lg,
            runSpacing: 0,
            children: actions,
          )
        else
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(child: actions.first),
              const SizedBox(width: AppSpacing.sm),
              Flexible(child: actions.last),
            ],
          ),
        Text(
          webLabel == null
              ? l10n.authSupportHintPhoneOnly
              : l10n.authSupportHintPhoneAndWeb,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _FooterAction extends StatelessWidget {
  const _FooterAction({
    super.key,
    required this.icon,
    required this.text,
    required this.semanticsLabel,
    required this.onTap,
    this.highlightedText,
  });

  final IconData icon;
  final String text;
  final String? highlightedText;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Semantics(
      link: true,
      label: semanticsLabel,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.smAll,
        child: ConstrainedBox(
          // Comfortable to tap with a thumb.
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: colors.primary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text.rich(
                    TextSpan(
                      text: text,
                      children: [
                        if (highlightedText != null)
                          TextSpan(
                            text: highlightedText,
                            style: TextStyle(
                              color: colors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
