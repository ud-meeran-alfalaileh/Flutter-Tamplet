import 'languages.dart';

class LanguageAr extends Languages {
  // 3) Your Arabic class
  @override
  String get hungryTitle => 'جوعان؟\nيلّا نبلّش.';
  @override
  String get mobileNumber => 'رقم الموبايل';
  @override
  String get sendMeCode => 'ابعتولي الرمز';
  @override
  String get or => 'أو';
  @override
  String get continueAsGuest => 'المتابعة كضيف';
  @override
  String get invalidMobileNumber => 'أدخل رقم موبايل صحيح، مثل 79 123 4567';
  @override
  String get comingSoon => 'قريباً';

  @override
  String get loginText => "جائع؟/nلننطلق";

  @override
  String get account => "الحساب";

  @override
  String get home => "الرئيسية";

  @override
  String get menu => "القائمة";

  @override
  String get orders => "الطلبات";
  @override
  String get changeNumber => 'تغيير الرقم';

  @override
  String get phoneSignInUnavailable =>
      'تسجيل الدخول برقم الهاتف غير متاح حالياً';

  @override
  String get somethingWentWrong => 'حدث خطأ ما، حاول مرة أخرى';

  @override
  String get verificationCode => 'رمز التحقق';

  @override
  String get verifyCode => 'تأكيد الرمز';

  @override
  String get cantDecideTitle => 'محتار؟\nارمِ المكعب';
  @override
  String get pickForYou => 'رح نختارلك واحد.';
  @override
  String get rollTheCube => 'ارمِ المكعب';
  @override
  String get rolling => 'عم نختار...';
  @override
  String get rollAgain => 'جرّب كمان مرة';
  @override
  String get takeIt => 'بدي ياه';
  @override
  String get addMore => 'إضافات';

  @override
  String get addToCart => 'أضف';

  @override
  String get burgerOrMeal => 'برغر ولا وجبة؟';

  @override
  String get friesAndDrink => 'بطاطا ومشروب';

  @override
  String get howHot => 'قديش حار؟';

  @override
  String get jod => 'د.أ';

  @override
  String get justBurger => 'البرغر لحاله';

  @override
  String get leaveOut => 'بدك تشيل إشي؟';

  @override
  String get noteForGrill => 'ملاحظة للمطبخ';

  @override
  String get noteHint => 'قصّوه نصين، والصوص على جنب';

  @override
  String get retry => 'حاول مرة ثانية';

  @override
  String get meal => "وجبة";
  @override
  String get findFavorite => 'دوّر على أكلتك الجاية';
  @override
  String get somethingSpicy => 'إشي حار';
  @override
  String get underFive => 'أقل من 5 د.أ';
  @override
  String get freshAdditions => 'أصناف جديدة';
  @override
  String get saved => 'المحفوظة';
  @override
  String get spicy => 'حار';
  @override
  String get newLabel => 'جديد';
  @override
  String get viewOrder => 'شوف الطلب';
  @override
  String get pricesNote => 'الأسعار بالدينار وشاملة الضريبة.';
  @override
  String get nothingFound => 'ما لقينا إشي';

  @override
  // TODO: implement tryDifferentSearch
  String get tryDifferentSearch => "جرِّب كلمةً أخرى أو مرشِّحاً آخر.";
}
