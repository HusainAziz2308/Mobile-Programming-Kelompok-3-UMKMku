import 'package:get/get.dart';
import 'package:umkmku/app/data/models/product.dart';

class CartItem {
  final Product product;
  final RxInt qty;
  CartItem(this.product, int q) : qty = q.obs;
}

class CartController extends GetxController {
  final items = <CartItem>[].obs;

  void add(Product p, int q) {
    final i = items.indexWhere((e) => e.product.id == p.id);
    if (i >= 0) {
      items[i].qty.value += q;
    } else {
      items.add(CartItem(p, q));
    }
  }

  void remove(CartItem item) => items.remove(item);

  int get total =>
      items.fold(0, (sum, e) => sum + e.product.price * e.qty.value);

  void clear() => items.clear();
}
