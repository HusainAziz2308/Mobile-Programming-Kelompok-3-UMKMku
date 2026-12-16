import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/app_field.dart';

class AddProductView extends StatelessWidget {
  const AddProductView({super.key});

  void _todo() =>
      Get.snackbar('Foto produk', 'Kamera/galeri diisi di Pertemuan 12 (image_picker)');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Produk')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.green, width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Foto produk',
                    style: TextStyle(fontSize: 13, color: AppColors.muted)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: _todo,
                      style: FilledButton.styleFrom(
                          backgroundColor: AppColors.green, minimumSize: const Size(0, 44)),
                      icon: const Icon(Icons.photo_camera),
                      label: const Text('Kamera'),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: _todo,
                      style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.green, minimumSize: const Size(0, 44)),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Galeri'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const AppField(label: 'Nama produk', hint: 'Contoh: Keripik Tempe'),
          const SizedBox(height: 14),
          const AppField(label: 'Harga', hint: 'Rp', keyboardType: TextInputType.number),
          const SizedBox(height: 14),
          const AppField(
              label: 'Stok', hint: 'Jumlah tersedia', keyboardType: TextInputType.number),
          const SizedBox(height: 14),
          const AppField(label: 'Deskripsi', hint: 'Ceritakan produkmu', maxLines: 3),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: AppButton('Simpan produk', onTap: () {
            Get.back();
            Get.snackbar('Berhasil', 'Produk disimpan');
          }),
        ),
      ),
    );
  }
}
