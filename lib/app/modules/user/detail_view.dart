import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/data/models/product.dart';
import 'package:umkmku/app/modules/user/cart_controller.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/utils/format.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/status_badge.dart';

class DetailView extends StatefulWidget {
  const DetailView({super.key});

  @override
  State<DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  final Product p = Get.arguments as Product;
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(height: 300, color: p.color),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: IconButton.filled(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.ink,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(p.name,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                    ),
                    Text(rupiah(p.price),
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppColors.green)),
                  ],
                ),
                const SizedBox(height: 6),
                Text('Stok ${p.stock}',
                    style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      const CircleAvatar(radius: 22, backgroundColor: AppColors.green),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(p.seller,
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      ),
                      const StatusBadge('Terverifikasi'),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(p.desc, style: const TextStyle(fontSize: 14, height: 1.5)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Text('Jumlah',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 14),
                    IconButton.outlined(
                      onPressed: qty > 1 ? () => setState(() => qty--) : null,
                      icon: const Icon(Icons.remove),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text('$qty',
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                    ),
                    IconButton.outlined(
                      onPressed: qty < p.stock ? () => setState(() => qty++) : null,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: AppButton('Tambah ke keranjang', onTap: () {
                Get.find<CartController>().add(p, qty);
                Get.snackbar('Berhasil', '${p.name} masuk keranjang');
              }),
            ),
          ),
        ],
      ),
    );
  }
}
