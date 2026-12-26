class EndPoints {
  static const String baseUrl = 'https://cube-burger.com/api/v1/';
  static const String clientURL = 'https://cube-burger.com/api/v1/client/';
  static const String publicGlobalURL = '${baseUrl}public/';
  static const String authURL = '${baseUrl}auth/';
  static const String authCompanyURL =
      'https://cube-burger.com/api/v1/auth/companies/';

  static const String city = '${publicGlobalURL}cities';
  static const String createApplication =
      '${publicGlobalURL}account-applications';
  static const String carTypes = '${publicGlobalURL}car-types';

  static String get getProfile => "";

  static String get logout => "";

  static String get deleteAccount => "";

  static String get login =>
      "$authURL"
      "login";

  static String get notificationReadAll => "";
  static String get category =>
      "$baseUrl"
      "categories";

  static String get notification => "";

  static String get loginGuest =>
      "$authURL"
      "guest";

  static String get verifyOtp =>
      "$authURL"
      "verify-otp";

  static String get sendOtp =>
      "$authURL"
      "send-otp";

  static String get dashboard =>
      "$baseUrl"
      "bootstrap";

  static String get product => "${baseUrl}products";

  static String get addOns => "${baseUrl}extras";

  static String get fav => "${baseUrl}favorites";

  static String get homeSliders => "${baseUrl}home/slider";
  static String get address => "${baseUrl}addresses";

  static String get cart => "${baseUrl}cart";

  //////
}
