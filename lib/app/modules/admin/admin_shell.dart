import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/modules/admin/admin_dashboard_view.dart';
import 'package:umkmku/app/modules/admin/admin_products_view.dart';
import 'package:umkmku/app/modules/admin/admin_reports_view.dart';
import 'package:umkmku/app/modules/admin/admin_users_view.dart';
import 'package:umkmku/app/modules/auth/auth_controller.dart';
import 'package:umkmku/app/theme/app_theme.dart';

/// Panel admin dengan sidebar. Dirancang untuk layar lebar (web/tablet).
/// Jalankan dengan: flutter run -d chrome
class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _index = 0;
  static const _menus = ['Dashboard', 'Pengguna', 'Produk', 'Laporan'];
  static const _pages = <Widget>[
    AdminDashboardView(),
    AdminUsersView(),
    AdminProductsView(),
    AdminReportsView(),
  ];

  Widget _item(String label, bool on, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Container(
            height: 44,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: on ? AppColors.green : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(label,
                style: TextStyle(
                  color: on ? Colors.white : const Color(0xFFD8E6DD),
                  fontWeight: on ? FontWeight.w800 : FontWeight.w400,
                )),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 230,
            color: AppColors.sidebar,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(14, 8, 14, 20),
                  child: Text('UMKMKu Admin',
                      style: TextStyle(
                          color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                ),
                for (var i = 0; i < _menus.length; i++)
                  _item(_menus[i], i == _index, () => setState(() => _index = i)),
                const Spacer(),
                _item('Keluar', false, () => Get.find<AuthController>().logout()),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: _pages[_index],
            ),
          ),
        ],
      ),
    );
  }
}
