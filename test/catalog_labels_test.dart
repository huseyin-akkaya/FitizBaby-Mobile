import 'package:fitizbaby_mobile/account.dart';
import 'package:fitizbaby_mobile/models/product.dart';
import 'package:fitizbaby_mobile/screens/product_detail_screen.dart';
import 'package:fitizbaby_mobile/screens/products_screen.dart';
import 'package:fitizbaby_mobile/widgets/label_panel.dart';
import 'package:fitizbaby_mobile/widgets/quick_comparison.dart';
import 'package:fitizbaby_mobile/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';

const signals = ['Tatlandırıcı', 'Kafein', 'Şeker veya şurup'];

Product example(
  String brand, {
  String family = 'Kola',
  String serving = '100 ml',
  bool rankable = true,
  bool notices = false,
}) => Product.fromJson({
  'id': brand,
  'name': 'Klasik',
  'brand': brand,
  'family': family,
  'category': 'İçecekler',
  'serving': serving,
  'ingredients': ['Su', if (notices) 'Sukraloz'],
  'labelReview': {
    'signals': notices ? signals : [],
    'rankable': rankable,
    'declared': false,
    'unknown': [],
    'items': [
      if (notices) {'name': 'Sukraloz', 'group': 'Tatlandırıcı'},
    ],
    'preservatives': [],
  },
});

