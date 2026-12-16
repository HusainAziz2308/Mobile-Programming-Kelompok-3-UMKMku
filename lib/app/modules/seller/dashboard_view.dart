import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/data/dummy_data.dart';
import 'package:umkmku/app/routes/app_routes.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/app_button.dart';
import 'package:umkmku/app/widgets/list_row.dart';
import 'package:umkmku/app/widgets/status_badge.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Dashboard Penjual',
            style: TextStyle(fontSize: 13, color: AppColors.muted)),
        const Text('Toko Berkah Rasa',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: AppColors.green, borderRadius: BorderRadius.circular(16)),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pendapatan hari ini',
                        style: TextStyle(color: Colors.white, fontSize: 12)),
                    SizedBox(height: 4),
                    Text('Rp 1.250.000',
                        style: TextStyle(
                            color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pesanan baru',
                        style: TextStyle(color: AppColors.muted, fontSize: 12)),
                    SizedBox(height: 4),
                    Text('12', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        AppButton('Tambah produk dan foto',
            outlined: true, onTap: () => Get.toNamed(Routes.addProduct)),
        const SizedBox(height: 20),
        const Text('Pesanan masuk',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        for (final o in DummyData.incomingOrders)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ListRow(
              title: o.title,
              subtitle: o.info,
              color: o.color,
              trailing: o.status == 'Diproses'
                  ? FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                          backgroundColor: AppColors.green, minimumSize: const Size(0, 44)),
                      child: const Text('Proses'),
                    )
                  : StatusBadge(o.status),
            ),
          ),
      ],
    );
  }
}
