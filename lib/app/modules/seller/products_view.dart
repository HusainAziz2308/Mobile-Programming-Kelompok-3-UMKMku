import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/data/dummy_data.dart';
import 'package:umkmku/app/data/new_products.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/utils/format.dart';
import 'package:umkmku/app/widgets/list_row.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.green,
        foregroundColor: Colors.white,
        tooltip: 'Tambah produk',
        onPressed: () => Get.toNamed(Routes.addProduct),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Produk Saya',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 14),
          const TextField(
            decoration: InputDecoration(
              hintText: 'Cari produk',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 14),
          Obx(() => Column(
                children: [
                  for (final p in newProducts)
                    Card(
                      color: Colors.white,
                      child: ListTile(
                        leading: Image.memory(p.photo,
                            width: 52, height: 52, fit: BoxFit.cover),
                        title: Text(p.name),
                        subtitle: Text('Stok ${p.stock} | ${rupiah(p.price)}'),
                      ),
                    ),
                ],
              )),
          for (final p in DummyData.products)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ListRow(
                title: p.name,
                subtitle: 'Stok ${p.stock} | ${rupiah(p.price)}',
                color: p.color,
                trailing: TextButton(onPressed: () {}, child: const Text('Edit')),
              ),
            ),
        ],
      ),
    );
  }
}
