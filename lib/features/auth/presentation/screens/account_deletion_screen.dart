import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/section_header.dart';
import '../../domain/entities/account_deletion.dart';
import '../controllers/account_deletion_controller.dart';

class AccountDeletionPage extends ConsumerStatefulWidget {
  const AccountDeletionPage({super.key});

  @override
  ConsumerState<AccountDeletionPage> createState() =>
      _AccountDeletionPageState();
}

class _AccountDeletionPageState extends ConsumerState<AccountDeletionPage> {
  late final AccountDeletionController _controller;
  final _passwordController = TextEditingController();
  final _reasonController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = AccountDeletionController(
      getPreview: ref.read(getAccountDeletionPreviewUseCaseProvider),
      requestDeletion: ref.read(requestAccountDeletionUseCaseProvider),
    )..loadPreview();
    _passwordController.addListener(_onInputChanged);
    _reasonController.addListener(_onInputChanged);
  }

  @override
  void dispose() {
    _passwordController.removeListener(_onInputChanged);
    _reasonController.removeListener(_onInputChanged);
    _passwordController.dispose();
    _reasonController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onInputChanged() {
    _controller.clearSubmitError();
    if (mounted) setState(() {});
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final receipt = await _controller.submit(
      currentPassword: _passwordController.text,
      reason: _reasonController.text,
    );
    if (!mounted || receipt == null) return;
    await _showScheduledDialog(receipt);
  }

  Future<void> _showScheduledDialog(
    AccountDeletionRequestReceipt receipt,
  ) async {
    final theme = Theme.of(context);
    final tone = context.tone(AppTone.warning);
    final purgeDate = formatLocalDate(receipt.scheduledPurgeAt);
    final isRestaurantScope =
        receipt.scope == AccountDeletionScope.restaurantAndAllUsers;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => PopScope(
        canPop: false,
        child: ResponsiveDialog(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: tone.background,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.sm + 2),
                        child: Icon(
                          Icons.schedule_outlined,
                          color: tone.foreground,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        'Đã tiếp nhận yêu cầu xóa tài khoản',
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  isRestaurantScope
                      ? 'Tài khoản của bạn cùng toàn bộ nhà hàng và các tài khoản nhân viên đã bị khóa truy cập và được lên lịch xóa vĩnh viễn vào ngày $purgeDate.'
                      : 'Tài khoản của bạn đã bị khóa truy cập và được lên lịch xóa vĩnh viễn vào ngày $purgeDate.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: tone.background,
                    border: Border.all(color: tone.border),
                    borderRadius: AppRadius.smAll,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Text(
                      'Bạn vẫn có thể hủy yêu cầu và khôi phục tài khoản bằng cách đăng nhập lại trước thời điểm $purgeDate.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tone.foreground,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                FilledButton(
                  key: const Key('deletion-go-login-button'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    ref
                        .read(authControllerProvider)
                        .completeAccountDeletionSignOut();
                  },
                  child: const Text('Về màn hình đăng nhập'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(currentSessionProvider);
    if (_controller.receipt == null &&
        !AccessPolicy.canRequestAccountDeletion(session)) {
      final route = ModalRoute.of(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (route != null && route.isActive) {
          route.navigator?.removeRoute(route);
        }
      });
      return const SizedBox.shrink();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Xóa tài khoản')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListenableBuilder(
            listenable: _controller,
            builder: (context, _) {
              if (_controller.loadingPreview && _controller.preview == null) {
                return const LoadingState(
                  message: 'Đang kiểm tra ảnh hưởng xóa tài khoản…',
                );
              }
              if (_controller.previewFailure != null &&
                  _controller.preview == null) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: ErrorBanner(
                    message: _controller.previewFailure!.message,
                    actionsAlignment: CrossAxisAlignment.end,
                    actions: [
                      RetryButton(onPressed: _controller.loadPreview),
                    ],
                  ),
                );
              }
              final preview = _controller.preview;
              if (preview == null) return const SizedBox.shrink();

              return _AccountDeletionBody(
                preview: preview,
                controller: _controller,
                passwordController: _passwordController,
                reasonController: _reasonController,
                onBack: () => Navigator.of(context).maybePop(),
                onSubmit: _submit,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _AccountDeletionBody extends StatelessWidget {
  const _AccountDeletionBody({
    required this.preview,
    required this.controller,
    required this.passwordController,
    required this.reasonController,
    required this.onBack,
    required this.onSubmit,
  });

  final AccountDeletionPreview preview;
  final AccountDeletionController controller;
  final TextEditingController passwordController;
  final TextEditingController reasonController;
  final VoidCallback onBack;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final infoTone = context.tone(AppTone.info);
    final purgeDate = formatLocalDate(preview.scheduledPurgeAtPreview);
    final canSubmit = controller.canSubmit(passwordController.text);
    final generalError = controller.generalSubmitError;

    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.xxxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SectionHeader(
                    'Thông tin thời gian chờ và dữ liệu',
                    icon: Icons.info_outline,
                    padding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _InfoLine(
                    icon: Icons.schedule_outlined,
                    text:
                        'Tài khoản sẽ bị khóa truy cập ngay lập tức, toàn bộ phiên đăng nhập bị thu hồi và xóa vĩnh viễn sau ${preview.gracePeriodDays} ngày (dự kiến: $purgeDate).',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const _InfoLine(
                    icon: Icons.person_off_outlined,
                    text:
                        'Thông tin tài khoản cá nhân và quyền đăng nhập sẽ bị xóa khi hết thời hạn chờ.',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const _InfoLine(
                    icon: Icons.receipt_long_outlined,
                    text:
                        'Các chứng từ kế toán, đơn hàng và số liệu thu chi lịch sử (nếu có) sẽ được lưu giữ ở dạng ẩn danh theo quy định.',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: infoTone.background,
                      border: Border.all(color: infoTone.border),
                      borderRadius: AppRadius.smAll,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Text(
                        'Trong vòng ${preview.gracePeriodDays} ngày chờ, bạn vẫn có thể đăng nhập lại bằng email và mật khẩu để hủy yêu cầu và khôi phục tài khoản.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: infoTone.foreground,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (preview.willDeleteRestaurant) ...[
            _RestaurantDeletionWarningCard(
              preview: preview,
              confirmed: controller.confirmRestaurantDeletion,
              enabled: !controller.submitting,
              onConfirmedChanged: controller.setConfirmRestaurantDeletion,
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SectionHeader(
                    'Xác thực yêu cầu',
                    icon: Icons.lock_outline,
                    padding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (generalError != null) ...[
                    ErrorBanner(
                      key: const Key('deletion-general-error'),
                      message: generalError,
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  TextField(
                    key: const Key('deletion-password-field'),
                    controller: passwordController,
                    enabled: !controller.submitting,
                    obscureText: controller.obscurePassword,
                    maxLength: 200,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Mật khẩu hiện tại *',
                      hintText: 'Nhập mật khẩu để xác nhận',
                      errorText: controller.passwordFieldError,
                      counterText: '',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        key: const Key('deletion-password-visibility-button'),
                        onPressed: controller.submitting
                            ? null
                            : controller.togglePasswordVisibility,
                        tooltip: controller.obscurePassword
                            ? 'Hiện mật khẩu'
                            : 'Ẩn mật khẩu',
                        icon: Icon(
                          controller.obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    key: const Key('deletion-reason-field'),
                    controller: reasonController,
                    enabled: !controller.submitting,
                    minLines: 2,
                    maxLines: 3,
                    maxLength: 500,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      labelText: 'Lý do xóa tài khoản (không bắt buộc)',
                      hintText: 'Ví dụ: Ngưng kinh doanh hoặc chuyển công việc',
                      errorText: controller.reasonFieldError,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Wrap(
                    alignment: WrapAlignment.end,
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      OutlinedButton(
                        key: const Key('deletion-back-button'),
                        onPressed: controller.submitting ? null : onBack,
                        child: const Text('Quay lại'),
                      ),
                      FilledButton(
                        key: const Key('deletion-submit-button'),
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.error,
                          foregroundColor: colors.onError,
                        ),
                        onPressed: canSubmit ? onSubmit : null,
                        child: controller.submitting
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox.square(
                                    dimension: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: colors.onError,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.sm),
                                  const Flexible(child: Text('Đang gửi yêu cầu…')),
                                ],
                              )
                            : const Text('Xác nhận xóa tài khoản'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RestaurantDeletionWarningCard extends StatelessWidget {
  const _RestaurantDeletionWarningCard({
    required this.preview,
    required this.confirmed,
    required this.enabled,
    required this.onConfirmedChanged,
  });

  final AccountDeletionPreview preview;
  final bool confirmed;
  final bool enabled;
  final ValueChanged<bool> onConfirmedChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final danger = context.tone(AppTone.danger);
    final subEnd = preview.subscriptionEndAt;

    return DecoratedBox(
      key: const Key('restaurant-deletion-warning'),
      decoration: BoxDecoration(
        color: danger.background,
        border: Border.all(color: danger.border),
        borderRadius: AppRadius.mdAll,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: danger.foreground,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Cảnh báo: Xóa toàn bộ nhà hàng và mọi nhân viên',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: danger.foreground,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Bạn là chủ nhà hàng duy nhất. Hành động này sẽ xóa toàn bộ nhà hàng và tất cả tài khoản nhân viên thuộc nhà hàng.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: danger.foreground,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _ImpactMetricRow(
              label: 'Nhân viên đang hoạt động bị ảnh hưởng',
              value: '${preview.activeStaffCount}',
              color: danger.foreground,
            ),
            _ImpactMetricRow(
              label: 'Gói dịch vụ đang hiệu lực',
              value: preview.hasActiveSubscription
                  ? (subEnd != null
                        ? 'Có (hết hạn ${formatLocalDate(subEnd)})'
                        : 'Có')
                  : 'Không',
              color: danger.foreground,
            ),
            if (preview.pendingPurchaseCount > 0)
              _ImpactMetricRow(
                label: 'Đơn mua gói chờ thanh toán sẽ bị hủy',
                value: '${preview.pendingPurchaseCount}',
                color: danger.foreground,
              ),
            if (preview.openTableSessionCount > 0)
              _ImpactMetricRow(
                label: 'Phiên bàn đang mở hiện tại',
                value: '${preview.openTableSessionCount}',
                color: danger.foreground,
              ),
            if (preview.requiresRestaurantConfirmation) ...[
              const SizedBox(height: AppSpacing.sm),
              CheckboxListTile(
                key: const Key('confirm-restaurant-deletion-checkbox'),
                value: confirmed,
                enabled: enabled,
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                onChanged: (value) => onConfirmedChanged(value ?? false),
                title: Text(
                  'Tôi hiểu và xác nhận xóa toàn bộ nhà hàng cùng tất cả tài khoản nhân viên liên quan.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: danger.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ImpactMetricRow extends StatelessWidget {
  const _ImpactMetricRow({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.xs,
        children: [
          Text(
            '• $label',
            style: theme.textTheme.bodySmall?.copyWith(color: color),
          ),
          Text(
            value,
            style: theme.textTheme.labelLarge?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(
            icon,
            size: 18,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
      ],
    );
  }
}
