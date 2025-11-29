import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:furnitue_app/Pages/onboarding.dart';
import 'theme_controller.dart';

void main() {
  Get.put(ThemeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (controller) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,

          themeMode: controller.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),

          home: const Onboarding(),
        );
      },
    );
  }
}
