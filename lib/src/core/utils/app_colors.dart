import 'package:material_ui/material_ui.dart';

class AppColors {
  // Brand
  static const Color primary = Color(0xffd4213a); // header, buttons, selected
  static const Color primaryDark = Color(
    0xffa81329,
  ); // toggle track, links, "Closed"
  static const Color primaryDeep = Color(0xff8e1327); // promo banner
  static const Color secondary = Color(0xff151112); // "+" button, headings
  static const Color green = Color(0xff23a25b);

  // Surfaces
  static const Color background = Color(0xfff8f5ee);
  static const Color surface = Color(0xfff0e7dc); // cards, chips, search field

  // Text
  static const Color mainText = Color(0xff151112);
  static const Color secText = Color(0xff6b605a);
  static const Color textGrey = Color(0xff6b605a);
  static const Color darkText = Color(0xff151112);
  static const Color darkGrey = Color(0xff6b605a);

  static const Color lightGrey = Color(0xffddd2c5); // dividers
  static const Color thirdText = Color(0xff6b605a);
  static const Color hint = Color(0xff757575);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color black1 = Color(0xff151112);
  static const Color borderColor = Color(0xffddd2c5);
  static const Color red = Color(0xffa81329);

  static const Color lightGold = Color(0xffFFF9E5);
  static const Color gold = Color(0xfffacc15);
  static const Color purpleLight = Color(0xfff3e8ff);

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xff241a36), Color(0xff8a46ff)],
    begin: Alignment.bottomRight,
    end: Alignment.topLeft,
  );

  static Color get shimmerBase => const Color(0xfff0e7dc);

  static Color get shimmerHighlight => const Color(0xfff8f5ee);

  static const Color busy = Color(0xffc2790a);
}
