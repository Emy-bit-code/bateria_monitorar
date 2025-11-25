import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:battery_monitor_app/main.dart';

void main() {
  testWidgets('BatteryMonitorApp builds correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const BatteryMonitorApp());

    // Verifica que se muestre el texto de batería
    expect(find.text('Nivel actual de batería:'), findsOneWidget);

    // Verifica que se muestre el botón de GitHub
    expect(find.text('Abrir mi GitHub'), findsOneWidget);
  });
}
