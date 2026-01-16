import 'package:get/get.dart';

class LanguageController extends GetxController {
  var isArabic = true.obs;

  // جميع النصوص في التطبيق
  var homeTitle = 'الرئيسية'.obs;
  var productsTitle = 'المنتجات'.obs;
  var signupTitle = 'إنشاء حساب'.obs;
  var offersTitle = 'عروض اليوم'.obs;
  var registerButton = 'تسجيل'.obs;
  var viewProducts = 'عرض المنتجات'.obs;
  var newAccount = 'إنشاء حساب جديد'.obs;
  var nameLabel = 'الاسم الكامل'.obs;
  var emailLabel = 'البريد الإلكتروني'.obs;
  var passwordLabel = 'كلمة المرور'.obs;
  var phoneLabel = 'الهاتف'.obs;
  var addressLabel = 'العنوان'.obs;
  var selectImage = 'اضغط لاختيار صورة'.obs;
  var successMsg = 'تم إنشاء الحساب بنجاح'.obs;
  var languageMenu = 'English / العربية'.obs;
  var details = 'تفاصيل المنتج'.obs;
  var price = 'السعر:'.obs;
  var requiredField = 'هذا الحقل مطلوب'.obs;
  var splashText = 'سوق المزارعين'.obs;
  var offersSlider = 'خصم 50%'.obs;
  var save = 'حفظ'.obs;
  var cancel = 'إلغاء'.obs;
  var chooseLanguage = 'اختر اللغة'.obs;
  var hello = 'مرحباً'.obs;

  void toggleLanguage() {
    isArabic.value = !isArabic.value;

    if (isArabic.value) {
      _setArabic();
    } else {
      _setEnglish();
    }
    update();
  }

  void _setArabic() {
    homeTitle.value = 'الرئيسية';
    productsTitle.value = 'المنتجات';
    signupTitle.value = 'إنشاء حساب';
    offersTitle.value = 'عروض اليوم';
    registerButton.value = 'تسجيل';
    viewProducts.value = 'عرض المنتجات';
    newAccount.value = 'إنشاء حساب جديد';
    nameLabel.value = 'الاسم الكامل';
    emailLabel.value = 'البريد الإلكتروني';
    passwordLabel.value = 'كلمة المرور';
    phoneLabel.value = 'الهاتف';
    addressLabel.value = 'العنوان';
    selectImage.value = 'اضغط لاختيار صورة';
    successMsg.value = 'تم إنشاء الحساب بنجاح';
    languageMenu.value = 'English / العربية';
    details.value = 'تفاصيل المنتج';
    price.value = 'السعر:';
    requiredField.value = 'هذا الحقل مطلوب';
    splashText.value = 'سوق المزارعين';
    offersSlider.value = 'خصم 50%';
    save.value = 'حفظ';
    cancel.value = 'إلغاء';
    chooseLanguage.value = 'اختر اللغة';
    hello.value = 'مرحباً';
  }

  void _setEnglish() {
    homeTitle.value = 'Home';
    productsTitle.value = 'Products';
    signupTitle.value = 'Sign Up';
    offersTitle.value = 'Today\'s Offers';
    registerButton.value = 'Register';
    viewProducts.value = 'View Products';
    newAccount.value = 'Create New Account';
    nameLabel.value = 'Full Name';
    emailLabel.value = 'Email';
    passwordLabel.value = 'Password';
    phoneLabel.value = 'Phone';
    addressLabel.value = 'Address';
    selectImage.value = 'Tap to select image';
    successMsg.value = 'Account created successfully';
    languageMenu.value = 'العربية / English';
    details.value = 'Product Details';
    price.value = 'Price:';
    requiredField.value = 'This field is required';
    splashText.value = 'Farmers Market';
    offersSlider.value = '50% Discount';
    save.value = 'Save';
    cancel.value = 'Cancel';
    chooseLanguage.value = 'Choose Language';
    hello.value = 'Hello';
  }
}
