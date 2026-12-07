import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/main.dart';

void main() {
  testWidgets('launches the African Empires prototype', (tester) async {
    await tester.pumpWidget(const AfricanEmpiresApp());

    expect(find.text('AFRICAN EMPIRES'), findsOneWidget);
    expect(find.text('THE LIVING WORLD'), findsOneWidget);
    expect(find.text('CAMPAIGN CALENDAR'), findsOneWidget);
  });
}
