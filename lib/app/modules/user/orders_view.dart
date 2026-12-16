import 'package:flutter/material.dart';
import 'package:umkmku/app/data/dummy_data.dart';
import 'package:umkmku/app/widgets/list_row.dart';
import 'package:umkmku/app/widgets/segmented.dart';
import 'package:umkmku/app/widgets/status_badge.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({super.key});

  @override
  State<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<OrdersView> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final list = DummyData.userOrders
        .where((o) => tab == 0 ? o.status != 'Selesai' : o.status == 'Selesai')
        .toList();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Pesanan Saya',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        Segmented(
          options: const ['Diproses', 'Selesai'],
          selected: tab,
          onChanged: (v) => setState(() => tab = v),
        ),
        const SizedBox(height: 14),
        for (final o in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ListRow(
              title: o.title,
              subtitle: o.info,
              color: o.color,
              trailing: StatusBadge(o.status),
            ),
          ),
      ],
    );
  }
}
