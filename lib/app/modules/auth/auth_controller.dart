import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/routes/app_routes.dart';

/// Controller autentikasi (sementara dummy).
/// Pertemuan 11/14: ganti isi login() dan register() dengan Firebase/Supabase Auth.
class AuthController extends GetxController {
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final regNameC = TextEditingController();
  final regEmailC = TextEditingController();
  final regPhoneC = TextEditingController();
  final regPassC = TextEditingController();

  final role = 0.obs; // 0 = Pembeli, 1 = Penjual (login)
  final regRole = 0.obs; // 0 = Pembeli, 1 = Pemilik UMKM (register)

  void login() {
    final email = emailC.text.trim().toLowerCase();
    if (email.isEmpty || passC.text.isEmpty) {
      Get.snackbar('Gagal', 'Email dan kata sandi wajib diisi');
      return;
    }
    // Akun admin dibedakan lewat email berawalan "admin" (dummy).
    if (email.startsWith('admin')) {
      Get.offAllNamed(Routes.admin);
    } else if (role.value == 1) {
      Get.offAllNamed(Routes.seller);
    } else {
      Get.offAllNamed(Routes.user);
    }
  }

  void register() {
    if (regNameC.text.trim().isEmpty ||
        regEmailC.text.trim().isEmpty ||
        regPassC.text.length < 8) {
      Get.snackbar('Gagal', 'Lengkapi data, kata sandi minimal 8 karakter');
      return;
    }
    Get.back();
    Get.snackbar('Berhasil', 'Akun dibuat, silakan masuk');
  }

  void logout() {
    emailC.clear();
    passC.clear();
    Get.offAllNamed(Routes.login);
  }
}
