import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/confirm_dialog.dart';
import '../../../../core/ui/widgets/qr_preview.dart';
import '../../../auth/presentation/screens/account_deletion_screen.dart';
import '../../../auth/presentation/screens/change_password_page.dart';
import '../../../auth/presentation/widgets/user_role_label.dart';
import '../../../subscription/domain/entities/entitlement.dart';
import '../../../../core/values/vietnam_banks.dart';
import '../../domain/entities/qr_ordering_settings.dart';
import '../../domain/entities/restaurant_profile.dart';
import '../../domain/entities/transfer_account.dart';
import '../providers/settings_providers.dart';
import '../widgets/language_picker_dialog.dart';
import '../widgets/package_feature_labels.dart';
import '../widgets/restaurant_profile_dialog.dart';
import '../widgets/transfer_account_dialog.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/section_header.dart';
import '../../../../core/ui/widgets/responsive_columns.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';

/// Restaurant, package, account and app settings as a short index: each row
/// sums up its part and opens a page of its own; switches change in place.
/// Each group shows only what the signed-in account may see; Tài khoản and
/// Ứng dụng are for everyone.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (session == null) return const SizedBox.shrink();
    final canViewRestaurant = AccessPolicy.hasPermission(
      session,
      'RESTAURANT_PROFILE_VIEW',
    );
    final canManageMenuLink = AccessPolicy.hasPermission(
      session,
      'RESTAURANT_PROFILE_UPDATE',
    );
    final canManageTransferAccount = AccessPolicy.canManageTransferAccount(
      session,
    );
    final canViewPackage = AccessPolicy.hasPermission(
      session,
      'SUBSCRIPTION_VIEW',
    );
    final showTransfer = canViewRestaurant || canManageTransferAccount;
    final l10n = context.l10n;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        // A handful of groups, each loading its own data: keep them all
        // mounted while Cài đặt is open. A lazy ListView would drop the ones
        // scrolled out of view, dispose their providers and refetch on return.
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (canViewRestaurant || showTransfer || canViewPackage) ...[
                _Section(
                  title: l10n.settingsRestaurantSection,
                  icon: Icons.storefront_outlined,
                  children: [
                    if (canViewRestaurant)
                      _RestaurantTile(canEdit: canManageMenuLink),
                    if (showTransfer)
                      _TransferTile(canEdit: canManageTransferAccount),
                    if (canViewPackage) const _PackageTile(),
                  ],
                ),
                const SizedBox(height: 16),
              ],
              if (canViewRestaurant || canManageMenuLink) ...[
                _Section(
                  title: l10n.settingsQrOrderingSection,
                  icon: Icons.qr_code_scanner,
                  children: [
                    if (canViewRestaurant)
                      _QrOrderingSection(
                        canEdit: AccessPolicy.canManageQrOrdering(session),
                        hasTableFeature: AccessPolicy.hasQrOrderingFeature(
                          session,
                          takeaway: false,
                        ),
                        hasTakeawayFeature: AccessPolicy.hasQrOrderingFeature(
                          session,
                          takeaway: true,
                        ),
                      ),
                    if (canManageMenuLink) const _MenuLinkTile(),
                  ],
                ),
                const SizedBox(height: 16),
              ],
              _Section(
                title: l10n.settingsAccountSection,
                icon: Icons.person_outline,
                children: [
                  _NavTile(
                    icon: Icons.account_circle_outlined,
                    title: session.authenticatedUser.name,
                    subtitle:
                        '${session.authenticatedUser.email} · ${userRoleLabel(l10n, session.authenticatedUser.role)}',
                    onTap: () => _openPage(
                      context,
                      title: l10n.settingsMyAccountTitle,
                      allowed: (_) => true,
                      child: (s) => _AccountSection(session: s),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(
                      Icons.logout,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    title: Text(
                      l10n.commonLogout,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                    onTap: ref.read(authControllerProvider).logout,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const _AppSection(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens one part of Cài đặt as a page with a back button. The page closes
/// itself when the account loses the right to see it.
Future<void> _openPage(
  BuildContext context, {
  required String title,
  required bool Function(AppSession session) allowed,
  required Widget Function(AppSession session) child,
}) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (_) => Consumer(
      builder: (context, ref, _) {
        final session = ref.watch(currentSessionProvider);
        if (session == null || !allowed(session)) {
          final route = ModalRoute.of(context);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (route != null && route.isActive) {
              route.navigator?.removeRoute(route);
            }
          });
          return const SizedBox.shrink();
        }
        return Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                child: _InPage(child: child(session)),
              ),
            ),
          ),
        );
      },
    ),
  ),
);

