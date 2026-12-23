import 'dart:typed_data';

import 'package:get/get.dart';

/// Produk tambahan penjual. Sementara di memori, hilang saat aplikasi ditutup.
class NewProduct {
  final String name;
  final int price, stock;
  final Uint8List photo;
  NewProduct(this.name, this.price, this.stock, this.photo);
}

final newProducts = <NewProduct>[].obs;
