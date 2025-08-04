import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:theme_switcher_app/main.dart';

void main() {
  testWidgets('Theme switcher smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Initially, light mode icon should be visible
    expect(find.byIcon(Icons.light_mode), findsOneWidget);
    expect(find.text('Switch to Dark Theme'), findsOneWidget);

    // Tap the theme switch button
    await tester.tap(find.text('Switch to Dark Theme'));
    await tester.pumpAndSettle();

    // Now dark mode icon should be visible
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);
    expect(find.text('Switch to Light Theme'), findsOneWidget);
  });
}
