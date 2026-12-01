import 'package:flutter/material.dart';

import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/errors/account_deletion_pending.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/formatters/local_date.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';

class AccountDeletionRestoreDialog extends StatefulWidget {
  const AccountDeletionRestoreDialog({
    super.key,
    required this.details,
    required this.onRestore,
  });

  final AccountDeletionPendingDetails details;
  final Future<Result<void>> Function() onRestore;

  @override
  State<AccountDeletionRestoreDialog> createState() =>
      _AccountDeletionRestoreDialogState();
}

class _AccountDeletionRestoreDialogState
    extends State<AccountDeletionRestoreDialog> {
  bool _restoring = false;
  String? _errorMessage;

  Future<void> _restore() async {
    if (_restoring) return;
    setState(() {
      _restoring = true;
      _errorMessage = null;
    });
    final result = await widget.onRestore();
    if (!mounted) return;
    switch (result) {
      case Success():
        Navigator.of(context).pop(true);
      case Error(:final failure):
        setState(() {
          _restoring = false;
          _errorMessage = failure.message;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final warning = context.tone(AppTone.warning);
    final purgeDate = formatLocalDate(widget.details.scheduledPurgeAt);
    final isRestaurantScope =
        widget.details.scope == AccountDeletionScope.restaurantAndAllUsers;

    return ResponsiveDialog(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: warning.background,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm + 2),
                    child: Icon(
                      Icons.restore_outlined,
                      color: warning.foreground,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    'Tài khoản đang chờ xóa vĩnh viễn',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Tài khoản của bạn đang chờ xóa vĩnh viễn vào ngày $purgeDate. Bạn có muốn hủy yêu cầu xóa và khôi phục tài khoản ngay không?',
              style: theme.textTheme.bodyMedium,
            ),
            if (isRestaurantScope) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Việc khôi phục cũng sẽ kích hoạt lại nhà hàng và các tài khoản nhân viên liên quan.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
            if (_errorMessage != null) ...[
              const SizedBox(height: AppSpacing.md),
              ErrorBanner(
                key: const Key('restore-error-banner'),
                message: _errorMessage!,
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                TextButton(
                  key: const Key('restore-cancel-button'),
                  onPressed: _restoring
                      ? null
                      : () => Navigator.of(context).pop(false),
                  child: const Text('Đóng'),
                ),
                FilledButton(
                  key: const Key('restore-confirm-button'),
                  onPressed: _restoring ? null : _restore,
                  child: _restoring
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colors.onPrimary,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            const Flexible(child: Text('Đang khôi phục…')),
                          ],
                        )
                      : const Text('Khôi phục & Đăng nhập'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
