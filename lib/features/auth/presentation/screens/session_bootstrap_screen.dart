import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/providers.dart';
import '../../../../app/theme/app_status_colors.dart';
import '../../../../core/l10n/app_l10n.dart';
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
    final l10n = context.l10n;
    return BlockMessage(
      icon: Icons.cloud_off_outlined,
      tone: AppTone.warning,
      title: l10n.authBootstrapErrorTitle,
      message: state.message ?? l10n.authBootstrapErrorMessage,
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
          label: Text(l10n.commonRetry),
        ),
        if (state.session != null)
          Center(
            child: TextButton.icon(
              onPressed: state.isBusy ? null : controller.logout,
              icon: const Icon(Icons.logout),
              label: Text(l10n.commonLogout),
            ),
          ),
      ],
      footer: const SupportLinks(),
    );
  }
}
