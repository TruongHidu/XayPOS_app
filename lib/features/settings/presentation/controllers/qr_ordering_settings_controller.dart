import 'package:flutter/foundation.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/qr_ordering_settings.dart';
import '../../domain/repositories/qr_ordering_settings_repository.dart';

/// The QR ordering switches in Cài đặt. What the server answers is the
/// state shown: a save applies its response, never a re-read.
class QrOrderingSettingsController extends ChangeNotifier {
  QrOrderingSettingsController(this._repository);

  final QrOrderingSettingsRepository _repository;

  QrOrderingSettings? _settings, _target;
  Failure? _loadFailure;
  bool _loading = false, _disposed = false;
  QrOrderingChannel? _saving;

  /// Null until the first load succeeds.
  QrOrderingSettings? get settings => _settings;

  /// Why the last load failed; cleared when a load starts.
  Failure? get loadFailure => _loadFailure;
  bool get loading => _loading;

  /// The channel being saved, or null when nothing is.
  QrOrderingChannel? get saving => _saving;

  /// The value to show: the requested one while it is being saved.
  bool isOn(QrOrderingChannel channel) =>
      (_target ?? _settings)?.isEnabled(channel) ?? false;

  Future<void> load() async {
    if (_disposed || _loading || _saving != null) return;
    _loading = true;
    _loadFailure = null;
    notifyListeners();
    final result = await _repository.get();
    if (_disposed) return;
    _loading = false;
    switch (result) {
      case Success(:final value):
        _settings = value;
      case Error(:final failure):
        _loadFailure = failure;
    }
    notifyListeners();
  }

  /// Saves [channel] as [enabled], sending the other channel unchanged.
  /// Returns null when saved (or nothing to do), the failure otherwise; on
  /// failure the switch goes back to the saved value.
  Future<Failure?> setEnabled(QrOrderingChannel channel, bool enabled) async {
    final current = _settings;
    if (_disposed ||
        current == null ||
        _loading ||
        _saving != null ||
        current.isEnabled(channel) == enabled) {
      return null;
    }
    _saving = channel;
    _target = current.withChannel(channel, enabled);
    notifyListeners();
    final result = await _repository.save(_target!);
    if (_disposed) return null;
    _saving = null;
    _target = null;
    Failure? failure;
    switch (result) {
      case Success(:final value):
        _settings = value;
      case Error(failure: final error):
        failure = error;
    }
    notifyListeners();
    return failure;
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    super.dispose();
  }
}
