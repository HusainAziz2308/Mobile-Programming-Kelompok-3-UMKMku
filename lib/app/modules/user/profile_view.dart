import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:umkmku/app/modules/auth/auth_controller.dart';
import 'package:umkmku/app/theme/app_theme.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const Center(
          child: CircleAvatar(
            radius: 44,
            backgroundColor: AppColors.green,
            child: Text('S',
                style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800)),
          ),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text('Sari Wulandari',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        ),
        const Center(
          child: Text('sari@email.com',
              style: TextStyle(fontSize: 13, color: AppColors.muted)),
        ),
        const SizedBox(height: 24),
        Container(
          decoration:
              BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Column(
            children: [
              const ListTile(title: Text('Edit profil'), trailing: Icon(Icons.chevron_right)),
              const Divider(height: 1),
              const ListTile(
                  title: Text('Alamat tersimpan'), trailing: Icon(Icons.chevron_right)),
              const Divider(height: 1),
              const ListTile(title: Text('Bantuan'), trailing: Icon(Icons.chevron_right)),
              const Divider(height: 1),
              ListTile(
                title: const Text('Keluar',
                    style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.w800)),
                onTap: () => Get.find<AuthController>().logout(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
