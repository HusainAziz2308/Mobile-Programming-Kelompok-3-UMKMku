import 'package:flutter/material.dart';
import 'package:umkmku/app/modules/seller/dashboard_view.dart';
import 'package:umkmku/app/modules/seller/products_view.dart';
import 'package:umkmku/app/modules/seller/seller_orders_view.dart';
import 'package:umkmku/app/modules/seller/store_profile_view.dart';
import 'package:umkmku/app/widgets/bottom_shell.dart';

class SellerShell extends StatelessWidget {
  const SellerShell({super.key});

  @override
  Widget build(BuildContext context) {
    return const BottomShell(
      pages: [DashboardView(), ProductsView(), SellerOrdersView(), StoreProfileView()],
      items: [
        NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Ringkasan'),
        NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2),
            label: 'Produk'),
        NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Pesanan'),
        NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Toko'),
      ],
    );
  }
}
