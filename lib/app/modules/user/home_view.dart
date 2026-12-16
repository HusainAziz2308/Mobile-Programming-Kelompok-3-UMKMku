import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/data/dummy_data.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/product_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Halo, Sari', style: TextStyle(fontSize: 13, color: AppColors.muted)),
                Text('UMKMKu', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              ],
            ),
            CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.green,
              child: Text('S', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const TextField(
          decoration: InputDecoration(
            hintText: 'Cari produk UMKM lokal',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.green,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Dari tetangga, untuk kamu',
                  style: TextStyle(color: Colors.white, fontSize: 12)),
              const SizedBox(height: 6),
              const Text('Belanja produk lokal Jombang',
                  style: TextStyle(
                      color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.honey,
                  foregroundColor: AppColors.ink,
                  minimumSize: const Size(0, 44),
                ),
                child: const Text('Lihat katalog',
                    style: TextStyle(fontWeight: FontWeight.w800)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final c in DummyData.categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: c == 'Semua',
                    showCheckmark: false,
                    selectedColor: AppColors.ink,
                    labelStyle: TextStyle(color: c == 'Semua' ? Colors.white : AppColors.ink),
                    onSelected: (_) {},
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.78,
          children: [
            for (final p in DummyData.products)
              ProductCard(p, onTap: () => Get.toNamed(Routes.detail, arguments: p)),
          ],
        ),
      ],
    );
  }
}
