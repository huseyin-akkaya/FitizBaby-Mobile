import 'package:flutter_test/flutter_test.dart';
import 'package:fitizbaby_mobile/main.dart';

void main() {
  testWidgets('Ana sayfa temel içerikleri gösterir', (tester) async {
    await tester.pumpWidget(const FitizBabyApp());

    expect(find.text('FitizBaby'), findsOneWidget);
    expect(find.text('Ürünleri Keşfet'), findsOneWidget);
  });
}
