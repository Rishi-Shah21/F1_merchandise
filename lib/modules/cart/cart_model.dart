import 'package:f1_merchandise/modules/product/product_model.dart';


class CartItem {
  final ProductModel product;
  int qty;

  CartItem({required this.product, this.qty = 1});
}
