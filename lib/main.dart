import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'bindings/main_binding.dart';
import 'core/theme/app_theme.dart';
import 'presentation/pages/main_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'BePay Financial Dashboard',
      theme: AppTheme.lightTheme,
      initialBinding: MainBinding(),
      home: const MainLayout(),
      debugShowCheckedModeBanner: false,
    );
  }
}