/// Marks a section shown on its own page: the app bar already names it.
class _InPage extends InheritedWidget {
  const _InPage({required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_InPage>() != null;

  @override
  bool updateShouldNotify(_InPage oldWidget) => false;
}

/// An index row: what it is, a short summary, and a chevron to its page.
class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    subtitle: subtitle == null ? null : Text(subtitle!),
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}

/// The subtitle while a summary loads or fails to.
String? _state(AppLocalizations l10n, AsyncValue<Object?> value, String failed) =>
    value.isLoading && !value.hasValue
    ? l10n.settingsLoading
    : value.hasError && !value.hasValue
    ? failed
    : null;

class _RestaurantTile extends ConsumerWidget {
  const _RestaurantTile({required this.canEdit});
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profile = ref.watch(restaurantProfileProvider);
    final value = profile.value;
    final summary = value == null
        ? null
        : [
            value.address,
            value.phone,
          ].where((v) => v != null && v.trim().isNotEmpty).join(' · ');
    return _NavTile(
      icon: Icons.storefront_outlined,
      title: value?.name ?? l10n.settingsRestaurantInfoTitle,
      subtitle:
          _state(l10n, profile, l10n.settingsRestaurantLoadFailed) ??
          (summary == null || summary.isEmpty ? value?.code : summary),
      onTap: () => _openPage(
        context,
        title: l10n.settingsRestaurantSection,
        allowed: (s) =>
            AccessPolicy.hasPermission(s, 'RESTAURANT_PROFILE_VIEW'),
        child: (s) => _RestaurantSection(
          canEdit: AccessPolicy.hasPermission(s, 'RESTAURANT_PROFILE_UPDATE'),
        ),
      ),
    );
  }
}

class _TransferTile extends ConsumerWidget {
  const _TransferTile({required this.canEdit});
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final account = ref.watch(transferAccountProvider);
    final value = account.value;
    final bank = value == null ? null : bankByBin(value.bankBin);
    final number = value?.accountNumber ?? '';
    final tail = number.length > 4
        ? '…${number.substring(number.length - 4)}'
        : number;
    return _NavTile(
      icon: Icons.account_balance_outlined,
      title: l10n.settingsTransferAccountTitle,
      subtitle:
          _state(l10n, account, l10n.settingsTransferAccountLoadFailed) ??
          (value == null
              ? l10n.settingsTransferAccountNotConfigured
              : '${bank?.shortName ?? bankLabel(value.bankBin)} · $tail'),
      onTap: () => _openPage(
        context,
        title: l10n.settingsTransferAccountTitle,
        allowed: (s) =>
            AccessPolicy.hasPermission(s, 'RESTAURANT_PROFILE_VIEW') ||
            AccessPolicy.canManageTransferAccount(s),
        child: (s) => _TransferAccountSection(
          canEdit: AccessPolicy.canManageTransferAccount(s),
        ),
      ),
    );
  }
}

class _PackageTile extends ConsumerWidget {
  const _PackageTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final entitlement = ref.watch(currentEntitlementProvider);
    final value = entitlement.value;
    final days = value == null ? null : _PackageSection._daysLeft(value);
    final name = value?.packageName ?? value?.packageCode;
    return _NavTile(
      icon: Icons.workspace_premium_outlined,
      title: l10n.settingsPackageTitle,
      subtitle:
          _state(l10n, entitlement, l10n.settingsPackageLoadFailed) ??
          [
                if (name != null) name,
                if (days != null)
                  days == 0
                      ? l10n.settingsPackageExpiredLower
                      : l10n.settingsPackageDaysLeftLower(days),
              ].join(' · ') +
              (value?.endAt == null
                  ? ''
                  : l10n.settingsPackageExpiresOn(_date(value!.endAt!))),
      onTap: () => _openPage(
        context,
        title: l10n.settingsPackageTitle,
        allowed: (s) => AccessPolicy.hasPermission(s, 'SUBSCRIPTION_VIEW'),
        child: (_) => const _PackageSection(),
      ),
    );
  }
}

