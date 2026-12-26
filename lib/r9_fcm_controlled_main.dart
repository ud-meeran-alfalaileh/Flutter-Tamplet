// // Temporary debug entry point. Never publish or run on a real customer device.
// // Uses the existing Q-Sign Firebase project and normal notification presentation service.
// import 'dart:io';

// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/services.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:flutter_templet/firebase_options.dart';
// import 'package:flutter_templet/src/data/notification/notification_services/notification_services.dart';

// const expectedProject = 'q-sign-8c103';
// const authorisedQa = bool.fromEnvironment('R9_SINGLE_DEVICE_QA');
// final qaNotifications = NotificationServices();

// @pragma('vm:entry-point')
// Future<void> backgroundQa(RemoteMessage message) async {
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
// }

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   if (!kDebugMode || !authorisedQa ||
//       DefaultFirebaseOptions.currentPlatform.projectId != expectedProject) {
//     throw StateError('Controlled QA is not authorised or the Firebase project does not match.');
//   }
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   if (Firebase.app().options.projectId != expectedProject) {
//     throw StateError('Native Firebase project mismatch');
//   }
//   FirebaseMessaging.onBackgroundMessage(backgroundQa);
//   await qaNotifications.initInfo();
//   runApp(const MaterialApp(home: QaPage()));
// }

// class QaPage extends StatefulWidget {
//   const QaPage({super.key});
//   @override
//   State<QaPage> createState() => _QaPageState();
// }

// class _QaPageState extends State<QaPage> {
//   String _status = 'Request permission and copy a fresh token.';
//   bool _busy = false;

//   Future<void> _copyToken() async {
//     setState(() { _busy = true; _status = 'Checking permission and registration…'; });
//     try {
//       final messaging = FirebaseMessaging.instance;
//       final settings = await messaging.requestPermission(alert: true, badge: true, sound: true);
//       if (settings.authorizationStatus != AuthorizationStatus.authorized &&
//           settings.authorizationStatus != AuthorizationStatus.provisional) {
//         throw StateError('Notification permission not granted');
//       }
//       if (Platform.isIOS) {
//         String? apns;
//         for (var i = 0; i < 15; i++) {
//           apns = await messaging.getAPNSToken();
//           if (apns != null) break;
//           await Future<void>.delayed(const Duration(seconds: 1));
//         }
//         if (apns == null) {
//           if (mounted) setState(() => _status = 'APNs token unavailable. Check provisioning and Firebase APNs setup.');
//           return;
//         }
//       }
//       final token = await messaging.getToken();
//       if (token == null || token.isEmpty) throw StateError('No FCM token');
//       await Clipboard.setData(ClipboardData(text: token));
//       if (mounted) setState(() => _status = 'FCM token copied. Paste only into the private server prompt. Clear clipboard after testing.');
//     } catch (e) {
//       if (mounted) setState(() => _status = 'Registration failed: ${e.runtimeType}. Check permissions and Firebase setup.');
//     } finally {
//       if (mounted) setState(() => _busy = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) => Scaffold(
//     appBar: AppBar(title: const Text('Q-Sign R9 FCM QA')),
//     body: SafeArea(child: SingleChildScrollView(child: Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         const Text('Synthetic test only — no Q-Sign API calls or login.'),
//         Text('Existing Firebase project: $expectedProject'),
//         const SizedBox(height: 20),
//         Text(_status),
//         const SizedBox(height: 12),
//         ElevatedButton(onPressed: _busy ? null : _copyToken, child: const Text('Request permission and copy FCM token')),
//         const SizedBox(height: 12),
//         ElevatedButton(onPressed: () async {
//           await Clipboard.setData(const ClipboardData(text: ''));
//           if (mounted) setState(() => _status = 'Clipboard cleared.');
//         }, child: const Text('Clear clipboard')),
//         const SizedBox(height: 12),
//         const Text('Use only a dedicated authorised test device. This debug build may replace the installed Q-Sign app. The normal application is not started.'),
//       ]),
//     ))),
//   );
// }
