import 'package:material_ui/material_ui.dart';

abstract class Languages {
  String get hungryTitle;
  String get mobileNumber;
  String get sendMeCode;
  String get or;
  String get continueAsGuest;
  String get invalidMobileNumber;
  String get comingSoon;

  // 2) Your English class

  String get loginText;

  String get home;

  String get menu;

  String get orders;

  String get account;
  String get cantDecideTitle;
  String get pickForYou;
  String get rollTheCube;
  String get rolling;
  String get rollAgain;
  String get takeIt;

  String get phoneSignInUnavailable;

  String get somethingWentWrong;

  String get verificationCode;

  String get verifyCode;

  String get changeNumber;

  String get burgerOrMeal;

  String get justBurger;

  String get friesAndDrink;

  String get howHot;

  String get addMore;

  String get leaveOut;

  String get noteForGrill;

  String get noteHint;

  String get jod;

  String get addToCart;

  String get retry;

  String get findFavorite;
  String get somethingSpicy;
  String get underFive;
  String get freshAdditions;
  String get saved;
  String get spicy;
  String get newLabel;
  String get viewOrder;
  String get pricesNote;
  String get nothingFound;

  String get meal;

  String get tryDifferentSearch;
  static Languages? of(BuildContext context) {
    return Localizations.of<Languages>(context, Languages);
  }
}
