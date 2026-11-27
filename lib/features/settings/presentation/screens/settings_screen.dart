import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/confirm_dialog.dart';
import '../../../../core/ui/widgets/qr_preview.dart';
import '../../../subscription/domain/entities/entitlement.dart';
import '../../../../core/values/vietnam_banks.dart';
import '../../domain/entities/qr_ordering_settings.dart';
import '../../domain/entities/restaurant_profile.dart';
import '../../domain/entities/transfer_account.dart';
import '../providers/settings_providers.dart';
import '../widgets/package_feature_labels.dart';
import '../widgets/restaurant_profile_dialog.dart';
import '../widgets/transfer_account_dialog.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/section_header.dart';

/// Restaurant, package, account and app settings. Each section shows only
/// what the signed-in account may see; Tài khoản and Ứng dụng are for everyone.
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
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        // A handful of sections, each loading its own data: keep them all
        // mounted while Cài đặt is open. A lazy ListView would drop the ones
        // scrolled out of view, dispose their providers and refetch on return.
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (canViewRestaurant) ...[
                _RestaurantSection(canEdit: canManageMenuLink),
                const SizedBox(height: 16),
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
                const SizedBox(height: 16),
              ],
              if (canManageMenuLink) ...[
                const _MenuLinkSection(),
                const SizedBox(height: 16),
              ],
              if (canViewRestaurant || canManageTransferAccount) ...[
                _TransferAccountSection(canEdit: canManageTransferAccount),
                const SizedBox(height: 16),
              ],
              if (canViewPackage) ...[
                const _PackageSection(),
                const SizedBox(height: 16),
              ],
              _AccountSection(session: session),
              const SizedBox(height: 16),
              const _AppSection(),
            ],
          ),
        ),
      ),
    );
  }
}

String _date(DateTime value) {
  final date = value.toLocal();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(date.day)}/${two(date.month)}/${date.year}';
}

