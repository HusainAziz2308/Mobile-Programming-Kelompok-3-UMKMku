import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/bindings/app_binding.dart';
import 'package:umkmku/app/routes/app_pages.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/theme/app_theme.dart';

void main() => runApp(const UmkmkuApp());

class UmkmkuApp extends StatelessWidget {
  const UmkmkuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'UMKMKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialBinding: AppBinding(),
      initialRoute: Routes.login,
      getPages: AppPages.pages,
    );
  }
}
