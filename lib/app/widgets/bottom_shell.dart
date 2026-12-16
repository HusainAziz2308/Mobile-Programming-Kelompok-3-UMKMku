import 'package:flutter/material.dart';
import 'package:umkmku/app/theme/app_theme.dart';

/// Kerangka halaman dengan bottom navigation (dipakai User dan Pemilik UMKM).
class BottomShell extends StatefulWidget {
  final List<Widget> pages;
  final List<NavigationDestination> items;

  const BottomShell({super.key, required this.pages, required this.items});

  @override
  State<BottomShell> createState() => _BottomShellState();
}

class _BottomShellState extends State<BottomShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _index, children: widget.pages),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: AppColors.greenSoft,
        selectedIndex: _index,
        onDestinationSelected: (v) => setState(() => _index = v),
        destinations: widget.items,
      ),
    );
  }
}
