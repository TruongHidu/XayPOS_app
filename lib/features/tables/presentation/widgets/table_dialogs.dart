import '../../../../core/ui/formatters/local_date.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/confirm_dialog.dart';

Future<T?> showTableDialog<T>(
  BuildContext context,
  WidgetRef ref, {
  required String permission,
  required Widget child,
}) {
  final session = ref.read(authControllerProvider).state.session;
  if (!AccessPolicy.canTables(session, permission)) return Future.value();
  final scope = AccessPolicy.tableScope(session);
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    builder: (_) =>
        TableScopeGuard(scope: scope, permission: permission, child: child),
  );
}

class TableScopeGuard extends ConsumerWidget {
  const TableScopeGuard({
    super.key,
    required this.scope,
    required this.permission,
    required this.child,
  });
  final Object? scope;
  final String permission;
  final Widget child;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(currentSessionProvider);
    if (AccessPolicy.tableScope(session) != scope ||
        !AccessPolicy.canTables(session, permission)) {
      final route = ModalRoute.of(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && route != null && route.isActive) {
          Navigator.of(context).removeRoute(route);
        }
      });
      return const SizedBox.shrink();
    }
    return child;
  }
}

class TableFormLayout extends StatelessWidget {
  const TableFormLayout({
    super.key,
    required this.title,
    required this.children,
    required this.busy,
    required this.onSubmit,
    this.submitLabel,
    this.showSubmit = true,
  });
  final String title;
  final List<Widget> children;
  final bool busy;
  final VoidCallback? onSubmit;
  final String? submitLabel;
  final bool showSubmit;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: !busy,
      child: ResponsiveDialog(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    onPressed: busy ? null : () => Navigator.of(context).pop(),
                    tooltip: l10n.commonClose,
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AbsorbPointer(
                absorbing: busy,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 12,
                runSpacing: 8,
                children: [
                  TextButton(
                    onPressed: busy ? null : () => Navigator.of(context).pop(),
                    child: Text(l10n.commonClose),
                  ),
                  if (showSubmit)
                    FilledButton(
                      onPressed: busy ? null : onSubmit,
                      child: busy
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(submitLabel ?? l10n.tableSaveChanges),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

bool tableNeedsReload(Failure? failure) =>
    failure?.code == 'CONCURRENT_TABLE_UPDATE' ||
    failure?.type == FailureType.notFound ||
    failure?.isNetwork == true ||
    failure?.code == 'TABLE_ALREADY_OCCUPIED' ||
    failure?.code == 'SAME_TABLE_TRANSFER_NOT_ALLOWED' ||
    failure?.code == 'INCONSISTENT_TABLE_SESSION_STATE' ||
    failure?.code == 'TABLE_INACTIVE' ||
    failure?.code == 'TABLE_AREA_INACTIVE' ||
    failure?.code == 'TABLE_HAS_OPEN_SESSION' ||
    failure?.code == 'INVALID_TABLE_SESSION_TRANSITION';

class TableFailurePanel extends StatelessWidget {
  const TableFailurePanel({
    super.key,
    required this.failure,
    this.onReload,
    this.reloadLabel,
  });
  final Failure? failure;
  final VoidCallback? onReload;
  final String? reloadLabel;
  @override
  Widget build(BuildContext context) {
    if (failure == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ErrorBanner(
        message: failure!.message,
        actionsAlignment: CrossAxisAlignment.end,
        actions: [
          if (onReload != null)
            TextButton(
              onPressed: onReload,
              child: Text(reloadLabel ?? context.l10n.tableReloadData),
            ),
        ],
      ),
    );
  }
}

Future<bool> confirmTableDraftReload(
  BuildContext context,
  WidgetRef ref,
  String permission,
) async {
  final l10n = context.l10n;
  return await showTableDialog<bool>(
        context,
        ref,
        permission: permission,
        child: AppConfirmDialog(
          title: l10n.tableDraftReloadTitle,
          message: l10n.tableDraftReloadMessage,
          cancelLabel: l10n.tableKeepDraft,
          confirmLabel: l10n.tableReplaceDraft,
        ),
      ) ??
      false;
}

InputDecoration tableField(String label, {String? helper, String? error}) =>
    InputDecoration(
      labelText: label,
      helperText: helper,
      helperMaxLines: 4,
      errorMaxLines: 4,
      border: const OutlineInputBorder(),
      errorText: error,
    );

String tableDate(DateTime value) => formatLocalDate(value);
