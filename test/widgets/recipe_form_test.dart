import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:recetas/widgets/recipe_form.dart';

/// Abre el formulario dentro de un bottom sheet, como hace la app.
Future<void> _openForm(WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) =>
                  const SingleChildScrollView(child: RecipeForm()),
            ),
            child: const Text('abrir'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
}

Finder _field(String label) =>
    find.widgetWithText(TextFormField, label);

void main() {
  testWidgets('muestra los cuatro campos y el botón Submit', (tester) async {
    await _openForm(tester);

    expect(find.text('Add New Recipe'), findsOneWidget);
    expect(_field('Recipe Name'), findsOneWidget);
    expect(_field('Author'), findsOneWidget);
    expect(_field('Image URL'), findsOneWidget);
    expect(_field('Recipe Description'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('al enviar vacío muestra todos los errores de validación',
      (tester) async {
    await _openForm(tester);

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a recipe name'), findsOneWidget);
    expect(find.text('Please enter an author'), findsOneWidget);
    expect(find.text('Please enter an image URL'), findsOneWidget);
    expect(find.text('Please enter a recipe description'), findsOneWidget);
    expect(find.byType(RecipeForm), findsOneWidget);
  });

  testWidgets('los campos con solo espacios se consideran vacíos',
      (tester) async {
    await _openForm(tester);

    await tester.enterText(_field('Recipe Name'), '   ');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a recipe name'), findsOneWidget);
  });

  testWidgets('con todos los campos válidos cierra el formulario',
      (tester) async {
    await _openForm(tester);

    await tester.enterText(_field('Recipe Name'), 'Paella');
    await tester.enterText(_field('Author'), 'Chef Ana');
    await tester.enterText(
        _field('Image URL'), 'https://example.com/paella.jpg');
    await tester.enterText(_field('Recipe Description'), 'Arroz con marisco');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.byType(RecipeForm), findsNothing);
    expect(find.text('abrir'), findsOneWidget);
  });
}
