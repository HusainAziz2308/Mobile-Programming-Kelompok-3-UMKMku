import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:umkmku/app/data/new_products.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/app_field.dart';

class AddProductView extends StatefulWidget {
  const AddProductView({super.key});

  @override
  State<AddProductView> createState() => _AddProductViewState();
}

class _AddProductViewState extends State<AddProductView> {
  final nameC = TextEditingController();
  final priceC = TextEditingController();
  final stockC = TextEditingController();
  Uint8List? photo;

  Future<void> _pick(ImageSource source) async {
    try {
      final file = await ImagePicker()
          .pickImage(source: source, maxWidth: 1024, imageQuality: 80);
      if (file == null) return; // pengguna batal
      final bytes = await file.readAsBytes();
      if (mounted) setState(() => photo = bytes);
    } on PlatformException catch (e) {
      Get.snackbar(
        'Foto produk',
        e.code.contains('access_denied')
            ? 'Izin ditolak. Aktifkan izin kamera/galeri di pengaturan.'
            : 'Tidak bisa membuka kamera/galeri',
      );
    } catch (e) {
      debugPrint('Foto error: $e');
      Get.snackbar('Foto produk', 'Gagal mengambil foto');
    }
  }

  void _save() {
    final name = nameC.text.trim();
    final price = int.tryParse(priceC.text.trim());
    final stock = int.tryParse(stockC.text.trim());
    if (photo == null || name.isEmpty || price == null || stock == null) {
      Get.snackbar('Belum lengkap', 'Isi foto, nama, harga, dan stok (angka saja)');
      return;
    }
    newProducts.add(NewProduct(name, price, stock, photo!));
    Get.back();
    Get.snackbar('Berhasil', 'Produk disimpan');
  }

  @override
  void dispose() {
    nameC.dispose();
    priceC.dispose();
    stockC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Produk')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.green, width: 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (photo == null)
                  const Text('Foto produk',
                      style: TextStyle(fontSize: 13, color: AppColors.muted))
                else
                  Image.memory(photo!, height: 120, fit: BoxFit.contain),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _pick(ImageSource.camera),
                      style: FilledButton.styleFrom(
                          backgroundColor: AppColors.green, minimumSize: const Size(0, 44)),
                      icon: const Icon(Icons.photo_camera),
                      label: const Text('Kamera'),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: () => _pick(ImageSource.gallery),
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
          AppField(controller: nameC, label: 'Nama produk', hint: 'Contoh: Keripik Tempe'),
          const SizedBox(height: 14),
          AppField(controller: priceC, label: 'Harga', hint: 'Rp', keyboardType: TextInputType.number),
          const SizedBox(height: 14),
          AppField(
              controller: stockC, label: 'Stok', hint: 'Jumlah tersedia', keyboardType: TextInputType.number),
          const SizedBox(height: 14),
          const AppField(label: 'Deskripsi', hint: 'Ceritakan produkmu', maxLines: 3),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: AppButton('Simpan produk', onTap: _save),
        ),
      ),
    );
  }
}
