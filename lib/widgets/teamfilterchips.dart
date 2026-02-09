import 'package:f1_merchandise/modules/product/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';

class TeamFilterChips extends StatelessWidget {
  final ProductController controller;

  const TeamFilterChips({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _chip('All', null),
          _chip('Ferrari', 'Ferrari'),
          _chip('Red Bull', 'Red Bull'),
          _chip('Mercedes', 'Mercedes'),
          _chip('McLaren', 'McLaren'),
          _chip('Audi', 'Audi'),
          _chip('Williams', 'Williams'),
          _chip('Aston Martin', 'Aston Martin'),
        ],
      ),
    );
  }

  Widget _chip(String label, String? team) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(label),
        selected: controller.selectedTeam.value == team,
        onSelected: (_) => controller.filterByTeam(team as F1Team?),
      ),
    );
  }
}
