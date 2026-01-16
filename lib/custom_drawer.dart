
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/controllers/language_controller.dart';
import 'home_screen.dart';
import 'signup_screen.dart';
import 'products_screen.dart';

class CustomDrawer extends StatelessWidget {
  final LanguageController langController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() => Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green, Colors.lightGreen],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: langController.isArabic.value
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 40, color: Colors.green),
                ),
                SizedBox(height: 10),
                Text('${langController.hello.value}, المستخدم!',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.home, color: Colors.green),
            title: Text(langController.homeTitle.value),
            onTap: () {
              Get.offAll(() => HomeScreen());
            },
          ),
          ListTile(
            leading: Icon(Icons.shopping_basket, color: Colors.green),
            title: Text(langController.productsTitle.value),
            onTap: () {
              Get.to(() => ProductsScreen());
            },
          ),
          ListTile(
            leading: Icon(Icons.person_add, color: Colors.green),
            title: Text(langController.signupTitle.value),
            onTap: () {
              Get.to(() => SignupScreen());
            },
          ),
          Divider(thickness: 1),
          ListTile(
            leading: Icon(Icons.language, color: Colors.blue),
            title: Text(langController.languageMenu.value),
            trailing: Switch(
              value: langController.isArabic.value,
              onChanged: (value) {
                langController.toggleLanguage();
              },
              activeColor: Colors.green,
            ),
            onTap: () {
              langController.toggleLanguage();
              Get.back();
              Get.snackbar(
                langController.chooseLanguage.value,
                langController.isArabic.value
                    ? 'تم التبديل للعربية'
                    : 'Switched to English',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.info, color: Colors.orange),
            title: Text(langController.isArabic.value ? 'حول التطبيق' : 'About'),
            onTap: () {
              Get.defaultDialog(
                title: langController.isArabic.value ? 'حول التطبيق' : 'About App',
                content: Text(langController.isArabic.value
                    ? 'تطبيق سوق المزارعين\nإصدار 1.0.0'
                    : 'Farmers Market App\nVersion 1.0.0'),
                textConfirm: langController.save.value,
                textCancel: langController.cancel.value,
                onConfirm: () => Get.back(),
              );
            },
          ),
        ],
      ),
    ));
  }
}