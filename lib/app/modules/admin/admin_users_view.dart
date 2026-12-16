import 'package:flutter/material.dart';
import 'package:umkmku/app/modules/admin/admin_widgets.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/status_badge.dart';

class AdminUsersView extends StatelessWidget {
  const AdminUsersView({super.key});

  static const _data = [
    ['Sari Wulandari', 'Pembeli', 'Aktif'],
    ['Toko Berkah Rasa', 'Pemilik UMKM', 'Aktif'],
    ['Budi Santoso', 'Pembeli', 'Aktif'],
    ['Kriya Rotan Yani', 'Pemilik UMKM', 'Menunggu'],
    ['Dewi Lestari', 'Pembeli', 'Nonaktif'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AdminTitle('Kelola Pengguna'),
        const SizedBox(height: 18),
        AdminTable(
          heads: const ['Nama', 'Peran', 'Status', 'Aksi'],
          rows: [
            for (final u in _data)
              [
                Text(u[0], style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(u[1], style: const TextStyle(color: AppColors.muted)),
                StatusBadge(u[2]),
                u[2] == 'Aktif'
                    ? const AdminButton('Nonaktifkan', color: AppColors.danger)
                    : const AdminButton('Aktifkan'),
              ],
          ],
        ),
      ],
    );
  }
}