void main() {
  testWidgets('K22 · bundled product photos work without a network request', (
    tester,
  ) async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final pictures = manifest
        .listAssets()
        .where((name) => name.startsWith('assets/products/'))
        .toSet();
    expect(pictures, hasLength(500));
    final uno = Product.fromJson({
      ...example('UNO').toJson(),
      'id': 25,
      'image': '/images/products/photos/25.webp',
    });
    await tester.pumpWidget(MaterialApp(home: ProductImage(uno, null)));
    final preview = tester.widget<Image>(find.byType(Image));
    expect(preview.image, const AssetImage('assets/products/25.webp'));
    expect(pictures, contains('assets/products/25.webp'));
    expect(tester.takeException(), isNull);
  });

  final mainProduct = example('A', notices: true);
  final otherType = example('B', family: 'Gazoz');
  final others = [
    for (final brand in ['C', 'D', 'E', 'F', 'G']) example(brand),
  ];
  final dry = example('H', serving: '100 g');

  late Account account;
  setUp(() {
    account = Account(
      MockClient((_) async => fail('Unexpected request')),
      () {},
    );
  });
  tearDown(() {
    account.client.close();
    account.dispose();
  });

  testWidgets('K32 · bulunmayan ürün için kişisel kayıt formuna dönülür', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.reset);
    bool? requested;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                requested = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute<bool>(
                    builder: (_) =>
                        ProductsScreen(account: account, allowWebEntry: true),
                  ),
                );
              },
              child: const Text('Kataloğu aç'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Kataloğu aç'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Ürün ekle'));
    await tester.tap(find.text('Ürün ekle'));
    await tester.pumpAndSettle();
    expect(requested, isTrue);
    expect(tester.takeException(), isNull);
  });

  test('Benzer listesi aynı türde farklı ürünleri ve eşitleri korur', () {
    final all = [mainProduct, ...others, others.first, dry, otherType];
    expect(mainProduct.alternatives(all), unorderedEquals(others));
    expect(
      mainProduct.alternatives(all.where((p) => p.id != 'C')),
      contains(dry),
    );
    expect(labelVerdict([others.first, dry]), contains('aynı'));
    expect(labelVerdict([mainProduct, otherType]), contains('aynı türde'));
  });

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  test('K19 · Yedi temel değer, sıfır tuz ve ek etiket alanları', () {
    final product = Product.fromJson({
      ...mainProduct.toJson(),
      'calories': 59,
      'protein': 2.9,
      'carbs': 9.5,
      'sugar': 8,
      'fat': 1,
      'saturatedFat': 0.6,
      'salt': 0,
      'fiber': 1.2,
    });
    final label = values(Product.fromJson(product.toJson()));
    expect(label.length, 11);
    expect(label['Enerji'], '59 kcal');
    expect(label['Doymuş yağ'], '0.6 g');
    expect(label['Tuz'], '0 g');
    expect(label['Lif'], '1.2 g');
    expect(label.containsKey('Trans yağ'), isFalse);
  });

  testWidgets('K38 · Kazanan, gerekçe ve dar ekranda açılan ayrıntılar', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.reset);
    account.products = [mainProduct, others.first];
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.6)),
          child: Comparison(account, ['A', 'C']),
        ),
      ),
    );
    expect(find.text('Kazanan ürün'), findsOneWidget);
    expect(find.text('1 daha az katkı · Koruyucu sayısı aynı'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('C · Klasik')).dy,
      lessThan(tester.getTopLeft(find.text('A · Klasik')).dy),
    );
    expect(find.byType(LabelPanel), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('K29 · Ölçü farkı grup farkından önce açıklanır', () {
    expect(compareLabels([dry, otherType]).reason, contains('ölçüleri farklı'));
  });

  test('K39 · Eşit, doğrulanmamış ve farklı gruptaki ürünler', () {
    expect(compareLabels([others.first, others.last]).leaders, hasLength(2));
    for (final p in [dry, otherType, example('Q', rankable: false)]) {
      expect(compareLabels([mainProduct, p]).leaders, isEmpty);
    }
  });

  testWidgets('K20 · Kısmi ek bilgiler yalnızca ilgili ürünle gösterilir', (
    tester,
  ) async {
    final first = Product.fromJson({
      ...mainProduct.toJson(),
      'fiber': 3,
      'transFat': 0,
    });
    account.products = [first, others.first];
    await tester.pumpWidget(
      MaterialApp(home: Comparison(account, [first.id, others.first.id])),
    );
    await tap(tester, find.text('Besin değerleri'));
    expect(find.text('Lif · 3 g / 100 ml'), findsOneWidget);
    expect(find.text('Trans yağ · 0 g / 100 ml'), findsOneWidget);
    expect(find.textContaining('—'), findsNothing);
  });

  testWidgets(
    'Katalog türle aranır. Etiket filtresi belirsiz ürünleri de gizler',
    (tester) async {
      account.products = [
        mainProduct,
        others.first,
        otherType,
        example('I', rankable: false),
      ];
      await tester.pumpWidget(
        MaterialApp(home: ProductsScreen(account: account)),
      );
      await tester.enterText(find.byType(TextField), 'kola');
      await tester.pumpAndSettle();
      expect(find.text('Tatlandırıcı · Kafein · +1'), findsOneWidget);
      expect(find.textContaining('B · 100 ml'), findsNothing);
      await tap(tester, find.byTooltip('Etiket filtresi'));
      await tap(tester, find.text('Tatlandırıcı'));
      await tap(tester, find.text('Uygula'));
      expect(find.byType(ProductCard), findsOneWidget);
      expect(find.text('C · 100 ml'), findsOneWidget);
      await tap(tester, find.byTooltip('Etiket filtresi'));
      await tap(tester, find.text('Seçimleri temizle'));
      await tap(tester, find.text('Uygula'));
      expect(find.text('A · 100 ml'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    '320 dp · Beş alternatiften en fazla üçü seçilip karşılaştırılır',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 568);
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      account.products = [mainProduct, ...others, otherType, dry];
      await tester.pumpWidget(
        MaterialApp(home: ProductDetailScreen(account, mainProduct.id)),
      );
      await tap(tester, find.text('Benzerleri karşılaştır (5)'));
      final choices = find.byType(CheckboxListTile);
      Future<void> reveal(String title) async {
        await tester.dragUntilVisible(
          find.text(title),
          find.byKey(const ValueKey('catalog-options')),
          const Offset(0, -100),
        );
        await tester.pumpAndSettle();
      }

      expect(find.text('B · Klasik'), findsNothing);
      for (final title in ['C · Klasik', 'D · Klasik', 'E · Klasik']) {
        await reveal(title);
        await tap(tester, find.text(title));
      }
      await reveal('F · Klasik');
      expect(
        tester
            .widget<CheckboxListTile>(
              find.ancestor(of: find.text('F · Klasik'), matching: choices),
            )
            .onChanged,
        isNull,
      );
      await tap(tester, find.text('Etiketleri karşılaştır'));
      expect(tester.widget<Comparison>(find.byType(Comparison)).productIds, [
        'A',
        'C',
        'D',
        'E',
      ]);
      expect(find.text('Berabere'), findsOneWidget);
      await tester.ensureVisible(find.text('Katkılar ve içindekiler'));
      await tap(tester, find.text('Katkılar ve içindekiler'));
      expect(find.text('Tatlandırıcı'), findsOneWidget);
      expect(find.text('Kafein'), findsOneWidget);
      expect(find.text('Şeker veya şurup'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
