// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cerradovivo/pages/home_page.dart';

void main() {
  testWidgets('Tela inicial exibe titulo e botões', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('Cerrado Vivo'), findsOneWidget);
    expect(find.text('Explorar Espécies'), findsOneWidget);
    expect(find.text('Registrar Avistamento'), findsOneWidget);
    expect(find.text('Clima e Umidade'), findsOneWidget);
  });
}
