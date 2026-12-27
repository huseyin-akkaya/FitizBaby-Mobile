import 'label_review.dart';

class Product {
  final List<String> ingredients;
  final LabelReview? review;
  final bool userProvided;
  final String source;
  final String id;
  final String name;
  final String brand;
  final String category;
  final String family;
  final String emoji, serving;
  final String image;
  final String description;
  final num? calories;
  final num? protein;
  final num? carbs;
  final num? sugar;
  final num? fat;
  final num? saturatedFat;
  final num? salt;
  final num? fiber;
  final num? transFat;
  final String nutritionNote;
  final String nutritionSource;

  const Product({
    this.ingredients = const [],
    this.review,
    this.userProvided = false,
    this.source = '',
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    this.family = '',
    required this.emoji,
    this.image = '',
    this.serving = '100 g',
    required this.description,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.sugar,
    required this.fat,
    this.saturatedFat,
    this.salt,
    this.fiber,
    this.transFat,
    this.nutritionNote = '',
    this.nutritionSource = '',
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'].toString(),
    review: json['labelReview'] == null
        ? null
        : LabelReview.fromJson(json['labelReview']),
    ingredients: List<String>.from(
      json['ingredients'] ??
          (json['ingredientsText'] as String?)?.split('\n') ??
          const [],
    ),
    source: json['ingredientSource']?['label'] ?? '',
    userProvided:
        json['ingredientsText'] != null || json['userProvided'] == true,
    serving: json['serving'] ?? '100 g',
    name: json['name'],
    brand: json['brand'],
    category: json['category'],
    family: (json['family'] as String?)?.trim() ?? '',
    emoji: json['emoji'] ?? '🍽️',
    image: json['image'] ?? '',
    description: json['description'] ?? '',
    calories: json['calories'],
    protein: json['protein'],
    carbs: json['carbs'],
    sugar: json['sugar'],
    fat: json['fat'],
    saturatedFat: json['saturatedFat'],
    salt: json['salt'],
    fiber: json['fiber'],
    transFat: json['transFat'],
    nutritionNote: json['nutritionNote'] ?? '',
    nutritionSource: json['nutritionSource']?['label'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'serving': serving,
    'name': name,
    'brand': brand,
    'category': category,
    if (family.isNotEmpty) 'family': family,
    'emoji': emoji,
    'image': image,
    'description': description,
    'calories': calories,
    'protein': protein,
    'carbs': carbs,
    'sugar': sugar,
    'fat': fat,
    'saturatedFat': saturatedFat,
    'salt': salt,
    if (fiber != null) 'fiber': fiber,
    if (transFat != null) 'transFat': transFat,
    if (nutritionNote.isNotEmpty) 'nutritionNote': nutritionNote,
    if (nutritionSource.isNotEmpty)
      'nutritionSource': {'label': nutritionSource},
  };

  bool sameType(Product other) {
    if (family.isNotEmpty || other.family.isNotEmpty) {
      return family == other.family;
    }
    // Older catalog responses have no family. Only identical names can match.
    return category == other.category && name.isNotEmpty && name == other.name;
  }

  bool get canRank => !userProvided && review?.rankable == true;

  List<Product> alternatives(Iterable<Product> catalog) {
    if (family.isEmpty || userProvided) return const [];
    final seen = {id};
    final sameUnit = <Product>[], otherUnits = <Product>[];
    for (final p in catalog) {
      if (p.userProvided || !sameType(p) || !seen.add(p.id)) continue;
      (serving == p.serving ? sameUnit : otherUnits).add(p);
    }
    if (sameUnit.length < 5) sameUnit.addAll(otherUnits);
    return sameUnit..sort(compareAdditives);
  }

  static int compareAdditives(Product a, Product b) {
    if (!a.canRank) return b.canRank ? 1 : 0;
    if (!b.canRank) return -1;
    final x = a.review!, y = b.review!;
    final byCount = x.items.length.compareTo(y.items.length);
    return byCount != 0
        ? byCount
        : x.preservatives.length.compareTo(y.preservatives.length);
  }
}