class _MenuLinkTile extends ConsumerWidget {
  const _MenuLinkTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final link = ref.watch(menuLinkProvider);
    return _NavTile(
      icon: Icons.qr_code_2,
      title: l10n.settingsMenuLinkTitle,
      subtitle:
          _state(l10n, link, l10n.settingsMenuLinkLoadFailed) ??
          (link.value == null
              ? l10n.settingsMenuLinkNotCreated
              : l10n.settingsMenuLinkSummary),
      onTap: () => _openPage(
        context,
        title: l10n.settingsMenuLinkTitle,
        allowed: (s) =>
            AccessPolicy.hasPermission(s, 'RESTAURANT_PROFILE_UPDATE'),
        child: (_) => const _MenuLinkSection(),
      ),
    );
  }
}

String _date(DateTime value) {
  final date = value.toLocal();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(date.day)}/${two(date.month)}/${date.year}';
}

String _message(AppLocalizations l10n, Object error) =>
    error is Failure ? error.message : l10n.errGeneric;

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.icon,
    required this.children,
    this.action,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final inPage = _InPage.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!inPage)
              SectionHeader(
                title,
                icon: icon,
                trailing: action,
                padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
              )
            else if (action != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: action,
                ),
              ),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// A label and its value; empty values show as a dash.
class _Field extends StatelessWidget {
  const _Field(this.label, this.value);

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = value == null || value!.trim().isEmpty ? '—' : value!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: SelectableText(text)),
        ],
      ),
    );
  }
}

class _Failed extends StatelessWidget {
  const _Failed({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: ErrorBanner(
        message: _message(l10n, error),
        actionsAlignment: CrossAxisAlignment.end,
        actions: [
          TextButton(onPressed: onRetry, child: Text(l10n.commonRetry)),
        ],
      ),
    );
  }
}

const _loading = Padding(
  padding: EdgeInsets.all(16),
  child: Center(child: CircularProgressIndicator()),
);

class _RestaurantSection extends ConsumerWidget {
  const _RestaurantSection({required this.canEdit});

  final bool canEdit;

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    RestaurantProfile profile,
  ) async {
    final saved = await showDialog<RestaurantProfile>(
      context: context,
      builder: (_) => RestaurantProfileDialog(profile: profile),
    );
    if (saved == null || !context.mounted) return;
    ref.invalidate(restaurantProfileProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.settingsRestaurantSaved)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profile = ref.watch(restaurantProfileProvider);
    final value = profile.value;
    return _Section(
      title: l10n.settingsRestaurantSection,
      icon: Icons.storefront_outlined,
      action: canEdit && value != null
          ? Tooltip(
              message: l10n.settingsRestaurantEditTooltip,
              child: TextButton.icon(
                onPressed: () => _edit(context, ref, value),
                icon: const Icon(Icons.edit_outlined),
                label: Text(l10n.commonEdit),
              ),
            )
          : null,
      children: [
        if (profile.isLoading && value == null)
          _loading
        else if (profile.hasError && value == null)
          _Failed(
            error: profile.error!,
            onRetry: () => ref.invalidate(restaurantProfileProvider),
          )
        else if (value != null) ...[
          _Field(l10n.settingsRestaurantName, value.name),
          _Field(l10n.settingsRestaurantCode, value.code),
          _Field(l10n.settingsRestaurantLegalName, value.legalName),
          _Field(l10n.settingsRestaurantPhone, value.phone),
          _Field(l10n.settingsRestaurantAddress, value.address),
          _Field(l10n.settingsRestaurantTimezone, value.timezone),
          _Field(l10n.settingsRestaurantCurrency, value.currencyCode),
          _Field(l10n.settingsRestaurantStatus, switch (value.status) {
            'ACTIVE' => l10n.settingsStatusActive,
            'SUSPENDED' => l10n.settingsStatusSuspended,
            'INACTIVE' => l10n.settingsStatusInactive,
            final other => other,
          }),
        ],
      ],
    );
  }
}

