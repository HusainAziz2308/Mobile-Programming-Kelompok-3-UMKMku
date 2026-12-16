import 'package:flutter/material.dart';
import 'package:umkmku/app/modules/admin/admin_widgets.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/status_badge.dart';

class AdminProductsView extends StatelessWidget {
  const AdminProductsView({super.key});

  static const _data = [
    ['Keripik Tempe Renyah', 'Berkah Rasa', 'Tayang'],
    ['Batik Tulis Jombang', 'Batik Mbak Ayu', 'Tayang'],
    ['Madu Hutan Asli', 'Madu Lereng', 'Dilaporkan'],
    ['Sambal Bu Rini', 'Sambal Rini', 'Menunggu'],
    ['Tas Anyaman Bambu', 'Kriya Rotan Yani', 'Tayang'],
  ];

  Widget _action(String status) {
    switch (status) {
      case 'Dilaporkan':
        return const AdminButton('Hapus', color: AppColors.danger);
      case 'Menunggu':
        return const AdminButton('Setujui');
      default:
        return const AdminButton('Tinjau');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AdminTitle('Moderasi Produk'),
        const SizedBox(height: 18),
        AdminTable(
          heads: const ['Produk', 'Penjual', 'Status', 'Aksi'],
          rows: [
            for (final p in _data)
              [
                Text(p[0], style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(p[1], style: const TextStyle(color: AppColors.muted)),
                StatusBadge(p[2]),
                _action(p[2]),
              ],
          ],
        ),
      ],
    );
  }
}
