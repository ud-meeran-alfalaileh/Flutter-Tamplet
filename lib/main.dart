import 'dart:developer';

// import 'package:flutter_templet/src/data/notification/notification_services/notification_services.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// keep your existing import with hide ...
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    as fl
    show GlobalMaterialLocalizations, GlobalCupertinoLocalizations;
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_templet/firebase_options.dart';
import 'package:flutter_templet/internet_screen.dart';
import 'package:flutter_templet/src/config/localization/locale_constant.dart';
import 'package:flutter_templet/src/config/routes/app_route.dart';
import 'package:flutter_templet/src/config/theme/app_theme.dart';
import 'package:flutter_templet/src/core/utils/app_strings.dart';
import 'package:flutter_templet/src/core/utils/constants.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bloc_observer.dart';
import 'injection_container.dart' as di;
import 'src/config/localization/localizations_delegate.dart';

// final NotificationServices notificationServices = NotificationServices();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // await notificationServices.initInfo();
  await di.init();
  Bloc.observer = AppBlocObserver();
  runApp(Phoenix(child: const MyApp()));
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

Locale localeLang = const Locale('ar');

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static void setLocale(BuildContext context, Locale newLocale) {
    final state = context.findAncestorStateOfType<_MyAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _initializeLocale();
  }

  void _initializeLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final storedLocale = prefs.getString(AppStrings.locale);
    final storedToken = prefs.getString(AppStrings.token);
    log(storedToken ?? "ssssss");
    // prefs.remove(AppStrings.token);
    // prefs.remove(AppStrings.isGuest);
    if (storedLocale != null) {
      setState(() {
        localeLang = Locale(storedLocale);
      });
      changeLanguage(context, localeLang.languageCode);
    } else {
      setState(() {
        localeLang = const Locale('en');
      });
    }
  }

  void setLocale(Locale locale) {
    setState(() {
      localeLang = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            FocusScope.of(context).unfocus();

            FocusScopeNode currentFocus = FocusScope.of(context);
            if (!currentFocus.hasPrimaryFocus &&
                currentFocus.focusedChild != null) {
              currentFocus.unfocus();
            }
          },
          child: MaterialApp(
            navigatorKey: di.sl<GlobalKey<NavigatorState>>(),
            scaffoldMessengerKey: Constants.messengerKey, // add this
            builder: (context, child) {
              final easyLoadingBuilder = EasyLoading.init();
              return ConnectivityListener(
                messengerKey: Constants.messengerKey,
                child: easyLoadingBuilder(context, child),
              );
            },
            locale: localeLang,
            supportedLocales: const [Locale('en', 'US'), Locale('ar')],
            localizationsDelegates: const [
              AppLocalizationsDelegate(),

              // material_ui / cupertino_ui (your existing ones)
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,

              // Flutter's own, needed by packages built on flutter/material.dart
              fl.GlobalMaterialLocalizations.delegate,
              fl.GlobalCupertinoLocalizations.delegate,
            ],
            debugShowCheckedModeBanner: false,
            onGenerateRoute: AppRoutes.onGenerate,
            theme: appTheme(),
          ),
        );
      },
    );
  }
}
