import 'package:f1_merchandise/controllers/cart_controller.dart';
import 'package:f1_merchandise/controllers/product_controller.dart';
import 'package:get/get.dart';


class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductController());
    Get.put(CartController());
  }
}
