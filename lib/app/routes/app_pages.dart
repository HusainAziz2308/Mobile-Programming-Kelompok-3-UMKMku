import 'package:get/get.dart';
import 'package:umkmku/app/modules/admin/admin_shell.dart';
import 'package:umkmku/app/modules/auth/login_view.dart';
import 'package:umkmku/app/modules/auth/register_view.dart';
import 'package:umkmku/app/modules/seller/add_product_view.dart';
import 'package:umkmku/app/modules/seller/seller_shell.dart';
import 'package:umkmku/app/modules/user/checkout_view.dart';
import 'package:umkmku/app/modules/user/detail_view.dart';
import 'package:umkmku/app/modules/user/user_shell.dart';
import 'package:umkmku/app/routes/app_routes.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(name: Routes.login, page: () => const LoginView()),
    GetPage(name: Routes.register, page: () => const RegisterView()),
    GetPage(name: Routes.user, page: () => const UserShell()),
    GetPage(name: Routes.detail, page: () => const DetailView()),
    GetPage(name: Routes.checkout, page: () => const CheckoutView()),
    GetPage(name: Routes.seller, page: () => const SellerShell()),
    GetPage(name: Routes.addProduct, page: () => const AddProductView()),
    GetPage(name: Routes.admin, page: () => const AdminShell()),
  ];
}
