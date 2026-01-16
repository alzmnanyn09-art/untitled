import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled/app/core/controllers/language_controller.dart';
import 'home_screen.dart';

void main() {
  Get.put(LanguageController());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Farmers Market',
      theme: ThemeData.light(),
      home: HomeScreen(),
    );
  }
}
