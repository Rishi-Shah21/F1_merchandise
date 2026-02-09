import 'package:f1_merchandise/controllers/product_controller.dart';
import 'package:f1_merchandise/widgets/cart_badge.dart';
import 'package:f1_merchandise/widgets/glasscart_sheet.dart';
import 'package:f1_merchandise/widgets/product_card.dart';
import 'package:f1_merchandise/widgets/team_badge.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductView extends StatelessWidget {
  ProductView({super.key});

  final ProductController controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Center(
          child: const Text(
            '🚦🏁 Welcome to  F1 🏎️💨',
            style: TextStyle(
              color: Colors.white,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          CartBadge(
            onTap: () {
              showModalBottomSheet(
                context: Get.context!,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const GlassCartSheet(),
              );
            },
          ),
        ],
      ),

      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 🔥 BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset('assets/f1_bg.png', fit: BoxFit.cover),
          ),

          // 🔥 DARK OVERLAY (for readability)
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.7)),
          ),

          // 🔥 CONTENT
          SafeArea(
            child: Column(
              children: [
                TeamFilterTabs(),
                Expanded(
                  child: Obx(
                    () => GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.68,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                          ),
                      itemCount: controller.filteredProducts.length,
                      itemBuilder: (_, index) {
                        return ProductCard(
                          product: controller.filteredProducts[index],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
