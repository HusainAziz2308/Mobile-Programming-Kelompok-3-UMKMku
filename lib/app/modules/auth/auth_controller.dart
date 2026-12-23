import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/modules/user/cart_controller.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/services/auth_service.dart';

class AuthController extends GetxController {
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final regNameC = TextEditingController();
  final regEmailC = TextEditingController();
  final regPhoneC = TextEditingController();
  final regPassC = TextEditingController();

  final regRole = 0.obs; // 0 = Pembeli, 1 = Pemilik UMKM
  final loading = false.obs;

  AuthService get _auth => Get.find<AuthService>();

  Future<void> login() async {
    final email = emailC.text.trim().toLowerCase();
    if (email.isEmpty || passC.text.isEmpty) {
      Get.snackbar('Gagal', 'Email dan kata sandi wajib diisi');
      return;
    }
    await _run(() async {
      await _auth.login(email, passC.text);
      passC.clear();
      Get.offAllNamed(_auth.homeRoute);
    });
  }

  Future<void> register() async {
    final name = regNameC.text.trim();
    final email = regEmailC.text.trim().toLowerCase();
    if (name.isEmpty || email.isEmpty || regPassC.text.length < 8) {
      Get.snackbar('Gagal', 'Lengkapi data, kata sandi minimal 8 karakter');
      return;
    }
    await _run(() async {
      await _auth.register(
        name: name,
        email: email,
        phone: regPhoneC.text.trim(),
        password: regPassC.text,
        role: regRole.value == 1 ? 'seller' : 'user',
      );
      for (final c in [regNameC, regEmailC, regPhoneC, regPassC]) {
        c.clear();
      }
      Get.back();
      Get.snackbar('Berhasil', 'Akun dibuat, silakan masuk');
    });
  }

  Future<void> logout() async {
    await _auth.logout();
    Get.find<CartController>().clear();
    emailC.clear();
    passC.clear();
    Get.offAllNamed(Routes.login);
  }

  Future<void> _run(Future<void> Function() action) async {
    if (loading.value) return;
    loading.value = true;
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      Get.snackbar('Gagal', _message(e.code));
    } catch (e) {
      debugPrint('Auth error: $e');
      Get.snackbar('Gagal', 'Tidak dapat terhubung ke server, coba lagi');
    } finally {
      loading.value = false;
    }
  }

  String _message(String code) => switch (code) {
        'invalid-credential' ||
        'user-not-found' ||
        'wrong-password' =>
          'Email atau kata sandi salah',
        'email-already-in-use' => 'Email sudah terdaftar',
        'invalid-email' => 'Format email tidak valid',
        'weak-password' => 'Kata sandi terlalu lemah',
        'network-request-failed' => 'Periksa koneksi internet',
        'too-many-requests' => 'Terlalu banyak percobaan, coba nanti',
        _ => 'Terjadi kesalahan ($code)',
      };
}
