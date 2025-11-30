// This is a basic Flutter widget test.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:history_health_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const HistorialSaludApp());

    // Verify that the app loads
    expect(find.text('Historial de Salud'), findsOneWidget);
  });
}
