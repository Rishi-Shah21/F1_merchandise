import 'package:f1_merchandise/modules/product/product_model.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  final products =
      <ProductModel>[
        ProductModel(
          id: 1,
          name: 'Ferrari Cap',
          team: F1Team.ferrari,
          price: 1999,
          image: 'assets/ferrari.jpg',
        ),
        ProductModel(
          id: 2,
          name: 'Ferrari Tee',
          team: F1Team.ferrari,
          price: 2499,
          image: 'assets/ferrari_tee.webp',
        ),
        ProductModel(
          id: 3,
          name: 'Mercedes Jacket',
          team: F1Team.mercedes,
          price: 3999,
          image: 'assets/mercedes.png',
        ),
        ProductModel(
          id: 4,
          name: 'Ferrari Merchandise',
          team: F1Team.ferrari,
          price: 3999,
          image: 'assets/ferrari_mer.webp',
        ),
        ProductModel(
          id: 5,
          name: 'Mercedes cap',
          team: F1Team.mercedes,
          price: 3999,
          image: 'assets/mer_cap.jpg',
        ),
        ProductModel(
          id: 6,
          name: 'Mercedes Jacket',
          team: F1Team.mercedes,
          price: 3999,
          image: 'assets/merc_mer.jpg',
        ),
        ProductModel(
          id: 7,
          name: 'Red Bull Tee',
          team: F1Team.redbull,
          price: 3999,
          image: 'assets/rb_tee.jpg',
        ),
        ProductModel(
          id: 8,
          name: 'Red Bull Cap',
          team: F1Team.redbull,
          price: 3999,
          image: 'assets/red_mer.webp',
        ),
        ProductModel(
          id: 9,
          name: 'Red Bull Jacket',
          team: F1Team.redbull,
          price: 3999,
          image: 'assets/redbull.png',
        ),
        ProductModel(
          id: 10,
          name: 'McLaren Tee',
          team: F1Team.mclaren,
          price: 3999,
          image: 'assets/mc_tees.webp',
        ),
        ProductModel(
          id: 11,
          name: 'McLaren Cap',
          team: F1Team.mclaren,
          price: 3999,
          image: 'assets/mc_cap.jpg',
        ),

        ProductModel(
          id: 12,
          name: 'McLaren Merchandise',
          team: F1Team.mclaren,
          price: 3999,
          image: 'assets/mc_mer.webp',
        ),
        ProductModel(
          id: 13,
          name: 'Aston Martin Tee',
          team: F1Team.astonmartin,
          price: 3999,
          image: 'assets/ast_tees.webp',
        ),
        ProductModel(
          id: 14,
          name: 'Aston Martin Cap',
          team: F1Team.astonmartin,
          price: 3999,
          image: 'assets/ast_cap.jpg',
        ),
        ProductModel(
          id: 15,
          name: 'Aston Martin Merchandise',
          team: F1Team.astonmartin,
          price: 3999,
          image: 'assets/ast_mer.webp',
        ),
        ProductModel(
          id: 16,
          name: 'Audi Tee',
          team: F1Team.audi,
          price: 3999,
          image: 'assets/audi_tees.jpg',
        ),
        ProductModel(
          id: 17,
          name: 'Audi Cap',
          team: F1Team.audi,
          price: 3999,
          image: 'assets/audi_cap.jpg',
        ),
        ProductModel(
          id: 18,
          name: 'Audi Merchandise',
          team: F1Team.audi,
          price: 3999,
          image: 'assets/audi_mer.jpg',
        ),
        ProductModel(
          id: 19,
          name: 'Williams Tee',
          team: F1Team.williams,
          price: 3999,
          image: 'assets/williams_tees.webp',
        ),
        ProductModel(
          id: 20,
          name: 'Williams Cap',
          team: F1Team.williams,
          price: 3999,
          image: 'assets/will_cap.jpg',
        ),
        ProductModel(
          id: 21,
          name: 'Williams Merchandise',
          team: F1Team.williams,
          price: 3999,
          image: 'assets/wil_mer.jpg',
        ),
        ProductModel(
          id: 22,
          name: 'Mercedes tee',
          team: F1Team.mercedes,
          price: 3999,
          image: 'assets/mer_tees.webp',
        ),
      ].obs;

  final selectedTeam = Rx<F1Team?>(null);

  List<ProductModel> get filteredProducts {
    if (selectedTeam.value == null) return products;
    return products.where((p) => p.team == selectedTeam.value).toList();
  }

  void filterByTeam(F1Team? team) {
    selectedTeam.value = team;
  }
}
