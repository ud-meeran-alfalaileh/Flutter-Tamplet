const String imgPath = 'assets/img';
const String iconPath = 'assets/icons';

class AppImages {
  // Splash and header logo
  static const String logoTop = '$imgPath/logo_top.png';
  static const String logoMiddle = '$imgPath/logo_middle.png';
  static const String logoBottom = '$imgPath/logo_bottom.png';
  static const String logoText = '$imgPath/logo_text.png';

  static const List<String> logoParts = [
    logoBottom,
    logoMiddle,
    logoTop,
    logoText,
  ];

  // Onboarding
  static const String burger = '$imgPath/burger.png';
  static const String fries = '$imgPath/fries.png';

  // Login
  static const String loginBurger = '$imgPath/login_burger.png';
  static const String google = '$iconPath/google.png';
}