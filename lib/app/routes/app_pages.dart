import 'package:f1_merchandise/modules/cart/cart_view.dart';
import 'package:f1_merchandise/modules/product/product_view.dart';
import 'package:f1_merchandise/modules/product_detail/productdetail_view.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';


class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.products,
      page: () => ProductView(),
    ),
    GetPage(
      name: AppRoutes.productDetail,
      page: () => ProductDetailView(),
    ),
    GetPage(
      name: AppRoutes.cart,
      page: () => CartView(),
    ),
  ];
}
