import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/modules/user/cart_controller.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/utils/format.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/list_row.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<CartController>();
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Keranjang',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          ),
        ),
        Expanded(
          child: Obx(() {
            if (c.items.isEmpty) {
              return const Center(child: Text('Keranjang masih kosong'));
            }
            return ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                for (final it in c.items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ListRow(
                      title: it.product.name,
                      subtitle: rupiah(it.product.price),
                      color: it.product.color,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              if (it.qty.value > 1) {
                                it.qty.value--;
                              } else {
                                c.remove(it);
                              }
                            },
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Obx(() => Text('${it.qty.value}',
                              style: const TextStyle(fontWeight: FontWeight.w800))),
                          IconButton(
                            onPressed: () => it.qty.value++,
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            );
          }),
        ),
        Obx(() => Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total belanja'),
                      Text(rupiah(c.total),
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    'Lanjut ke pembayaran',
                    onTap: c.items.isEmpty ? null : () => Get.toNamed(Routes.checkout),
                  ),
                ],
              ),
            )),
      ],
    );
  }
}
