import '../../../../core/result/result.dart';
import '../entities/qr_ordering_settings.dart';

/// Turns guest ordering by QR on or off, per channel.
abstract interface class QrOrderingSettingsRepository {
  Future<Result<QrOrderingSettings>> get();

  /// Saves both channels and returns what the server now holds. Turning a
  /// channel off cancels its QR requests still waiting for approval.
  Future<Result<QrOrderingSettings>> save(QrOrderingSettings settings);
}
