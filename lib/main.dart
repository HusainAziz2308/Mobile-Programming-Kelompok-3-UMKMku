
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:umkmku/firebase_options.dart';
import 'package:umkmku/app/bindings/app_binding.dart';
import 'package:umkmku/app/routes/app_pages.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/services/auth_service.dart';
import 'package:umkmku/app/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Pengaturan orientasi aplikasi
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // Pulihkan sesi sebelum aplikasi tampil
  await Get.putAsync(() => AuthService().init(), permanent: true);

  runApp(const UmkmkuApp());
}

class UmkmkuApp extends StatelessWidget {
  const UmkmkuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'UMKMKu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialBinding: AppBinding(),
      initialRoute: Get.find<AuthService>().isLoggedIn
          ? Get.find<AuthService>().homeRoute
          : Routes.login,
      getPages: AppPages.pages,
    );
  }
}
