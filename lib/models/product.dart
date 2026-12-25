class Product {
  final String id;
  final String name;
  final String brand;
  final String category;
  final String emoji, serving;
  final String image;
  final String description;
  final num? calories;
  final num? protein;
  final num? carbs;
  final num? sugar;
  final num? fat;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.emoji,
    this.image = '',
    this.serving = '100 g',
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.sugar,
    required this.fat,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'].toString(),
    serving: json['serving'] ?? '100 g',
    name: json['name'],
    brand: json['brand'],
    category: json['category'],
    emoji: json['emoji'] ?? '🍽️',
    image: json['image'] ?? '',
    description: json['description'] ?? '',
    calories: json['calories'],
    protein: json['protein'],
    carbs: json['carbs'],
    sugar: json['sugar'],
    fat: json['fat'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'serving': serving,
    'name': name,
    'brand': brand,
    'category': category,
    'emoji': emoji,
    'image': image,
    'description': description,
    'calories': calories,
    'protein': protein,
    'carbs': carbs,
    'sugar': sugar,
    'fat': fat,
  };
}
