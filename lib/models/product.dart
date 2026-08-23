class Product {
  final int id;
  final String name;
  final String brand;
  final String category;
  final String emoji;
  final String description;
  final int calories;
  final int protein;
  final int carbs;
  final int sugar;
  final int fat;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.emoji,
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.sugar,
    required this.fat,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    brand: json['brand'],
    category: json['category'],
    emoji: json['emoji'],
    description: json['description'],
    calories: json['calories'],
    protein: json['protein'],
    carbs: json['carbs'],
    sugar: json['sugar'],
    fat: json['fat'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'brand': brand,
    'category': category,
    'emoji': emoji,
    'description': description,
    'calories': calories,
    'protein': protein,
    'carbs': carbs,
    'sugar': sugar,
    'fat': fat,
  };
}
