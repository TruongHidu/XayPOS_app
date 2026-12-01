import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../domain/validation/table_validation.dart';
import 'table_events.dart';

/// Request lifetime and shared resource locks, without CRUD/business rules.
class TableController extends ChangeNotifier {
  TableController({
    required AppSession? Function() session,
    required this.events,
    this.onAccessDenied,
  }) : _session = session,
       _scope = AccessPolicy.tableScope(session());
  final AppSession? Function() _session;
  final Object? _scope;
  Object? get scope => _scope;
  final TableEvents events;
  final Future<void> Function(Failure)? onAccessDenied;
  bool _disposed = false;
  final Map<String, int> _reads = {};
  bool get isCurrent =>
      !_disposed && _scope == AccessPolicy.tableScope(_session());
  bool can(String permission) =>
      isCurrent &&
      AccessPolicy.canTables(_session(), 'TABLE_VIEW') &&
      AccessPolicy.canTables(_session(), permission);
  bool pending(String key) => events.pending(key);
  static Failure get expired => Failure(
    type: FailureType.forbidden,
    code: 'TABLE_SCOPE_CHANGED',
    message: currentL10n.tableErrScopeChanged,
  );
  static Failure get empty => Failure(
    type: FailureType.validation,
    code: 'EMPTY_UPDATE_REQUEST',
    message: currentL10n.errEmptyUpdateRequest,
  );
  static Failure get occupied => Failure(
    type: FailureType.conflict,
    code: 'TABLE_HAS_OPEN_SESSION',
    message: currentL10n.tableErrOccupied,
  );
  static Failure get terminal => Failure(
    type: FailureType.conflict,
    code: 'INVALID_TABLE_SESSION_TRANSITION',
    message: currentL10n.tableErrTerminalSession,
  );
  static Failure? validate(Object input) {
    final errors = TableValidation.input(input);
    return errors.isEmpty ? null : validation(errors);
  }

  static Failure? snapshotVersion(int expected, int baseline) =>
      expected == baseline
      ? null
      : validation({'expectedVersion': currentL10n.tableErrVersionMismatch});

  static Failure validation(Map<String, String> errors) => Failure(
    type: FailureType.validation,
    code: 'VALIDATION_ERROR',
    message: currentL10n.tableErrCheckInput,
    fieldErrors: errors,
  );
  void changed() {
    if (isCurrent) notifyListeners();
  }

  Future<void> report(Failure f) async {
    if (isCurrent &&
        const {
          FailureType.forbidden,
          FailureType.unauthorized,
          FailureType.featureNotEntitled,
          FailureType.subscriptionNotActive,
          FailureType.restaurantInactive,
        }.contains(f.type)) {
      await onAccessDenied?.call(f);
    }
  }

  Future<Result<T>> read<T>(
    String key,
    Future<Result<T>> Function() operation, {
    String permission = 'TABLE_VIEW',
  }) async {
    if (!can(permission)) return Error(expired);
    final generation = (_reads[key] ?? 0) + 1;
    _reads[key] = generation;
    final result = await operation();
    if (!can(permission) || _reads[key] != generation) {
      return Error(expired);
    }
    if (result case Error(failure: final f)) await report(f);
    return can(permission) ? result : Error(expired);
  }

  Future<Result<T>> mutate<T>(
    String key,
    String permission,
    Future<Result<T>> Function() operation, {
    Failure? invalid,
    required TableChange Function(T) change,
  }) async {
    if (!can(permission)) return Error(expired);
    if (invalid != null) return Error(invalid);
    if (!events.lock(key)) {
      return Error(
        Failure(
          type: FailureType.conflict,
          code: 'TABLE_BUSY',
          message: currentL10n.tableErrBusy,
        ),
      );
    }
    changed();
    try {
      final result = await operation();
      if (!can(permission)) return Error(expired);
      if (result case Success(value: final value)) {
        events.emit(change(value));
      }
      if (result case Error(failure: final f)) {
        await report(f);
        if (f.type == FailureType.notFound && isCurrent) onMissing();
        if (f.isNetwork) {
          return Error(
            Failure(
              type: f.type,
              code: f.code,
              fieldErrors: f.fieldErrors,
              message: currentL10n.tableErrNetworkUncertain,
            ),
          );
        }
      }
      return can(permission) ? result : Error(expired);
    } finally {
      events.unlock(key);
      changed();
    }
  }

  void onMissing() {}
  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
