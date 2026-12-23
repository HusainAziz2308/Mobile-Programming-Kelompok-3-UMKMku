import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/modules/auth/auth_controller.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/app_field.dart';
import 'package:umkmku/app/widgets/segmented.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Akun')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          AppField(label: 'Nama lengkap', hint: 'Nama kamu', controller: c.regNameC),
          const SizedBox(height: 14),
          AppField(
            label: 'Email',
            hint: 'nama@email.com',
            controller: c.regEmailC,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 14),
          AppField(
            label: 'Nomor HP',
            hint: '08xxxxxxxxxx',
            controller: c.regPhoneC,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 14),
          AppField(
            label: 'Kata sandi',
            hint: 'Minimal 8 karakter',
            obscure: true,
            controller: c.regPassC,
          ),
          const SizedBox(height: 14),
          const Text('Daftar sebagai',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Obx(() => Segmented(
                options: const ['Pembeli', 'Pemilik UMKM'],
                selected: c.regRole.value,
                onChanged: (v) => c.regRole.value = v,
              )),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Obx(() => AppButton(
                c.loading.value ? 'Memproses...' : 'Daftar',
                onTap: c.loading.value ? null : c.register,
              )),
        ),
      ),
    );
  }
}
