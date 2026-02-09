enum F1Team {
  ferrari,
  redbull,
  mercedes,
  mclaren,
  audi,
  williams,
  astonmartin,
}

class ProductModel {
  final int id;
  final String name;
  final F1Team team;
  final double price;
  final String image; // ✅ NEW

  ProductModel({
    required this.id,
    required this.name,
    required this.team,
    required this.price,
    required this.image,
  });
}
