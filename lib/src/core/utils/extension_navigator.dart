import 'package:material_ui/material_ui.dart';

extension ExtendNavigator on BuildContext {
  Future<dynamic> push(Widget page) async {
    return Navigator.push(this, MaterialPageRoute(builder: (context) => page));
  }

  Future<dynamic> pushNamed(String name) async {
    return Navigator.pushNamed(this, name);
  }

  Future<dynamic> pushReplacement(Widget page) async {
    return Navigator.pushReplacement(
      this,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  void pop([dynamic result]) {
    Navigator.pop(this, result);
  }

  Future<dynamic> pushReplacementName(String name) async {
    return Navigator.pushReplacementNamed(this, name);
  }

  Future<void> clearStackAndPush(Widget page) async {
    Navigator.of(this).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => page),
      (Route<dynamic> route) => false,
    );
  }

  /// Clears all previous routes and pushes the given named route
  Future<void> clearStackAndPushNamed(String routeName) async {
    Navigator.of(
      this,
    ).pushNamedAndRemoveUntil(routeName, (Route<dynamic> route) => false);
  }

  Future<void> restartToLogin(Widget loginPage) async {
    Navigator.of(this).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => loginPage),
      (route) => false,
    );
  }
}
