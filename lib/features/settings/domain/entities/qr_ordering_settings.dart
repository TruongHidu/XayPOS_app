/// The two ways guests order by QR. Each is switched on and off separately
/// and needs its own package feature.
enum QrOrderingChannel {
  /// Table QR: guests order to the table they sit at (`QR_TABLE_ORDER`).
  table,

  /// The restaurant-wide menu QR, for takeaway (`QR_STATIC_ORDER`).
  takeaway,
}

/// Whether the restaurant takes orders through each QR channel.
///
/// A channel only takes orders when it is on here and the package has its
/// feature; guests can still read the menu either way.
class QrOrderingSettings {
  const QrOrderingSettings({
    required this.tableEnabled,
    required this.takeawayEnabled,
  });

  final bool tableEnabled;
  final bool takeawayEnabled;

  bool isEnabled(QrOrderingChannel channel) => switch (channel) {
    QrOrderingChannel.table => tableEnabled,
    QrOrderingChannel.takeaway => takeawayEnabled,
  };

  /// A copy with [channel] set to [enabled]; the other channel is kept.
  QrOrderingSettings withChannel(QrOrderingChannel channel, bool enabled) =>
      QrOrderingSettings(
        tableEnabled: channel == QrOrderingChannel.table
            ? enabled
            : tableEnabled,
        takeawayEnabled: channel == QrOrderingChannel.takeaway
            ? enabled
            : takeawayEnabled,
      );

  /// The server replaces both values on every save, so both are always sent.
  Map<String, dynamic> toJson() => {
    'tableEnabled': tableEnabled,
    'takeawayEnabled': takeawayEnabled,
  };

  @override
  bool operator ==(Object other) =>
      other is QrOrderingSettings &&
      other.tableEnabled == tableEnabled &&
      other.takeawayEnabled == takeawayEnabled;

  @override
  int get hashCode => Object.hash(tableEnabled, takeawayEnabled);
}
