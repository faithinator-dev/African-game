import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/main.dart';

void main() {
  testWidgets('launches the African Empires main menu', (tester) async {
    await tester.pumpWidget(const AfricanEmpiresApp());
    expect(find.text('AFRICAN EMPIRES'), findsOneWidget);
    expect(find.text('BEGIN A NEW WORLD'), findsOneWidget);
  });

  testWidgets('opens campaign selection from the main menu', (tester) async {
    await tester.pumpWidget(const AfricanEmpiresApp());
    await tester.tap(find.text('BEGIN A NEW WORLD'));
    await tester.pumpAndSettle();
    expect(find.text('CHOOSE YOUR WORLD'), findsOneWidget);
    expect(find.text('The Living World'), findsOneWidget);
    expect(find.text('The Oyo Empire'), findsOneWidget);
  });
}
