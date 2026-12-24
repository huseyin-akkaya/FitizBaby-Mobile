import 'dart:convert';
import 'package:fitizbaby_mobile/account.dart';
import 'package:fitizbaby_mobile/data/product_data.dart';
import 'package:fitizbaby_mobile/models/product.dart';
import 'package:fitizbaby_mobile/screens/products_screen.dart';
import 'package:fitizbaby_mobile/screens/meals.dart';
import 'package:fitizbaby_mobile/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  late Account account;
  setUp(() {
    account =
        Account(
            MockClient((request) async {
              final body = request.body.isEmpty ? {} : jsonDecode(request.body);
              final data = body['data'];
              if (data != null) {
                expect(request.method, 'PUT');
                expect(body['revision'], 'existing');
                final entry = data['breakfast'].single;
                expect(entry['amount'], 100);
                expect(entry['productId'], '2');
                entry['snapshot'] = productJson[1];
              }
              return http.Response.bytes(
                utf8.encode(
                  jsonEncode({
                    'userId': 'test',
                    'productIds': ifFavorite(body),
                    'document': {'revision': 'existing', 'data': data},
                  }),
                ),
                200,
              );
            }),
            () => fail('Unexpected session expiry'),
          )
          ..id = 'test'
          ..products = [
            Product.fromJson({...productJson.first, 'serving': '100 ml'}),
            Product.fromJson(productJson[1]),
          ];
  });
  tearDown(() {
    account.client.close();
    account.dispose();
  });
  Future<void> catalog(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: ProductsScreen(account: account)),
    );
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('K1 · Aynı hesaptaki favori ve kayıtlı öğün yüklenir', (
    tester,
  ) async {
    final client = MockClient((request) async {
      final path = request.url.path;
      if (path.endsWith('/login')) {
        return http.Response(
          '{"user":{"id":"demo"}}',
          200,
          headers: {'set-cookie': 'fitizbaby_session=demo; HttpOnly'},
        );
      }
      expect(request.headers['X-FitizBaby-Account'], 'demo');
      expect(request.headers['Cookie'], 'fitizbaby_session=demo');
      return http.Response.bytes(
        utf8.encode(
          jsonEncode({
            'userId': 'demo',
            'products': path.endsWith('/catalog') ? productJson : [],
            'productIds': ['2'],
            'document': {
              'data': {
                'breakfast': [
                  {
                    'amount': 100,
                    'productId': '2',
                    'mode': 'custom',
                    'snapshot': productJson[1],
                  },
                ],
              },
            },
          }),
        ),
        200,
      );
    });
    final session = Account(client, () => fail('Expired'));
    addTearDown(client.close);
    await session.login('test@example.com', 'test');
    await tester.pumpWidget(
      MaterialApp(home: ProductsScreen(account: session)),
    );
    await tap(tester, find.byTooltip('Hesap ve sayfalar'));
    await tap(tester, find.text('Favoriler'));
    expect(find.text('Yulaf Ezmesi'), findsOneWidget);
    expect(find.byType(ProductCard), findsOneWidget);
    await tap(tester, find.byTooltip('Hesap ve sayfalar'));
    await tap(tester, find.text('Öğünler'));
    expect(find.text('Kahvaltı · Yulaf Ezmesi'), findsOneWidget);
  });
  testWidgets(
    'K3 ve K4 · Arama ve kategori birlikte uygulanır, doğru detay açılır',
    (tester) async {
      await catalog(tester);
      await tester.enterText(find.byType(TextField), 'süt');
      await tester.pumpAndSettle();
      expect(find.byType(ProductCard), findsOneWidget);
      await tap(tester, find.text('Kahvaltılık'));
      expect(find.byType(ProductCard), findsNothing);
      await tap(tester, find.text('Süt Ürünleri'));
      await tap(tester, find.text('Proteinli Süt'));
      expect(find.text('100 ml'), findsOneWidget);
      expect(find.text('120 kcal'), findsOneWidget);
    },
  );
  testWidgets(
    'K5 · Karşılaştırma iki seçim ve ürünlerin kendi birimleriyle açılır',
    (tester) async {
      await catalog(tester);
      await tap(tester, find.text('Kıyasla').first);
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Karşılaştır (1/4)'),
            )
            .onPressed,
        isNull,
      );
      await tap(tester, find.text('Kıyasla').last);
      await tap(tester, find.text('Karşılaştır (2/4)'));
      expect(find.text('100 ml'), findsOneWidget);
      expect(find.text('100 g'), findsOneWidget);
    },
  );
  testWidgets('K6 · Favori listesi sunucunun yanıtıyla güncellenir', (
    tester,
  ) async {
    await catalog(tester);
    await account.toggle('1');
    await tester.pumpAndSettle();
    await tap(tester, find.byTooltip('Hesap ve sayfalar'));
    await tap(tester, find.text('Favoriler'));
    expect(find.text('Proteinli Süt'), findsOneWidget);
    await account.toggle('1');
    await tester.pumpAndSettle();
    expect(find.byType(ProductCard), findsNothing);
  });
  testWidgets('K7 · 100 g eklenince enerji ve makrolar güncellenir', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: Meals(account, product: account.products.last)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Enerji · 0.00 kcal'), findsOneWidget);
    await tap(tester, find.text('Kaydet'));
    for (final label in [
      'Enerji · 370.00 kcal',
      'Protein · 13.00 g',
      'Karbonhidrat · 60.00 g',
      'Yağ · 7.00 g',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
  });
  testWidgets('K8 · Asistan eşleşen ürünü açar', (tester) async {
    await catalog(tester);
    await tap(tester, find.byTooltip('Hesap ve sayfalar'));
    await tap(tester, find.text('Beslenme asistanı'));
    await tester.enterText(find.byType(TextField), 'yulaf');
    await tester.pumpAndSettle();
    expect(find.byType(ProductCard), findsOneWidget);
    await tap(tester, find.text('Yulaf Ezmesi'));
    expect(find.text('370 kcal'), findsOneWidget);
  });
}

List<String> ifFavorite(Map body) => [
  if (body['favorite'] == true) body['productId'] as String,
];
