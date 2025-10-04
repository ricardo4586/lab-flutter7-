// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laboratorio_07/home_screen.dart'; // Importa la pantalla real

void main() {
  testWidgets('ProductosPage se renderiza con el título correcto', (WidgetTester tester) async {
    // Envolvemos ProductosPage en un MaterialApp para darle el contexto necesario.
    // Omitimos la inicialización de Supabase para este test simple de UI.
    await tester.pumpWidget(
      MaterialApp(
        home: ProductosPage(),
      ),
    );

    // Verifica que el título de la AppBar esté presente.
    expect(find.text('Lista de Productos'), findsOneWidget);
    
    // Verifica que el botón de añadir esté visible.
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}