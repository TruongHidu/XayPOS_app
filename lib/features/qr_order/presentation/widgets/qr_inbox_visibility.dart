import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/qr_request.dart';
import '../controllers/qr_inbox_controller.dart';
import '../providers/qr_request_providers.dart';

/// Each visible route owns its subscription, so closing a dialog cannot stop
/// polling for the workspace that becomes visible underneath it.
class QrInboxVisibility extends ConsumerStatefulWidget {
  const QrInboxVisibility({super.key, required this.child, this.entryType});
  final Widget child;

  /// Which inbox polls while this route is visible; null keeps both table and
  /// takeaway QR inboxes synced together.
  final QrEntryType? entryType;
  @override
  ConsumerState<QrInboxVisibility> createState() => _QrInboxVisibilityState();
}

class _QrInboxVisibilityState extends ConsumerState<QrInboxVisibility>
    with WidgetsBindingObserver, RouteAware {
  List<QrInboxController> _inboxes = const [];
  ModalRoute<void>? _route;
  RouteObserver<ModalRoute<void>>? _observer;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of<void>(context);
    if (_route == route) return;
    _observer?.unsubscribe(this);
    _route = route;
    _observer = ref.read(qrRequestsRouteObserverProvider);
    if (route != null) _observer!.subscribe(this, route);
  }

  void _setVisibleAll(List<QrInboxController> targets, bool visible) {
    for (final inbox in targets) {
      inbox.setVisible(this, visible);
    }
  }

  @override
  void didPushNext() => _setVisibleAll(_inboxes, false);
  @override
  void didPopNext() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && (_route?.isCurrent ?? false)) {
        _setVisibleAll(_inboxes, true);
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final resumed = state == AppLifecycleState.resumed;
    for (final inbox in _inboxes) {
      inbox.setForeground(resumed);
    }
  }

  bool _sameInboxes(List<QrInboxController> a, List<QrInboxController> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!identical(a[i], b[i])) return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final types = widget.entryType == null
        ? QrEntryType.values
        : [widget.entryType!];
    final next = [for (final type in types) ref.watch(qrInboxFor(type))];
    if (!_sameInboxes(_inboxes, next)) {
      for (final old in _inboxes) {
        if (!next.any((n) => identical(n, old))) {
          old.setVisible(this, false);
        }
      }
      _inboxes = next;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_sameInboxes(_inboxes, next)) return;
        final foreground =
            WidgetsBinding.instance.lifecycleState == null ||
            WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
        final visible = _route?.isCurrent ?? true;
        for (final inbox in next) {
          inbox
            ..setForeground(foreground)
            ..setVisible(this, visible);
        }
      });
    }
    return widget.child;
  }

  @override
  void dispose() {
    _observer?.unsubscribe(this);
    _setVisibleAll(_inboxes, false);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