/// Whether guests may order through each QR channel. Everyone who may see
/// the restaurant sees the switches; [canEdit] decides who may flip them,
/// and a channel the package lacks stays locked.
class _QrOrderingSection extends ConsumerWidget {
  const _QrOrderingSection({
    required this.canEdit,
    required this.hasTableFeature,
    required this.hasTakeawayFeature,
  });

  final bool canEdit, hasTableFeature, hasTakeawayFeature;

  static String _name(AppLocalizations l10n, QrOrderingChannel channel) =>
      switch (channel) {
        QrOrderingChannel.table => l10n.settingsQrTableChannelLower,
        QrOrderingChannel.takeaway => l10n.settingsQrTakeawayChannelLower,
      };

  static String _featureCode(QrOrderingChannel channel) => switch (channel) {
    QrOrderingChannel.table => 'QR_TABLE_ORDER',
    QrOrderingChannel.takeaway => 'QR_STATIC_ORDER',
  };

  Future<void> _toggle(
    BuildContext context,
    WidgetRef ref,
    QrOrderingChannel channel,
    bool enabled,
  ) async {
    final l10n = context.l10n;
    final channelName = _name(l10n, channel);
    final messenger = ScaffoldMessenger.of(context);
    if (!enabled) {
      final confirmed = await showAppConfirmDialog(
        context,
        title: l10n.settingsQrDisableTitle(channelName),
        message: l10n.settingsQrDisableMessage,
        confirmLabel: l10n.settingsQrDisableAction,
        destructive: true,
      );
      if (!confirmed || !context.mounted) return;
    }
    final failure = await ref
        .read(qrOrderingSettingsProvider)
        .setEnabled(channel, enabled);
    if (!context.mounted) return;
    // Switching back and forth replaces the last message instead of queueing.
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            failure?.message ??
                (enabled
                    ? l10n.settingsQrEnabledToast(channelName)
                    : l10n.settingsQrDisabledToast(channelName)),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final controller = ref.watch(qrOrderingSettingsProvider);
    final settings = controller.settings;
    final theme = Theme.of(context);

    Widget tile(QrOrderingChannel channel, IconData icon, bool hasFeature) {
      final on = controller.isOn(channel);
      return SwitchListTile.adaptive(
        value: on,
        onChanged: canEdit && hasFeature && controller.saving == null
            ? (value) => _toggle(context, ref, channel, value)
            : null,
        secondary: Icon(icon),
        title: Text(switch (channel) {
          QrOrderingChannel.table => l10n.settingsQrTableTitle,
          QrOrderingChannel.takeaway => l10n.settingsQrTakeawayTitle,
        }),
        subtitle: Text(
          !hasFeature
              ? l10n.settingsQrFeatureMissing(
                  packageFeatureLabel(_featureCode(channel), l10n),
                )
              : on
              ? l10n.settingsQrEnabledSubtitle
              : l10n.settingsQrDisabledSubtitle,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (controller.saving != null) const LinearProgressIndicator(),
        if (settings == null && controller.loadFailure != null)
          _Failed(error: controller.loadFailure!, onRetry: controller.load)
        else if (settings == null)
          _loading
        else ...[
          tile(
            QrOrderingChannel.table,
            Icons.table_restaurant_outlined,
            hasTableFeature,
          ),
          tile(
            QrOrderingChannel.takeaway,
            Icons.takeout_dining_outlined,
            hasTakeawayFeature,
          ),
          if (!canEdit)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Text(
                l10n.settingsViewOnlyHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ],
    );
  }
}

/// QR for the restaurant-wide menu (takeaway): create, print, rotate.
class _MenuLinkSection extends ConsumerStatefulWidget {
  const _MenuLinkSection();

  @override
  ConsumerState<_MenuLinkSection> createState() => _MenuLinkSectionState();
}

class _MenuLinkSectionState extends ConsumerState<_MenuLinkSection> {
  bool _busy = false;

  Future<void> _create() => _run(
    () => ref.read(settingsRepositoryProvider).createMenuLink(),
    context.l10n.settingsMenuLinkCreated,
  );

  Future<void> _rotate() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.settingsMenuLinkRotateTitle),
        content: Text(l10n.settingsMenuLinkRotateMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.settingsMenuLinkRotateAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _run(
      () => ref.read(settingsRepositoryProvider).rotateMenuLink(),
      l10n.settingsMenuLinkRotated,
    );
  }

  Future<void> _run(
    Future<Result<Object?>> Function() action,
    String done,
  ) async {
    setState(() => _busy = true);
    final result = await action();
    if (!mounted) return;
    setState(() => _busy = false);
    ref.invalidate(menuLinkProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(switch (result) {
          Success() => done,
          Error(:final failure) => failure.message,
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final link = ref.watch(menuLinkProvider);
    final value = link.value;
    MenuLinkFileKey key(QrPicture picture) =>
        (token: value!.menuToken, picture: picture);
    return _Section(
      title: l10n.settingsMenuLinkTitle,
      icon: Icons.qr_code_2,
      action: value != null
          ? IconButton(
              tooltip: l10n.settingsMenuLinkRotateTooltip,
              onPressed: _busy ? null : _rotate,
              icon: const Icon(Icons.autorenew),
            )
          : null,
      children: [
        if (_busy) const LinearProgressIndicator(),
        if (link.isLoading && !link.hasValue)
          _loading
        else if (link.hasError && !link.hasValue)
          _Failed(
            error: link.error!,
            onRetry: () => ref.invalidate(menuLinkProvider),
          )
        else if (value == null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.settingsMenuLinkEmptyBody),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _busy ? null : _create,
                  icon: const Icon(Icons.add_link),
                  label: Text(l10n.settingsMenuLinkCreateAction),
                ),
              ],
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: QrPreview(
              source: (picture) => menuLinkFileProvider(key(picture)),
              onRetry: (picture) =>
                  ref.invalidate(menuLinkFileProvider(key(picture))),
              menuUrl: value.menuUrl,
              maxCardHeight: 320,
            ),
          ),
      ],
    );
  }
}

/// The bank account behind the VietQR shown when a customer pays by
/// transfer. Everyone who may see the restaurant sees it; only
/// [AccessPolicy.canManageTransferAccount] may change it.
class _TransferAccountSection extends ConsumerStatefulWidget {
  const _TransferAccountSection({required this.canEdit});

  final bool canEdit;

  @override
  ConsumerState<_TransferAccountSection> createState() =>
      _TransferAccountSectionState();
}

class _TransferAccountSectionState
    extends ConsumerState<_TransferAccountSection> {
  bool _busy = false;

  Future<void> _edit(TransferAccount? account) async {
    final saved = await showDialog<TransferAccount>(
      context: context,
      builder: (_) => TransferAccountDialog(account: account),
    );
    if (saved == null || !mounted) return;
    ref.invalidate(transferAccountProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.l10n.settingsTransferSaved)),
    );
  }

