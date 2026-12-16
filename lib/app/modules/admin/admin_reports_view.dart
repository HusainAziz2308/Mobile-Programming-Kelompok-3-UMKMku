import 'package:flutter/material.dart';
import 'package:umkmku/app/modules/admin/admin_widgets.dart';
import 'package:umkmku/app/theme/app_theme.dart';

class AdminReportsView extends StatelessWidget {
  const AdminReportsView({super.key});

  static const _top = [
    ['Toko Berkah Rasa', 'Rp 6,1 juta'],
    ['Batik Mbak Ayu', 'Rp 5,4 juta'],
    ['Madu Lereng', 'Rp 3,9 juta'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AdminTitle('Laporan Penjualan'),
        const SizedBox(height: 18),
        const Row(
          children: [
            AdminStat('Total transaksi', 'Rp 48,2 juta'),
            SizedBox(width: 14),
            AdminStat('Pesanan selesai', '412'),
            SizedBox(width: 14),
            AdminStat('Rata-rata nilai pesanan', 'Rp 89.000'),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Transaksi per bulan',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                    SizedBox(height: 16),
                    AdminBars([0.35, 0.5, 0.45, 0.65, 0.8, 1.0]),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Penjual terlaris',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                    for (final t in _top) ...[
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(t[0], style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(t[1],
                              style: const TextStyle(
                                  fontWeight: FontWeight.w800, color: AppColors.green)),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
