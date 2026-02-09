import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartBadge extends StatelessWidget {
  final VoidCallback onTap;

  const CartBadge({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GetX<CartController>(
      builder:
          (c) => Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: onTap,
              ),
              if (c.totalQty > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: AnimatedScale(
                    scale: 1.1,
                    duration: const Duration(milliseconds: 300),
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: const Color.fromARGB(255, 75, 204, 233),
                      child: Text(
                        '${c.totalQty}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
    );
  }
}
