import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/modules/auth/auth_controller.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/app_field.dart';
import 'package:umkmku/app/widgets/segmented.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.green,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Text('U',
                        style: TextStyle(
                            color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
                  ),
                  const SizedBox(height: 12),
                  const Text('UMKMKu',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  const Text('Belanja dan berjualan produk lokal',
                      style: TextStyle(color: AppColors.muted)),
                  const SizedBox(height: 20),
                  Obx(() => Segmented(
                        options: const ['Pembeli', 'Penjual'],
                        selected: c.role.value,
                        onChanged: (v) => c.role.value = v,
                      )),
                  const SizedBox(height: 14),
                  AppField(
                    label: 'Email',
                    hint: 'nama@email.com',
                    controller: c.emailC,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 14),
                  AppField(
                    label: 'Kata sandi',
                    hint: 'Masukkan kata sandi',
                    obscure: true,
                    controller: c.passC,
                  ),
                  const SizedBox(height: 22),
                  AppButton('Masuk', onTap: c.login),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Belum punya akun? ',
                          style: TextStyle(color: AppColors.muted)),
                      GestureDetector(
                        onTap: () => Get.toNamed(Routes.register),
                        child: const Text('Daftar',
                            style: TextStyle(
                                color: AppColors.green, fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
