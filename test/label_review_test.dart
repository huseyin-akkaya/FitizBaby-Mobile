import 'package:fitizbaby_mobile/models/product.dart';
import 'package:fitizbaby_mobile/widgets/label_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Product sample(
  String brand, {
  bool preservative = false,
  bool verified = true,
}) => Product.fromJson({
  'id': brand,
  'name': 'Lavaş',
  'brand': brand,
  'category': 'Ekmek',
  'ingredients': ['Un', 'Su', if (preservative) 'Koruyucu (E202)'],
  'labelReview': {
    'rankable': verified,
    'declared': preservative,
    'unknown': [],
    'items': [
      if (preservative) {'name': 'Potasyum sorbat', 'group': 'Koruyucu'},
    ],
    'preservatives': [if (preservative) 'Potasyum sorbat (E202)'],
  },
});
void main() {
  final a = sample('A', preservative: true), b = sample('B');
  test('K14–K15 · eşit, farklı ve eksik etiketler', () {
    expect(labelVerdict([a, b]), contains('B Lavaş'));
    expect(labelVerdict([b, b]), contains('aynı'));
    expect(
      labelVerdict([a, sample('C', verified: false)]),
      contains('sıralama yapılmadı'),
    );
  });
  testWidgets('K13 · Small Phone üzerinde koruyucuyu adı ve koduyla gösterir', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
          child: Scaffold(
            body: SingleChildScrollView(child: LabelPanel([a, b, a, b])),
          ),
        ),
      ),
    );
    expect(find.textContaining('Potasyum sorbat (E202)'), findsNWidgets(2));
    await tester.ensureVisible(find.text('İçindekiler').first);
    await tester.tap(find.text('İçindekiler').first);
    await tester.pumpAndSettle();
    expect(find.text('Koruyucu · Potasyum sorbat'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
