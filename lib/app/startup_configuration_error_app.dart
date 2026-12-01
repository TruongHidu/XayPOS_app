import 'package:flutter/material.dart';

import '../core/l10n/app_l10n.dart';
import '../features/access/presentation/widgets/block_message.dart';
import 'theme/app_status_colors.dart';
import 'theme/app_theme.dart';

class StartupConfigurationErrorApp extends StatefulWidget {
  const StartupConfigurationErrorApp({super.key, required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  State<StartupConfigurationErrorApp> createState() =>
      _StartupConfigurationErrorAppState();
}

class _StartupConfigurationErrorAppState
    extends State<StartupConfigurationErrorApp> {
  bool _retrying = false;

  Future<void> _retry() async {
    if (_retrying) return;
    setState(() => _retrying = true);
    try {
      await widget.onRetry();
    } finally {
      if (mounted) setState(() => _retrying = false);
    }
  }

  /// The same layout as every other blocking screen. It runs before the app
  /// and its providers exist, so it has no support links.
  @override
  Widget build(BuildContext context) {
    final l10n = currentL10n;
    return MaterialApp(
      title: l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: BlockMessage(
        icon: Icons.settings_suggest_outlined,
        tone: AppTone.warning,
        title: l10n.startupConfigErrorTitle,
        message: l10n.startupConfigErrorMessage,
        actions: [
          FilledButton.icon(
            onPressed: _retrying ? null : _retry,
            icon: _retrying
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh),
            label: Text(l10n.commonRetry),
            style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
          ),
        ],
      ),
    );
  }
}
