import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:fitizbaby_mobile/screens/login.dart';
import 'package:fitizbaby_mobile/data/product_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitizbaby_mobile/account.dart';
import 'package:fitizbaby_mobile/main.dart';
import 'package:fitizbaby_mobile/screens/home_screen.dart';
import 'package:fitizbaby_mobile/registration.dart';
import 'package:fitizbaby_mobile/widgets/product_card.dart';
import 'package:fitizbaby_mobile/widgets/turkish_input.dart';

void main() {
  test('Türkçe ürün arama ve harfler', () {
    expect(searchKey('ÇİĞ SÜT ıŞık Ö'), 'cig sut isik o');
  });

  testWidgets('Small Phone klavyesinde @ ve Türkçe harfler', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const FitizBabyApp());
    final field = find.byType(TextField).first;
    await tester.enterText(field, 'isimornek.com');
    final email = tester.widget<TextField>(field).controller!;
    email.selection = const TextSelection.collapsed(offset: 4);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('@ ekle'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('@ ekle'));
    expect(email.text, 'isim@ornek.com');
    tester.view.viewInsets = const FakeViewPadding(bottom: 260);
    await tester.enterText(find.byType(TextField).last, 'a');
    await tester.pumpAndSettle();
    for (final item in [
      find.text('ğ'),
      find.byTooltip('Büyük harf'),
      find.text('İ'),
    ]) {
      expect(
        item,
        findsOneWidget,
        reason:
            'keys: ${find.byType(TurkishKeys).evaluate().length}, focus: ${tester.widget<TextField>(find.byType(TextField).last).focusNode?.hasFocus}',
      );
      await Scrollable.ensureVisible(tester.element(item), alignment: .5);
      await tester.pumpAndSettle();
      await tester.tap(item);
      await tester.pumpAndSettle();
    }
    final reveal = find.byTooltip('Parolayı göster');
    await tester.ensureVisible(reveal);
    await tester.pumpAndSettle();
    await tester.tap(reveal);
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(find.byType(TextField).last).obscureText,
      isFalse,
    );
    expect(
      tester.widget<TextField>(find.byType(TextField).last).controller!.text,
      'ağİ',
    );
    expect(tester.takeException(), isNull);
  });
  testWidgets('Giriş ekranı temel içerikleri gösterir', (tester) async {
    await tester.pumpWidget(const FitizBabyApp());

    expect(find.text('FitizBaby'), findsOneWidget);
    expect(find.text('Giriş yap'), findsOneWidget);
    expect(find.text('Kaydol'), findsOneWidget);
  });
  test('Kayıt adresi yalnızca web sitesinin kayıt sayfasını kullanır', () {
    expect(
      Registration.page('https://site.example/').toString(),
      'https://site.example/register',
    );
    for (final invalid in [
      'http://site.example',
      'https://site.example/?email=abc',
      'file:///register',
      '',
    ]) {
      expect(() => Registration.page(invalid), throwsFormatException);
    }
  });
  testWidgets(
    'Kaydol tarayıcıya yalnızca kayıt adresini yollar ve giriş ekranını korur',
    (tester) async {
      const channel = MethodChannel('fitizbaby/registration');
      final messenger = tester.binding.defaultBinaryMessenger;
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        if (calls.length == 1) throw PlatformException(code: 'NO_BROWSER');
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      await tester.pumpWidget(const FitizBabyApp());
      await tester.enterText(find.byType(TextField).first, 'demo@example.org');
      await tester.enterText(find.byType(TextField).last, 'test-password');
      final signup = find.text('Kaydol');
      await tester.ensureVisible(signup);
      await tester.tap(signup);
      await tester.pumpAndSettle();
      expect(find.textContaining('Tarayıcı açılamadı'), findsOneWidget);
      await tester.ensureVisible(signup);
      await tester.tap(signup);
      await tester.pumpAndSettle();
      expect(calls, hasLength(2));
      expect(calls.last.method, 'openRegistration');
      expect(
        calls.last.arguments,
        Uri.parse(Account.origin).resolve('/register').toString(),
      );
      expect(find.textContaining('Tarayıcı açılamadı'), findsNothing);
      expect(find.text('Giriş yap'), findsOneWidget);
      expect(find.byType(ProductCard), findsNothing);
    },
  );
  testWidgets(
    'Sunucu açılırken HTML gelirse parola otomatik tekrar gönderilmez',
    (tester) async {
      var attempts = 0;
      final client = MockClient((request) async {
        attempts++;
        return http.Response(
          '<html>Starting</html>',
          503,
          headers: {'content-type': 'text/html; charset=utf-8'},
        );
      });
      await tester.pumpWidget(MaterialApp(home: Login(client: client)));
      await tester.tap(find.text('Giriş yap'));
      await tester.pumpAndSettle();
      expect(attempts, 1);
      expect(find.textContaining('Sunucu henüz hazır değil'), findsOneWidget);
      expect(find.byType(ProductCard), findsNothing);
    },
  );
  testWidgets('Yanlış parola kataloğu açmaz', (tester) async {
    final client = MockClient((request) async {
      expect(request.url.path, '/api/v1/auth/login');
      return http.Response('{"error":{"message":"Parola hatali"}}', 401);
    });
    await tester.pumpWidget(MaterialApp(home: Login(client: client)));
    await tester.enterText(find.byType(TextField).first, 'test@example.com');
    await tester.enterText(find.byType(TextField).last, 'wrong');
    await tester.tap(find.text('Giriş yap'));
    await tester.pumpAndSettle();
    expect(find.text('Parola hatali'), findsOneWidget);
    expect(find.byType(ProductCard), findsNothing);
  });
  for (final (width, textScale) in [(360.0, 1.0), (320.0, 1.6)]) {
    testWidgets('Small Phone layout at $width dp and $textScale× text', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 2;
      tester.view.physicalSize = Size(width * 2, 1280);
      tester.view.padding = const FakeViewPadding(top: 48, bottom: 48);
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      final client = MockClient((req) async {
        if (req.url.path.endsWith('/login')) {
          return http.Response(
            '{"user":{"id":"abc"}}',
            200,
            headers: {'set-cookie': 'fitizbaby_session=test; HttpOnly'},
          );
        }
        expect(req.headers['cookie'], 'fitizbaby_session=test');
        expect(req.headers['X-FitizBaby-Account'], 'abc');
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'userId': 'abc',
              'products': req.url.path.endsWith('/catalog') ? productJson : [],
              'productIds': [],
            }),
          ),
          200,
        );
      });
      await tester.pumpWidget(MaterialApp(home: Login(client: client)));
      expect(find.text('Tekrar hoş geldin'), findsOneWidget);
      expect(find.byTooltip('@ ekle'), findsOneWidget);
      final signup = find.text('Kaydol');
      await tester.pumpAndSettle();
      expect(signup.hitTestable(), findsOneWidget);

      final explore = find.text('Giriş yap');
      expect(explore.hitTestable(), findsOneWidget);
      await tester.tap(explore);
      await tester.pumpAndSettle();

      final card = find.byType(ProductCard).first;
      final details = find.descendant(
        of: card,
        matching: find.byType(OutlinedButton),
      );
      expect(card, findsOneWidget);
      await tester.ensureVisible(details);
      await tester.pumpAndSettle();
      expect(details.hitTestable(), findsOneWidget);
      expect(
        tester.getRect(details).bottom,
        lessThan(tester.getRect(card).bottom),
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(
        MaterialApp(key: UniqueKey(), home: const HomeScreen()),
      );
      final hero = find.byType(Image).first;
      final heroSize = tester.getSize(hero);
      expect(heroSize.width / heroSize.height, closeTo(1916 / 609, 0.001));
      expect(tester.widget<Image>(hero).fit, BoxFit.contain);
    });
  }
}
