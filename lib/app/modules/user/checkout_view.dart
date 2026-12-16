import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/modules/user/cart_controller.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/utils/format.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/segmented.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  final cart = Get.find<CartController>();
  static const ongkir = 12000;
  int pay = 0;

  Widget _row(String a, String b, {bool bold = false}) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(a),
          Text(b,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: bold ? AppColors.green : AppColors.ink,
              )),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration:
                BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Alamat pengiriman',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                const Text('Sari, 08xxxxxxxxxx\nJl. Contoh No. 12, Jombang',
                    style: TextStyle(height: 1.5)),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  // TODO Pertemuan 12: ambil lokasi dengan paket geolocator
                  onPressed: () => Get.snackbar('Lokasi', 'Fitur lokasi diisi di Pertemuan 12'),
                  icon: const Icon(Icons.my_location),
                  label: const Text('Gunakan lokasi saya'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Text('Metode pembayaran',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Segmented(
            options: const ['Transfer', 'Bayar di tempat'],
            selected: pay,
            onChanged: (v) => setState(() => pay = v),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration:
                BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                _row('Subtotal', rupiah(cart.total)),
                const SizedBox(height: 8),
                _row('Ongkos kirim', rupiah(ongkir)),
                const Divider(height: 24),
                _row('Total', rupiah(cart.total + ongkir), bold: true),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: AppButton('Buat pesanan', onTap: () {
            cart.clear();
            Get.offAllNamed(Routes.user);
            Get.snackbar('Berhasil', 'Pesanan dibuat');
          }),
        ),
      ),
    );
  }
}
