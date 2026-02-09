import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class GlassCartSheet extends StatelessWidget {
  const GlassCartSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();

    return AnimatedBuilder(
      animation: ModalRoute.of(context)!.animation!,
      builder: (context, child) {
        final animationValue = ModalRoute.of(context)!.animation!.value;

        return ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 18 * animationValue,
              sigmaY: 18 * animationValue,
            ),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.45 * animationValue),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                border: Border.all(
                  color: Colors.white.withOpacity(0.15 * animationValue),
                ),
              ),
              child: child,
            ),
          ),
        );
      },
      child: _CartContent(cart: cart),
    );
  }
}

class _CartContent extends StatelessWidget {
  final CartController cart;

  const _CartContent({required this.cart});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),

        // Drag handle
        Container(
          height: 5,
          width: 50,
          decoration: BoxDecoration(
            color: Colors.white30,
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        const SizedBox(height: 16),

        const Text(
          'Your Cart',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        Expanded(
          child: Obx(
            () =>
                cart.items.isEmpty
                    ? const Center(
                      child: Text(
                        'Cart is empty',
                        style: TextStyle(color: Colors.white70),
                      ),
                    )
                    : ListView.builder(
                      itemCount: cart.items.length,
                      itemBuilder: (_, index) {
                        final item = cart.items[index];
                        return ListTile(
                          leading: Image.asset(item.product.image, width: 48),
                          title: Text(
                            item.product.name,
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            '₹${item.product.price}',
                            style: const TextStyle(color: Colors.white70),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _qtyBtn(
                                icon: Icons.remove,
                                onTap: () => cart.decrement(item),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Text(
                                  '${item.qty}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              _qtyBtn(
                                icon: Icons.add,
                                onTap: () => cart.increment(item),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
          ),
        ),

        Obx(
          () => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    Text(
                      '₹${cart.total.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.15),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Checkout'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _qtyBtn({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white38),
        ),
        child: Icon(icon, size: 16, color: Colors.white),
      ),
    );
  }
}