String _message(Object error) =>
    error is Failure ? error.message : 'Đã xảy ra lỗi. Vui lòng thử lại.';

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
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              title,
              icon: icon,
              trailing: action,
              padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: ErrorBanner(
        message: _message(error),
        actionsAlignment: CrossAxisAlignment.end,
        actions: [TextButton(onPressed: onRetry, child: const Text('Thử lại'))],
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
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Đã lưu thông tin nhà hàng.')));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(restaurantProfileProvider);
    final value = profile.value;
    return _Section(
      title: 'Nhà hàng',
      icon: Icons.storefront_outlined,
      action: canEdit && value != null
          ? IconButton(
              tooltip: 'Sửa thông tin nhà hàng',
              onPressed: () => _edit(context, ref, value),
              icon: const Icon(Icons.edit_outlined),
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
          _Field('Tên nhà hàng', value.name),
          _Field('Mã nhà hàng', value.code),
          _Field('Tên pháp lý', value.legalName),
          _Field('Số điện thoại', value.phone),
          _Field('Địa chỉ', value.address),
          _Field('Múi giờ', value.timezone),
          _Field('Tiền tệ', value.currencyCode),
          _Field('Trạng thái', switch (value.status) {
            'ACTIVE' => 'Đang hoạt động',
            'SUSPENDED' => 'Tạm ngừng',
            'INACTIVE' => 'Ngừng hoạt động',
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

  static String _name(QrOrderingChannel channel) => switch (channel) {
    QrOrderingChannel.table => 'gọi món tại bàn',
    QrOrderingChannel.takeaway => 'gọi món mang đi',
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
    final messenger = ScaffoldMessenger.of(context);
    if (!enabled) {
      final confirmed = await showAppConfirmDialog(
        context,
        title: 'Tắt ${_name(channel)}?',
        message: 'Các yêu cầu QR đang chờ của kênh này sẽ bị huỷ.',
        confirmLabel: 'Tắt',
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
                '${enabled ? 'Đã bật' : 'Đã tắt'} ${_name(channel)} qua QR.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          QrOrderingChannel.table => 'Gọi món tại bàn',
          QrOrderingChannel.takeaway => 'Gọi món mang đi',
        }),
        subtitle: Text(
          !hasFeature
              ? 'Gói dịch vụ hiện tại chưa có tính năng ${packageFeatureLabel(_featureCode(channel))}.'
              : on
              ? 'Khách quét QR để gửi yêu cầu gọi món.'
              : 'Đang tắt: khách vẫn xem được menu nhưng không gọi món được.',
        ),
      );
    }

    return _Section(
      title: 'Gọi món qua QR',
      icon: Icons.qr_code_scanner,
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
                'Bạn chỉ có quyền xem cài đặt này.',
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
    'Đã tạo link menu.',
  );

  Future<void> _rotate() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Đổi link menu?'),
        content: const Text(
          'Link và mã QR cũ sẽ ngừng hoạt động. Các thẻ đã in theo mã cũ sẽ không quét được nữa và cần in lại.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Huỷ'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Đổi link'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _run(
      () => ref.read(settingsRepositoryProvider).rotateMenuLink(),
      'Đã đổi link menu. Hãy in lại thẻ QR.',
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
    final link = ref.watch(menuLinkProvider);
    final value = link.value;
    MenuLinkFileKey key(QrPicture picture) =>
        (token: value!.menuToken, picture: picture);
    return _Section(
      title: 'QR menu mang đi',
      icon: Icons.qr_code_2,
      action: value != null
          ? IconButton(
              tooltip: 'Đổi link menu',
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
                const Text(
                  'Chưa tạo link menu cho khách mang đi. Tạo link để in thẻ QR đặt ở quầy, khách quét mã để xem menu và đặt món mang đi.',
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _busy ? null : _create,
                  icon: const Icon(Icons.add_link),
                  label: const Text('Tạo link menu'),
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
      const SnackBar(content: Text('Đã lưu tài khoản nhận chuyển khoản.')),
    );
  }

  Future<void> _remove() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Gỡ tài khoản nhận chuyển khoản?'),
        content: const Text(
          'Khi khách chọn chuyển khoản sẽ không còn hiện mã QR cho đến khi bạn thêm tài khoản mới. Các khoản đã thu không bị ảnh hưởng.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Huỷ'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Gỡ tài khoản'),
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
          Success() => 'Đã gỡ tài khoản nhận chuyển khoản.',
          Error(:final failure) => failure.message,
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final account = ref.watch(transferAccountProvider);
    final value = account.value;
    final bank = value == null ? null : bankByBin(value.bankBin);
    return _Section(
      title: 'Tài khoản nhận chuyển khoản',
      icon: Icons.account_balance_outlined,
      action: widget.canEdit && value != null
          ? IconButton(
              tooltip: 'Sửa tài khoản nhận chuyển khoản',
              onPressed: _busy ? null : () => _edit(value),
              icon: const Icon(Icons.edit_outlined),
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
                      ? 'Chưa có tài khoản nhận chuyển khoản. Thêm tài khoản để hiện mã VietQR có sẵn số tiền khi khách chọn chuyển khoản.'
                      : 'Nhà hàng chưa cài tài khoản nhận chuyển khoản.',
                ),
                if (widget.canEdit) ...[
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _busy ? null : () => _edit(null),
                    icon: const Icon(Icons.add),
                    label: const Text('Thêm tài khoản'),
                  ),
                ],
              ],
            ),
          )
        else ...[
          _Field(
            'Ngân hàng',
            bank == null
                ? bankLabel(value.bankBin)
                : '${bank.shortName} · ${bank.name}',
          ),
          _Field('Số tài khoản', value.accountNumber),
          _Field('Chủ tài khoản', value.accountName),
          if (value.updatedAt != null)
            _Field('Cập nhật', _date(value.updatedAt!)),
          if (widget.canEdit)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _busy ? null : _remove,
                  icon: const Icon(Icons.link_off),
                  label: const Text('Gỡ tài khoản'),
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
    final entitlement = ref.watch(currentEntitlementProvider);
    final value = entitlement.value;
    final theme = Theme.of(context);
    final days = value == null ? null : _daysLeft(value);
    return _Section(
      title: 'Gói dịch vụ',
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
          _Field('Gói', value.packageName ?? value.packageCode),
          _Field(
            'Trạng thái',
            value.status == SubscriptionStatus.active
                ? 'Đang hoạt động'
                : 'Chưa hoạt động',
          ),
          _Field(
            'Bắt đầu',
            value.startAt == null ? null : _date(value.startAt!),
          ),
          _Field('Hết hạn', value.endAt == null ? null : _date(value.endAt!)),
          if (days != null)
            _Field('Còn lại', days == 0 ? 'Đã hết hạn' : '$days ngày'),
          _Field(
            'Số nhân viên tối đa',
            value.maxStaff == null ? 'Không giới hạn' : '${value.maxStaff}',
          ),
          if (value.features.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final feature in value.features)
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(packageFeatureLabel(feature.code)),
                    ),
                ],
              ),
            ),
          // Changing the package happens outside the app.
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              'Liên hệ quản trị viên Xây POS để thay đổi hoặc gia hạn gói.',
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
    final user = session.authenticatedUser;
    return _Section(
      title: 'Tài khoản của tôi',
      icon: Icons.person_outline,
      children: [
        _Field('Họ tên', user.name),
        _Field('Email', user.email),
        _Field('Số điện thoại', user.phone),
        _Field('Vai trò', user.role.label),
        const Divider(height: 24),
        ListTile(
          leading: const Icon(Icons.logout),
          title: const Text('Đăng xuất'),
          onTap: ref.read(authControllerProvider).logout,
        ),
      ],
    );
  }
}

class _AppSection extends ConsumerWidget {
  const _AppSection();

  Future<void> _open(BuildContext context, WidgetRef ref, String url) async {
    final uri = Uri.tryParse(url);
    final opened =
        uri != null && await ref.read(externalLinkOpenerProvider)(uri);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Không mở được liên kết.')));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final realtime = ref.watch(realtimeSettingsProvider);
    final links = ref.watch(legalLinksProvider);
    final version = ref.watch(appVersionProvider).value;
    return _Section(
      title: 'Ứng dụng',
      icon: Icons.phone_android_outlined,
      children: [
        SwitchListTile.adaptive(
          value: realtime.enabled,
          onChanged: realtime.loaded && !realtime.saving
              ? realtime.setEnabled
              : null,
          secondary: const Icon(Icons.sync),
          title: const Text('Cập nhật tự động'),
          subtitle: Text(
            realtime.error ??
                'Tự nhận đơn, món và cảnh báo mới mà không cần tải lại.',
          ),
        ),
        if (links.privacy.isNotEmpty)
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text('Chính sách quyền riêng tư'),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: () => _open(context, ref, links.privacy),
          ),
        if (links.terms.isNotEmpty)
          ListTile(
            leading: const Icon(Icons.description_outlined),
            title: const Text('Điều khoản sử dụng'),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: () => _open(context, ref, links.terms),
          ),
        ListTile(
          leading: const Icon(Icons.info_outline),
          title: const Text('Phiên bản'),
          trailing: Text(version ?? '—'),
        ),
      ],
    );
  }
}
