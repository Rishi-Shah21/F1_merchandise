import 'package:f1_merchandise/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CartView extends StatelessWidget {
  CartView({super.key});

  final cart = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Obx(
        () => cart.items.isEmpty
            ? const Center(child: Text('Cart is empty'))
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: cart.items.length,
                      itemBuilder: (_, i) {
                        final item = cart.items[i];
                        return ListTile(
                          title: Text(item.product.name),
                          subtitle:
                              Text('₹${item.product.price} x ${item.qty}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () => cart.decrement(item),
                              ),
                              Text('${item.qty}'),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () => cart.increment(item),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Total: ₹${cart.total}',
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
