// import 'dart:async';

// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_templet/src/data/auth/data/datasources/auth_user_remote_date_source.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// /// One service instance for the current signed-in installation.
// /// A backend device ID is stored only alongside its user/app scope.
// class DeviceTokenService {
//   DeviceTokenService(this._remote);

//   final AuthUserRemoteDataSource _remote;
//   StreamSubscription<String>? _subscription;
//   Future<void>? _registration;
//   String? _appType;
//   int? _userId;
//   String? _lastRegisteredToken;
//   int _generation = 0;

//   static const _deviceIdKey = 'qsign_registered_device_id_v2';
//   static const _deviceScopeKey = 'qsign_registered_device_scope_v2';
//   static const _legacyTokenKey = 'last_registered_fcm_token';

//   String get _scope => '${_appType ?? 'none'}:${_userId ?? 'legacy'}';

//   /// Call only after the Passport token has been persisted.
//   /// An unchanged token is still registered once per app start, allowing the
//   /// server to reactivate an installation disabled on the server side.
//   Future<void> start(String appType, {int? userId}) async {
//     final generation = ++_generation;
//     await _subscription?.cancel();
//     _subscription = null;
//     _appType = appType;
//     _userId = userId;
//     _lastRegisteredToken = null;

//     try {
//       await FirebaseMessaging.instance.requestPermission();
//     } catch (_) {
//       // Permission errors must not interrupt authentication.
//     }
//     if (generation != _generation) return;

//     _subscription = FirebaseMessaging.instance.onTokenRefresh.listen(
//       (token) => unawaited(_registerIfChanged(token, generation)),
//       onError: (Object _) {},
//     );

//     try {
//       final token = await FirebaseMessaging.instance.getToken();
//       if (token != null && token.isNotEmpty) {
//         await _registerIfChanged(token, generation);
//       }
//     } catch (_) {
//       // A future onTokenRefresh can still register the device.
//     }
//   }

//   Future<void> _registerIfChanged(String token, int generation) async {
//     if (token.isEmpty || generation != _generation) return;
//     // Serialize refresh and startup registration to prevent competing upserts.
//     while (_registration != null) {
//       try {
//         await _registration;
//       } catch (_) {}
//       if (generation != _generation) return;
//     }
//     if (token == _lastRegisteredToken) return;

//     final operation = _registerAndSave(token, generation);
//     _registration = operation;
//     try {
//       await operation;
//     } finally {
//       if (identical(_registration, operation)) _registration = null;
//     }
//   }

//   Future<void> _registerAndSave(String token, int generation) async {
//     final type = _appType;
//     if (type == null || generation != _generation) return;
//     try {
//       final deviceId = await _remote.registerDevice(type, fcmToken: token);
//       if (generation != _generation) return;

//       final prefs = await SharedPreferences.getInstance();
//       if (generation != _generation) return;
//       await prefs.setInt(_deviceIdKey, deviceId);
//       await prefs.setString(_deviceScopeKey, _scope);
//       // Remove the old plaintext token cache; server registration is the truth.
//       await prefs.remove(_legacyTokenKey);
//       _lastRegisteredToken = token;
//     } catch (_) {
//       // Not acknowledged: retry on next launch or FCM token refresh.
//     }
//   }

//   /// Stop refreshes, finish pending registration, then return the current
//   /// owner's server device ID. No other account's device ID may be used.
//   Future<int?> prepareForLogout() async {
//     await _subscription?.cancel();
//     _subscription = null;
//     final pending = _registration;
//     if (pending != null) {
//       try {
//         await pending.timeout(const Duration(seconds: 12));
//       } catch (_) {
//         // Never block logout indefinitely on an FCM request.
//       }
//     }
//     ++_generation;
//     final prefs = await SharedPreferences.getInstance();
//     if (prefs.getString(_deviceScopeKey) != _scope) return null;
//     return prefs.getInt(_deviceIdKey);
//   }

//   /// Clear all locally persisted registration information on logout.
//   Future<void> stop() async {
//     ++_generation;
//     await _subscription?.cancel();
//     _subscription = null;
//     _appType = null;
//     _userId = null;
//     _lastRegisteredToken = null;
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove(_deviceIdKey);
//     await prefs.remove(_deviceScopeKey);
//     await prefs.remove(_legacyTokenKey);
//   }
// }
