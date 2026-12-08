import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/main.dart';

void main() {
  testWidgets('launches the historical campaign selection', (tester) async {
    await tester.pumpWidget(const AfricanEmpiresApp());
    expect(find.text('CHOOSE YOUR WORLD'), findsOneWidget);
    expect(find.text('The Living World'), findsOneWidget);
    expect(find.text('The Oyo Empire'), findsOneWidget);
    expect(find.text('CONTINUE'), findsOneWidget);
  });

  testWidgets('campaign selection opens character creation', (tester) async {
    await tester.pumpWidget(const AfricanEmpiresApp());
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();
    expect(find.text('CREATE YOUR CHARACTER'), findsOneWidget);
    expect(find.text('ENTER THE LIVING WORLD'), findsOneWidget);
  });
}
