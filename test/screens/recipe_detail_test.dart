import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:recetas/screens/recipe_detail.dart';

void main() {
  testWidgets('muestra el nombre de la receta en la AppBar', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: RecipeDetail(recipeName: 'Paella')),
    );

    expect(find.text('Paella'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
  });

  testWidgets('el botón atrás vuelve a la pantalla anterior', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RecipeDetail(recipeName: 'Paella'),
                ),
              ),
              child: const Text('abrir'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    expect(find.byType(RecipeDetail), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byType(RecipeDetail), findsNothing);
    expect(find.text('abrir'), findsOneWidget);
  });
}
