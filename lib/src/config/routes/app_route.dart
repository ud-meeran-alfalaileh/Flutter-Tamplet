import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_templet/injection_container.dart';
import 'package:flutter_templet/src/data/auth/presentation/cubit/login_cubit.dart';
import 'package:flutter_templet/src/view/auth/main_auth_page.dart';
import 'package:material_ui/material_ui.dart';

class Routes {
  static const String init = "/";
  static const String questionPage2 = "/QuestionPage2";
  static const String login = '/login';

  // static const String location = '/location';
  static const String main = '/main';
}

// LoginScreen
class AppRoutes {
  static Route? onGenerate(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      // case Routes.init:
      //   return MaterialPageRoute(builder: (context) => SplashScreen());
      case Routes.login:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => LoginCubit(sl()),
            child: MainAuthPage(isGuest: false),
          ),
        );

      default:
    }
    // return MaterialPageRoute(builder: (context) => SplashScreen());
  }
}
