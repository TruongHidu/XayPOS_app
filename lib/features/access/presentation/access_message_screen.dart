import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme/app_status_colors.dart';
import '../../../core/auth/access_policy.dart';
import '../../../core/config/environment.dart';
import '../../../core/l10n/app_l10n.dart';
import '../../../core/platform/external_link_opener.dart';
import '../../auth/domain/entities/user_role.dart';
import '../../auth/presentation/screens/account_deletion_screen.dart';
import '../../auth/presentation/widgets/support_footer.dart';
import '../../subscription/domain/entities/entitlement.dart';
import 'widgets/block_message.dart';

/// Web and desktop may link to the web payment page; the store apps may not.
bool get _canLinkToPayment =>
    kIsWeb ||
    (defaultTargetPlatform != TargetPlatform.iOS &&
        defaultTargetPlatform != TargetPlatform.android);

class AccessMessageScreen extends ConsumerStatefulWidget {
  const AccessMessageScreen({
    super.key,
    required this.title,
    required this.ownerMessage,
    this.staffMessage,
    this.offerSubscription = false,
  });

  final String title;
  final String ownerMessage;
  final String? staffMessage;

  /// Lets the owner buy or renew a package on the web, then re-check here.
  /// Only the owner can buy (the web page is owner-only), and the offer is
  /// left out of the store apps (iOS and Android), where App Store and Google
  /// Play rules forbid sending users outside the app to pay for a digital
  /// service.
  final bool offerSubscription;

  @override
  ConsumerState<AccessMessageScreen> createState() =>
      _AccessMessageScreenState();
}

class _AccessMessageScreenState extends ConsumerState<AccessMessageScreen> {
  bool _checking = false;

  /// Shown under the steps after a re-check that found no active package.
  String? _notActiveYet;

  Future<void> _openSubscription() async {
    final uri = Uri.tryParse(Environment.subscribeUrl);
    var opened = false;
    if (uri != null && (uri.scheme == 'https' || uri.scheme == 'http')) {
      try {
        opened = await ref.read(externalLinkOpenerProvider)(uri);
      } on Object {
        opened = false;
      }
    }
    if (!opened && mounted) {
      ScaffoldMessenger.maybeOf(context)
        ?..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(context.l10n.accessOpenSubscribeFailed)),
        );
    }
  }

  /// After paying on the web: reload the package; the router moves on once
  /// it is active.
  Future<void> _recheck() async {
    setState(() {
      _checking = true;
      _notActiveYet = null;
    });
    try {
      await ref.read(authControllerProvider).revalidateAccess();
    } finally {
      if (mounted) setState(() => _checking = false);
    }
    if (!mounted) return;
    final status = ref
        .read(authControllerProvider)
        .state
        .session
        ?.subscriptionStatus;
    if (status != SubscriptionStatus.active) {
      setState(() => _notActiveYet = context.l10n.accessPackageNotActiveYet);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(authControllerProvider);
    final session = controller.state.session;
    final user = session?.authenticatedUser;
    final isOwner = user?.role == UserRole.owner;
    final l10n = context.l10n;
    final offer = widget.offerSubscription && isOwner && _canLinkToPayment;
    final storeSubBlockedOwner =
        widget.offerSubscription && isOwner && !_canLinkToPayment;
    final message = storeSubBlockedOwner
        ? l10n.accessSubRequiredStoreOwnerMessage
        : isOwner
        ? widget.ownerMessage
        : widget.staffMessage ?? widget.ownerMessage;
    final renewing = session?.subscriptionStatus == SubscriptionStatus.inactive;
    final logout = TextButton.icon(
      onPressed: _checking ? null : controller.logout,
      icon: const Icon(Icons.logout),
      label: Text(l10n.commonLogout),
    );
    final canDeleteAccount = AccessPolicy.canRequestAccountDeletion(session);
    final deleteAccount = canDeleteAccount
        ? TextButton.icon(
            key: const ValueKey('access-delete-account-button'),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: _checking
                ? null
                : () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AccountDeletionPage(),
                    ),
                  ),
            icon: const Icon(Icons.delete_forever_outlined),
            label: Text(l10n.authDeletionTitle),
          )
        : null;
    return BlockMessage(
      icon: offer || widget.offerSubscription
          ? Icons.workspace_premium_outlined
          : Icons.lock_outline,
      tone: offer ? AppTone.primary : AppTone.neutral,
      title: widget.title,
      message: offer && renewing
          ? l10n.accessPackageExpiredMessage
          : message,
      // Paying for the wrong restaurant is easy to avoid when it is named.
      account: offer && user != null
          ? BlockAccount(
              name: user.restaurantName ?? user.name,
              email: user.email,
            )
          : null,
      actions: offer
          ? [
              BlockStep(
                number: 1,
                current: true,
                caption: l10n.accessStepOpenWebCaption,
                child: FilledButton.icon(
                  key: const ValueKey('subscribe-button'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: _checking ? null : _openSubscription,
                  icon: const Icon(Icons.open_in_new),
                  label: Text(
                    renewing
                        ? l10n.accessRenewPackage
                        : l10n.accessSubscribePackage,
                  ),
                ),
              ),
              BlockStep(
                number: 2,
                caption: l10n.accessStepRecheckCaption,
                child: OutlinedButton.icon(
                  key: const ValueKey('subscription-recheck'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: _checking ? null : _recheck,
                  icon: _checking
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.refresh),
                  label: Text(
                    _checking
                        ? l10n.accessCheckingPackage
                        : l10n.accessRecheckButton,
                  ),
                ),
              ),
              if (_notActiveYet != null)
                BlockNotice(
                  title: l10n.accessNoticeNotActiveTitle,
                  message: _notActiveYet!,
                ),
              Center(child: logout),
              if (deleteAccount != null) Center(child: deleteAccount),
            ]
          : [
              // Nothing to fix here: signing out is the way on.
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: controller.logout,
                icon: const Icon(Icons.logout),
                label: Text(l10n.commonLogout),
              ),
              if (deleteAccount != null) Center(child: deleteAccount),
            ],
      footer: SupportLinks(
        showWebsite: !widget.offerSubscription || _canLinkToPayment,
      ),
    );
  }
}
