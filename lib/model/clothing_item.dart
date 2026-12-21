class ClothingItem {
  String id;
  final String name;
  final String category;
  final String color;
  final String brand;
  final String imagePath;

  ClothingItem({
    required this.id,
    required this.name,
    required this.category,
    required this.color,
    required this.brand,
    required this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'color': color,
      'brand': brand,
      'imagePath': imagePath,
    };
  }

  factory ClothingItem.fromMap(Map<String, dynamic> map) {
    return ClothingItem(
      id: map['id'] as String,
      name: map['name'] as String,
      category: map['category'] as String,
      color: map['color'] as String,
      brand: map['brand'] as String,
      imagePath: map['imagePath'] as String,
    );
  }
}