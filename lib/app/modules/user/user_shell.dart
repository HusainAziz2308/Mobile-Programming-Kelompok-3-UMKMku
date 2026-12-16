import 'package:flutter/material.dart';
import 'package:umkmku/app/modules/user/cart_view.dart';
import 'package:umkmku/app/modules/user/home_view.dart';
import 'package:umkmku/app/modules/user/orders_view.dart';
import 'package:umkmku/app/modules/user/profile_view.dart';
import 'package:umkmku/app/widgets/bottom_shell.dart';

class UserShell extends StatelessWidget {
  const UserShell({super.key});

  @override
  Widget build(BuildContext context) {
    return const BottomShell(
      pages: [HomeView(), CartView(), OrdersView(), ProfileView()],
      items: [
        NavigationDestination(
            icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
        NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart),
            label: 'Keranjang'),
        NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Pesanan'),
        NavigationDestination(
            icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
      ],
    );
  }
}
