import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/core/controllers/language_controller.dart';
import 'custom_drawer.dart';
import 'signup_screen.dart';
import 'products_screen.dart';

class HomeScreen extends StatelessWidget {
  final LanguageController langController = Get.find();
  final sliderValue = 50.0.obs;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      appBar: AppBar(
        title: Text(langController.homeTitle.value),
        centerTitle: true,
        backgroundColor: Colors.green,
        elevation: 0,
      ),
      drawer: CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SLIDER
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      langController.offersTitle.value,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(height: 15),
                    Obx(() => Slider(
                      value: sliderValue.value,
                      min: 0,
                      max: 100,
                      divisions: 10,
                      label: '${sliderValue.value.round()}%',
                      activeColor: Colors.green,
                      inactiveColor: Colors.green[100],
                      onChanged: (value) {
                        sliderValue.value = value;
                      },
                    )),
                    SizedBox(height: 10),
                    Obx(() => Text(
                      '${langController.offersSlider.value}: ${sliderValue.value.round()}%',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    )),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            // Buttons
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // زر التسجيل
                  Container(
                    width: double.infinity,
                    height: 60,
                    margin: EdgeInsets.only(bottom: 20),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.to(() => SignupScreen());
                      },
                      icon: Icon(Icons.person_add, size: 24),
                      label: Text(
                        langController.newAccount.value,
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ),
                    ),
                  ),

                  // زر المنتجات
                  Container(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.to(() => ProductsScreen());
                      },
                      icon: Icon(Icons.shopping_cart, size: 24),
                      label: Text(
                        langController.viewProducts.value,
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // مؤشر اللغة
            Container(
              margin: EdgeInsets.only(top: 20),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    langController.isArabic.value
                        ? Icons.language
                        : Icons.translate,
                    color: Colors.green,
                  ),
                  SizedBox(width: 10),
                  Text(
                    langController.isArabic.value
                        ? 'اللغة: العربية'
                        : 'Language: English',
                    style: TextStyle(color: Colors.green[800]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }
}