  Future<void> _remove() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.settingsTransferRemoveTitle),
        content: Text(l10n.settingsTransferRemoveMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.settingsTransferRemoveAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    final result = await ref.read(transferAccountRepositoryProvider).remove();
    if (!mounted) return;
    setState(() => _busy = false);
    ref.invalidate(transferAccountProvider);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(switch (result) {
          Success() => l10n.settingsTransferRemoved,
          Error(:final failure) => failure.message,
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final account = ref.watch(transferAccountProvider);
    final value = account.value;
    final bank = value == null ? null : bankByBin(value.bankBin);
    return _Section(
      title: l10n.settingsTransferAccountTitle,
      icon: Icons.account_balance_outlined,
      action: widget.canEdit && value != null
          ? Tooltip(
              message: l10n.settingsTransferEditTooltip,
              child: TextButton.icon(
                onPressed: _busy ? null : () => _edit(value),
                icon: const Icon(Icons.edit_outlined),
                label: Text(l10n.commonEdit),
              ),
            )
          : null,
      children: [
        if (_busy) const LinearProgressIndicator(),
        if (account.isLoading && !account.hasValue)
          _loading
        else if (account.hasError && !account.hasValue)
          _Failed(
            error: account.error!,
            onRetry: () => ref.invalidate(transferAccountProvider),
          )
        else if (value == null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.canEdit
                      ? l10n.settingsTransferEmptyEditable
                      : l10n.settingsTransferEmptyReadOnly,
                ),
                if (widget.canEdit) ...[
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _busy ? null : () => _edit(null),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.settingsTransferAddAction),
                  ),
                ],
              ],
            ),
          )
        else ...[
          _Field(
            l10n.settingsTransferBankLabel,
            bank == null
                ? bankLabel(value.bankBin)
                : '${bank.shortName} · ${bank.name}',
          ),
          _Field(l10n.settingsTransferAccountNumberLabel, value.accountNumber),
          _Field(l10n.settingsTransferAccountHolderLabel, value.accountName),
          if (value.updatedAt != null)
            _Field(l10n.settingsTransferUpdatedLabel, _date(value.updatedAt!)),
          if (widget.canEdit)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  onPressed: _busy ? null : _remove,
                  icon: const Icon(Icons.link_off),
                  label: Text(l10n.settingsTransferRemoveAction),
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _PackageSection extends ConsumerWidget {
  const _PackageSection();

  static int? _daysLeft(Entitlement value) {
    if (value.daysRemaining != null) return value.daysRemaining;
    final end = value.endAt;
    if (end == null) return null;
    final seconds = end.difference(DateTime.now()).inSeconds;
    return seconds <= 0 ? 0 : (seconds / Duration.secondsPerDay).ceil();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final entitlement = ref.watch(currentEntitlementProvider);
    final value = entitlement.value;
    final theme = Theme.of(context);
    final days = value == null ? null : _daysLeft(value);
    return _Section(
      title: l10n.settingsPackageTitle,
      icon: Icons.workspace_premium_outlined,
      children: [
        if (entitlement.isLoading && value == null)
          _loading
        else if (entitlement.hasError && value == null)
          _Failed(
            error: entitlement.error!,
            onRetry: () => ref.invalidate(currentEntitlementProvider),
          )
        else if (value != null) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: _PackageSummary(entitlement: value, days: days),
          ),
          _Field(
            l10n.settingsPackageStartLabel,
            value.startAt == null ? null : _date(value.startAt!),
          ),
          _Field(
            l10n.settingsPackageEndLabel,
            value.endAt == null ? null : _date(value.endAt!),
          ),
          _Field(
            l10n.settingsPackageMaxStaffLabel,
            value.maxStaff == null
                ? l10n.settingsPackageUnlimited
                : '${value.maxStaff}',
          ),
          if (value.features.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                l10n.settingsPackageFeaturesTitle(value.features.length),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            // Ticks, not chips: these are facts, not buttons.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: ResponsiveColumns(
                minColumnWidth: 150,
                maxColumns: 2,
                spacing: 4,
                children: [
                  for (final feature in value.features)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.check,
                          size: 18,
                          color: context.tone(AppTone.success).foreground,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(packageFeatureLabel(feature.code, l10n)),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
          // Changing the package happens outside the app.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              l10n.settingsPackageContactHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _AccountSection extends ConsumerWidget {
  const _AccountSection({required this.session});

  final AppSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = session.authenticatedUser;
    return _Section(
      title: l10n.settingsMyAccountTitle,
      icon: Icons.person_outline,
      children: [
        _Field(l10n.settingsAccountFullName, user.name),
        _Field(l10n.settingsAccountEmail, user.email),
        _Field(l10n.settingsRestaurantPhone, user.phone),
        _Field(l10n.settingsAccountRole, userRoleLabel(l10n, user.role)),
        const Divider(height: 24),
        ListTile(
          key: const Key('change-password-tile'),
          leading: const Icon(Icons.lock_outline),
          title: Text(l10n.authChangePasswordTitle),
          subtitle: Text(l10n.settingsAccountChangePasswordSubtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const ChangePasswordPage(),
            ),
          ),
        ),
        const Divider(height: 1),
        if (AccessPolicy.canRequestAccountDeletion(session)) ...[
          ListTile(
            key: const Key('delete-account-tile'),
            leading: Icon(
              Icons.delete_forever_outlined,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              l10n.authDeletionTitle,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            subtitle: Text(l10n.settingsAccountDeleteSubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const AccountDeletionPage(),
              ),
            ),
          ),
          const Divider(height: 1),
        ],
        ListTile(
          leading: Icon(
            Icons.logout,
            color: Theme.of(context).colorScheme.error,
          ),
          title: Text(
            l10n.commonLogout,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          onTap: ref.read(authControllerProvider).logout,
        ),
      ],
    );
  }
}

class _AppSection extends ConsumerWidget {
  const _AppSection();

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
    final realtime = ref.watch(realtimeSettingsProvider);
    final localeController = ref.watch(localeControllerProvider);
    final links = ref.watch(legalLinksProvider);
    final hasPrivacy = parseExternalWebUri(links.privacy) != null;
    final hasTerms = parseExternalWebUri(links.terms) != null;
    final version = ref.watch(appVersionProvider).value;
    final l10n = context.l10n;
    return _Section(
      title: l10n.settingsAppSection,
      icon: Icons.phone_android_outlined,
      children: [
        SwitchListTile.adaptive(
          value: realtime.enabled,
          onChanged: realtime.loaded && !realtime.saving
              ? realtime.setEnabled
              : null,
          secondary: const Icon(Icons.sync),
          title: Text(l10n.settingsAutoUpdateTitle),
          subtitle: Text(realtime.error ?? l10n.settingsAutoUpdateSubtitle),
        ),
        ListTile(
          key: const ValueKey('settings-language-tile'),
          leading: const Icon(Icons.language_outlined),
          title: Text(l10n.settingsLanguage),
          subtitle: Text(
            localeController.error ?? localeNativeName(localeController.locale),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: localeController.saving
              ? null
              : () => showDialog<void>(
                  context: context,
                  builder: (_) => LanguagePickerDialog(
                    currentLocale: localeController.locale,
                    onSelected: localeController.setLocale,
                  ),
                ),
        ),
        if (hasPrivacy)
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: Text(l10n.settingsPrivacyPolicy),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: () => _open(context, ref, links.privacy),
          ),
        if (hasTerms)
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: Text(l10n.settingsTermsOfUse),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: () => _open(context, ref, links.terms),
          ),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: Text(l10n.settingsVersion),
          trailing: Text(version ?? '—'),
        ),
      ],
    );
  }
}

/// Package name, state and days left at a glance.
class _PackageSummary extends StatelessWidget {
  const _PackageSummary({required this.entitlement, required this.days});
  final Entitlement entitlement;
  final int? days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = context.l10n;
    final active = entitlement.status == SubscriptionStatus.active;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: AppRadius.mdAll,
      ),
      // Side by side when there is room; days drop below with large text.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.start,
        spacing: 12,
        runSpacing: 8,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entitlement.packageName ?? entitlement.packageCode ?? '—',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 6),
              StatusBadge(
                label: active
                    ? l10n.settingsStatusActive
                    : l10n.settingsStatusNotActive,
                tone: active ? AppTone.success : AppTone.neutral,
                icon: active
                    ? Icons.check_circle_outline
                    : Icons.pause_circle_outline,
              ),
            ],
          ),
          if (days != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  days == 0
                      ? l10n.settingsPackageExpired
                      : l10n.settingsPackageDaysCount(days!),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.onPrimaryContainer,
                  ),
                ),
                if (days != 0)
                  Text(
                    l10n.settingsPackageRemaining,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
