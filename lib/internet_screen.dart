import 'dart:async';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:material_ui/material_ui.dart';

class ConnectivityListener extends StatefulWidget {
  final GlobalKey<ScaffoldMessengerState> messengerKey;
  final Widget child;

  const ConnectivityListener({
    super.key,
    required this.messengerKey,
    required this.child,
  });

  @override
  State<ConnectivityListener> createState() => _ConnectivityListenerState();
}

class _ConnectivityListenerState extends State<ConnectivityListener>
    with WidgetsBindingObserver {
  final _connection = InternetConnection();
  StreamSubscription<InternetStatus>? _sub;
  bool _wasOffline = false;
  int _checkId = 0; // cancels outdated verifications

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _sub = _connection.onStatusChange.listen(_onStatus);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _verify(); // re-check instead of trusting stale state
    }
  }

  void _onStatus(InternetStatus status) {
    if (status == InternetStatus.connected) {
      _checkId++; // cancel any pending verification
      _setOnline(true);
    } else {
      _verify();
    }
  }

  /// Only report offline if several checks in a row fail.
  Future<void> _verify() async {
    final id = ++_checkId;

    for (var attempt = 0; attempt < 3; attempt++) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted || id != _checkId) return;

      if (await _connection.hasInternetAccess) {
        if (mounted && id == _checkId) _setOnline(true);
        return;
      }
    }

    if (mounted && id == _checkId) _setOnline(false);
  }

  void _setOnline(bool online) {
    final messenger = widget.messengerKey.currentState;
    if (messenger == null) return;

    if (!online) {
      if (_wasOffline) return;
      _wasOffline = true;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.wifi_off_rounded, color: Colors.white, size: 20),
                SizedBox(width: 12),
                Expanded(child: Text('No internet connection')),
              ],
            ),
            backgroundColor: Colors.red,
            duration: Duration(days: 1),
            behavior: SnackBarBehavior.floating,
          ),
        );
    } else if (_wasOffline) {
      _wasOffline = false;
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('Back online'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
