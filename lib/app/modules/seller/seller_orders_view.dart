import 'package:flutter/material.dart';
import 'package:umkmku/app/data/dummy_data.dart';
import 'package:umkmku/app/theme/app_theme.dart';
import 'package:umkmku/app/widgets/list_row.dart';
import 'package:umkmku/app/widgets/status_badge.dart';

class SellerOrdersView extends StatelessWidget {
  const SellerOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('Pesanan Masuk',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 14),
        for (final o in DummyData.incomingOrders)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ListRow(
              title: o.title,
              subtitle: o.info,
              color: o.color,
              trailing: o.status == 'Diproses'
                  ? FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                          backgroundColor: AppColors.green, minimumSize: const Size(0, 44)),
                      child: const Text('Proses'),
                    )
                  : StatusBadge(o.status),
            ),
          ),
      ],
    );
  }
}
