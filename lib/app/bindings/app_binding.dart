import 'package:get/get.dart';
import 'package:umkmku/app/modules/auth/auth_controller.dart';
import 'package:umkmku/app/modules/user/cart_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
    Get.put(CartController(), permanent: true);
  }
}
