import 'package:f1_merchandise/modules/cart/cart_model.dart';
import 'package:f1_merchandise/modules/product/product_model.dart';
import 'package:f1_merchandise/utils/app_toast.dart';
import 'package:f1_merchandise/utils/team_colors.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final items = <CartItem>[].obs;

  int get totalQty => items.fold(0, (s, e) => s + e.qty);

  void addItem(ProductModel product) {
    final index = items.indexWhere((e) => e.product.id == product.id);
    if (index == -1) {
      items.add(CartItem(product: product));
    } else {
      items[index].qty++;
      items.refresh();
    }

    AppToast.show(
    '${product.name} added to cart',
    color: TeamColors.fromTeam(product.team),
  );
  }

  void increment(CartItem item) {
    item.qty++;
    items.refresh();
  }

  void decrement(CartItem item) {
    if (item.qty > 1) {
      item.qty--;
    } else {
      items.remove(item);
    }
    items.refresh();
  }

  double get total => items.fold(0, (s, e) => s + e.product.price * e.qty);
}
