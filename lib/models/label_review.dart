class LabelReview {
  final List<String> preservatives;
  final List<String> unknown;
  final List<String> items;
  final List<String> signals;
  final bool declared;
  final bool rankable;

  LabelReview.fromJson(Map<String, dynamic> json)
    : preservatives = List<String>.from(json['preservatives']),
      unknown = List<String>.from(json['unknown']),
      signals = List<String>.from(json['signals'] ?? const []),
      items = [
        for (final item in json['items']) "${item['group']} · ${item['name']}",
      ],
      declared = json['declared'] == true,
      rankable = json['rankable'] == true;

  String get summary {
    if (declared) {
      return preservatives.isEmpty
          ? 'Koruyucu beyanı var'
          : '${preservatives.length} koruyucu eşleşti';
    }
    if (unknown.isNotEmpty) return 'Etiketi kontrol et';
    return items.isEmpty
        ? 'Katkı eşleşmesi yok'
        : '${items.length} katkı eşleşti';
  }
}
