import 'package:flutter/material.dart';
import 'package:umkmku/app/modules/admin/admin_widgets.dart';
import 'package:umkmku/app/theme/app_theme.dart';

class AdminDashboardView extends StatelessWidget {
  const AdminDashboardView({super.key});

  List<Widget> _row(String name, String cat) => [
        Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(cat, style: const TextStyle(color: AppColors.muted)),
        Row(
          children: const [
            AdminButton('Setujui', filled: true),
            SizedBox(width: 8),
            AdminButton('Tolak', color: AppColors.danger),
          ],
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AdminTitle('Ringkasan Platform'),
        const SizedBox(height: 18),
        Row(
          children: const [
            AdminStat('Total pengguna', '1.284'),
            SizedBox(width: 14),
            AdminStat('Penjual UMKM', '96'),
            SizedBox(width: 14),
            AdminStat('Produk aktif', '742'),
            SizedBox(width: 14),
            AdminStat('Pesanan bulan ini', '538'),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: AdminTable(
                heads: const ['Verifikasi penjual baru', 'Kategori', ''],
                actionWidth: 190,
                rows: [
                  _row('Warung Kopi Lereng', 'Minuman'),
                  _row('Kriya Rotan Mbak Yani', 'Kerajinan'),
                  _row('Sambal Bu Rini', 'Makanan'),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pesanan 6 bulan terakhir',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                    SizedBox(height: 16),
                    AdminBars([0.4, 0.55, 0.48, 0.7, 0.85, 1.0]),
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
