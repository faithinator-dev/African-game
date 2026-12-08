import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/main.dart';

void main() {
  testWidgets('launches the map-first historical world', (tester) async {
    await tester.pumpWidget(const AfricanEmpiresApp());
    expect(find.text('THE LIVING WORLD'), findsOneWidget);
    expect(find.text('EXPLORE THE WORLD'), findsOneWidget);
    expect(find.text('HISTORICAL ATLAS · 1500 AD'), findsOneWidget);
  });
}
