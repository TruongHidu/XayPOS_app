import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/realtime_notice.dart';
import '../../../app/theme/app_status_colors.dart';
import '../../../app/theme/app_tokens.dart';
import '../../l10n/app_l10n.dart';

class StaffRealtimeNoticeOverlay extends ConsumerWidget {
  const StaffRealtimeNoticeOverlay({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notice = ref.watch(staffRealtimeNoticeProvider);
    final message = notice.message;
    if (message == null) return const SizedBox.shrink();
    final urgent = notice.urgent;
    final danger = context.tone(AppTone.danger);
    final actionLabel = notice.actionLabel;
    final onAction = notice.onAction;
    return SafeArea(
      child: Align(
        alignment: Alignment.topRight,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Semantics(
              liveRegion: true,
              child: Material(
                key: const ValueKey('staff-realtime-notice'),
                elevation: 8,
                color: urgent
                    ? danger.background
                    : Theme.of(context).colorScheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.mdAll,
                  side: urgent
                      ? BorderSide(color: danger.border, width: 1.5)
                      : BorderSide.none,
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
                    child: Row(
                      children: [
                        Icon(
                          urgent
                              ? Icons.warning_amber_rounded
                              : Icons.notifications_active_outlined,
                          color: urgent ? danger.foreground : null,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            message,
                            style: urgent
                                ? Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: danger.foreground,
                                        fontWeight: FontWeight.w600,
                                      )
                                : null,
                          ),
                        ),
                        if (actionLabel != null && onAction != null)
                          TextButton(
                            key: const ValueKey('staff-realtime-notice-action'),
                            style: TextButton.styleFrom(
                              foregroundColor: urgent
                                  ? danger.foreground
                                  : null,
                            ),
                            onPressed: () {
                              final callback = onAction;
                              notice.dismiss();
                              callback();
                            },
                            child: Text(actionLabel),
                          ),
                        Semantics(
                          label: context.l10n.commonCloseNotice,
                          child: IconButton(
                            onPressed: notice.dismiss,
                            icon: Icon(
                              Icons.close,
                              color: urgent ? danger.foreground : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
