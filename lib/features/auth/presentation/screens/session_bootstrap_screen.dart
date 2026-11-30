import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../access/presentation/widgets/block_message.dart';
import '../widgets/support_footer.dart';

/// The session could not be restored or its access loaded: the same layout
/// as every other blocking screen, with "Thử lại" as the main button.
class SessionBootstrapScreen extends ConsumerWidget {
  const SessionBootstrapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(authControllerProvider);
    final state = controller.state;
    return BlockMessage(
      icon: Icons.cloud_off_outlined,
      tone: AppTone.warning,
      title: 'Chưa vào được ứng dụng',
      message: state.message ?? 'Không thể tải phiên đăng nhập.',
      actions: [
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          onPressed: state.isBusy ? null : controller.retry,
          icon: state.isBusy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh),
          label: const Text('Thử lại'),
        ),
        if (state.session != null)
          Center(
            child: TextButton.icon(
              onPressed: state.isBusy ? null : controller.logout,
              icon: const Icon(Icons.logout),
              label: const Text('Đăng xuất'),
            ),
          ),
      ],
      footer: const SupportLinks(),
    );
  }
}
