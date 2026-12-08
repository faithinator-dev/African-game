import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/main.dart';

void main() {
  testWidgets('launches the presidential main menu', (tester) async {
    await tester.pumpWidget(const PresidentRepublicApp());
    expect(find.text('PRESIDENT'), findsOneWidget);
    expect(find.text('START YOUR PRESIDENCY'), findsOneWidget);
    expect(find.text('HISTORICAL AFRICA ARCHIVE'), findsOneWidget);
  });

  testWidgets('new presidency setup creates a named campaign', (tester) async {
    await tester.pumpWidget(const PresidentRepublicApp());
    await tester.tap(find.text('START YOUR PRESIDENCY'));
    await tester.pumpAndSettle();

    expect(find.text('NEW PRESIDENCY'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).last, 'Ayo Adeyemi');
    await tester.ensureVisible(find.text('ESTABLISH MY PRESIDENCY'));
    await tester.tap(find.text('ESTABLISH MY PRESIDENCY'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome, President Ayo Adeyemi.'), findsOneWidget);
    expect(find.text('REPUBLIC OF AMANI'), findsOneWidget);
    expect(find.text('Amani City · Day 1 · 08:00'), findsOneWidget);
  });

  testWidgets('requires a president name before starting', (tester) async {
    await tester.pumpWidget(const PresidentRepublicApp());
    await tester.tap(find.text('START YOUR PRESIDENCY'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('ESTABLISH MY PRESIDENCY'));
    await tester.tap(find.text('ESTABLISH MY PRESIDENCY'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a President name'), findsOneWidget);
    expect(find.text('NEW PRESIDENCY'), findsOneWidget);
  });
}
