import 'dart:convert';
import 'package:fitizbaby_mobile/account.dart';
import 'package:fitizbaby_mobile/models/product.dart';
import 'package:fitizbaby_mobile/screens/meals.dart';
import 'package:fitizbaby_mobile/screens/products_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const lor = {
  'id': 7,
  'name': 'Lor Peyniri',
  'brand': 'Teksüt',
  'category': 'Süt Ürünleri',
  'serving': '100 g',
  'calories': 81,
  'protein': 15.3,
  'carbs': 2.7,
  'fat': 1,
  'sugar': 1.9,
  'saturatedFat': 0.4,
  'salt': 1.5,
};

void main() {
  late Account account;
  late Map<String, dynamic> documents;
  late int writes;
  setUp(() {
    writes = 0;
    documents = {};
    account =
        Account(
            MockClient((req) async {
              final key = req.url.path;
              if (req.method == 'PUT') {
                final body = jsonDecode(req.body);
                expect(body['revision'], documents[key]?['revision']);
                final row = body['data']['breakfast'].single;
                row['snapshot'] ??= lor;
                row['id'] ??= 'original';
                documents[key] = {
                  'data': body['data'],
                  'revision': 'v${++writes}',
                };
              }
              return http.Response.bytes(
                utf8.encode(
                  jsonEncode({
                    'userId': 'user',
                    'document':
                        documents[key] ?? {'data': null, 'revision': null},
                  }),
                ),
                200,
              );
            }),
            () => fail('session'),
          )
          ..id = 'user'
          ..products = [Product.fromJson(lor)];
  });
  tearDown(() {
    account.client.close();
    account.dispose();
  });
  Future<void> touch(WidgetTester t, Finder f) async {
    await t.ensureVisible(f);
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Future<void> save(WidgetTester t, String value) async {
    await t.enterText(find.byType(TextField), value);
    await touch(t, find.text('Kaydet'));
  }

  Future<void> meals(WidgetTester t) async {
    await t.pumpWidget(
      MaterialApp(home: Meals(account, product: account.products.first)),
    );
    await t.pumpAndSettle();
  }

  testWidgets('K7 K23 K24 K26 · Two halves, one entry and correct day', (
    t,
  ) async {
    await meals(t);
    await save(t, '50,0');
    for (final v in [
      'Enerji · 40.50 kcal',
      'Protein · 7.65 g',
      'Karbonhidrat · 1.35 g',
      'Yağ · 0.50 g',
    ]) {
      expect(find.text(v), findsOneWidget);
    }
    await save(t, '50');
    expect(writes, 2);
    for (final v in [
      'Enerji · 81.00 kcal',
      'Protein · 15.30 g',
      'Karbonhidrat · 2.70 g',
      'Yağ · 1.00 g',
      'Kahvaltı · Lor Peyniri',
      '100 g',
    ]) {
      expect(find.text(v), findsOneWidget);
    }
    final now = DateTime.now();
    Future<void> choose(DateTime d) async {
      await touch(t, find.text(d.toIso8601String().substring(0, 10)));
      final first = d.day == 1 ? 2 : 1;
      await touch(t, find.text('$first').last);
      await touch(t, find.text('OK'));
    }

    await choose(now);
    expect(find.text('Bu gün için kayıt yok.'), findsOneWidget);
    final other = DateTime(now.year, now.month, now.day == 1 ? 2 : 1);
    await touch(t, find.text(other.toIso8601String().substring(0, 10)));
    await touch(t, find.text('${now.day}').last);
    await touch(t, find.text('OK'));
    expect(find.text('100 g'), findsOneWidget);
  });
  testWidgets(
    'K25 · Invalid numbers and repeated amounts above the daily row limit never reach the server',
    (t) async {
      await meals(t);
      for (final value in [
        '0',
        '-1',
        '',
        'NaN',
        'Infinity',
        '100001',
        '0x10',
        '1e4',
        '1,2,3',
      ]) {
        await save(t, value);
        expect(writes, 0, reason: value);
        expect(find.text('Geçerli bir miktar girin.'), findsOneWidget);
      }
      await save(t, '100000');
      expect(writes, 1);
      await save(t, '1');
      expect(writes, 1);
    },
  );
  testWidgets('K27 K28 · Protein filter and empty search recover at 320 dp', (
    t,
  ) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(320, 568);
    addTearDown(t.view.reset);
    account.products = [
      for (final (i, name, protein) in [(25, 'UNO', 7.6), (3158, 'Aly', 8.3)])
        Product.fromJson({
          ...lor,
          'id': i,
          'brand': name,
          'name': '$name Lavaş',
          'protein': protein,
          'category': 'Ekmek',
        }),
    ];
    await t.pumpWidget(MaterialApp(home: ProductsScreen(account: account)));
    await t.enterText(find.byType(TextField), 'lavas');
    await t.pumpAndSettle();
    expect(find.text('UNO Lavaş'), findsOneWidget);
    await touch(t, find.text('Protein ≥ 10 g'));
    expect(find.text('Aramana uygun ürün bulunamadı.'), findsOneWidget);
    await touch(t, find.text('Protein ≥ 10 g'));
    expect(find.text('UNO Lavaş'), findsOneWidget);
    await t.enterText(find.byType(TextField), 'zzzyok123');
    await t.pumpAndSettle();
    expect(find.text('Aramana uygun ürün bulunamadı.'), findsOneWidget);
    await t.enterText(find.byType(TextField), '');
    await t.pumpAndSettle();
    expect(find.text('UNO Lavaş'), findsOneWidget);
    await t.dragUntilVisible(
      find.text('Aly Lavaş'),
      find.byType(ListView).last,
      const Offset(0, -160),
    );
    expect(find.text('Aly Lavaş'), findsOneWidget);
  });
}
