import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:counter/main.dart'; // 🔁 Make sure this matches your real project name


void main() {
  testWidgets('App loads WeatherScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyWeatherApp());

    // Should find the text field (hint: Enter city name)
    expect(find.byType(TextField), findsOneWidget);

    // Should find the button
    expect(find.text("Get Temperature"), findsOneWidget);
  });
}
