import 'package:f1_merchandise/modules/product/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';

class TeamFilterTabs extends StatelessWidget {
  TeamFilterTabs({super.key});

  final ProductController controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            _buildChip(
              label: 'All',
              isSelected: controller.selectedTeam.value == null,
              color: Colors.grey,
              onTap: () => controller.filterByTeam(null),
            ),
            const SizedBox(width: 12),
            _buildChip(
              label: 'Ferrari',
              isSelected: controller.selectedTeam.value == F1Team.ferrari,
              color: Colors.redAccent,
              onTap: () => controller.filterByTeam(F1Team.ferrari),
            ),

            const SizedBox(width: 12),
            _buildChip(
              label: 'Red Bull',
              isSelected: controller.selectedTeam.value == F1Team.redbull,
              color: Colors.blueAccent,
              onTap: () => controller.filterByTeam(F1Team.redbull),
            ),
            const SizedBox(width: 12),
            _buildChip(
              label: 'Mercedes',
              isSelected: controller.selectedTeam.value == F1Team.mercedes,
              color: Colors.tealAccent,
              onTap: () => controller.filterByTeam(F1Team.mercedes ),
            ),
            const SizedBox(width: 12),
            _buildChip(
              label: 'McLaren',
              isSelected: controller.selectedTeam.value == F1Team.mclaren,
              color: Colors.orange,
              onTap: () => controller.filterByTeam(F1Team.mclaren),
            ),

            const SizedBox(width: 12),
            _buildChip(
              label: 'Audi',
              isSelected: controller.selectedTeam.value == F1Team.audi,
              color: Colors.black,
              onTap: () => controller.filterByTeam(F1Team.audi),
            ),

            const SizedBox(width: 12),
            _buildChip(
              label: 'Williams',
              // ignore: unrelated_type_equality_checks
              isSelected: controller.selectedTeam.value == F1Team.williams,
              color: Colors.lightBlue,
              onTap: () => controller.filterByTeam(F1Team.williams),
            ),

            const SizedBox(width: 12),
            _buildChip(
              label: 'Aston Martin',
              isSelected: controller.selectedTeam.value == F1Team.astonmartin,
              color: Colors.green,
              onTap:
                  () => controller.filterByTeam(F1Team.astonmartin),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip({
    required String label,
    required bool isSelected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.9) : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color),
          boxShadow:
              isSelected
                  ? [
                    BoxShadow(
                      color: color.withOpacity(0.4),
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                  ]
                  : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
