import 'package:f1_merchandise/app/bindings/app_bindings.dart';
import 'package:f1_merchandise/app/routes/app_pages.dart';
import 'package:f1_merchandise/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      initialRoute: AppRoutes.products,
      getPages: AppPages.pages,
      theme: ThemeData.dark(),
    );
  }
}
