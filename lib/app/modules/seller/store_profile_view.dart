import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/modules/auth/auth_controller.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/app_field.dart';

class StoreProfileView extends StatelessWidget {
  const StoreProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          height: 110,
          decoration: BoxDecoration(
              color: const Color(0xFF8FB59E), borderRadius: BorderRadius.circular(16)),
        ),
        const SizedBox(height: 12),
        const Text('Toko Berkah Rasa',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        const AppField(label: 'Nama toko', hint: 'Toko Berkah Rasa'),
        const SizedBox(height: 14),
        const AppField(label: 'Alamat toko', hint: 'Jl. Contoh No. 5, Jombang'),
        const SizedBox(height: 14),
        const AppField(label: 'Jam buka', hint: '08.00 - 17.00'),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          // TODO Pertemuan 12: ambil koordinat toko dengan geolocator
          onPressed: () => Get.snackbar('Lokasi', 'Fitur lokasi diisi di Pertemuan 12'),
          icon: const Icon(Icons.place_outlined),
          label: const Text('Tandai lokasi toko'),
        ),
        const SizedBox(height: 14),
        AppButton('Simpan perubahan', onTap: () => Get.snackbar('Berhasil', 'Profil toko disimpan')),
        const SizedBox(height: 10),
        TextButton(
          onPressed: () => Get.find<AuthController>().logout(),
          child: const Text('Keluar',
              style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w800)),
        ),
      ],
    );
  }
}
