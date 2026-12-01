import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/realtime/realtime_connection_service.dart';
import '../../../../core/realtime/realtime_config.dart';
import '../controllers/inventory_alert_polling_controller.dart';

class InventoryAlertSyncStatus extends ConsumerWidget {
  const InventoryAlertSyncStatus({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final settings = ref.watch(realtimeSettingsProvider);
    final config = ref.watch(realtimeConfigProvider);
    final polling = config.mode == RealtimeTransportMode.polling
        ? ref.watch(inventoryAlertPollingProvider)
        : null;
    final connection = ref.watch(realtimeConnectionProvider);
    final connected =
        connection.state == RealtimeConnectionState.connected &&
        !connection.blockedChannels.contains('inventory-alerts');
    final status = !settings.loaded
        ? l10n.invSyncLoadingPref
        : !settings.enabled
        ? l10n.invSyncDisabled
        : config.mode == RealtimeTransportMode.polling
        ? switch (polling?.state) {
            InventoryAlertPollingState.active => l10n.invSyncPollingActive(
              config.pollingInterval.inSeconds,
            ),
            InventoryAlertPollingState.error => l10n.invSyncPollingError,
            _ => l10n.invSyncLoadingAlerts,
          }
        : connected
        ? l10n.invSyncRealtimeActive
        : l10n.invSyncRealtimeDisconnected;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        margin: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SwitchListTile.adaptive(
              key: const ValueKey('inventory-alert-realtime-toggle'),
              value: settings.enabled,
              onChanged: settings.loaded && !settings.saving
                  ? settings.setEnabled
                  : null,
              title: Text(l10n.invAutoUpdateTitle),
              subtitle: Text(
                status,
                key: const ValueKey('inventory-alert-sync-status'),
              ),
              isThreeLine: false,
            ),
            if (settings.error != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Text(
                  settings.error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
