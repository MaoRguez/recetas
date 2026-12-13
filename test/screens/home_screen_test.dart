import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'package:recetas/screens/home_screen.dart';
import 'package:recetas/screens/recipe_detail.dart';
import 'package:recetas/widgets/recipe_form.dart';

const _recipes = [
  {
    'name': 'Espaguetis a la Carbonara',
    'author': 'Chef María López',
    'image_link': 'https://example.com/carbonara.jpg',
  },
  {
    'name': 'Tortilla de patatas',
    'author': 'Chef Juan Pérez',
    'image_link': 'https://example.com/tortilla.jpg',
  },
];

MockClient _clientReturning(int status, Object body) {
  return MockClient((request) async {
    expect(request.url.path, '/recipes');
    return http.Response(
      jsonEncode(body),
      status,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  });
}

Widget _wrap(http.Client client) =>
    MaterialApp(home: HomeScreen(client: client));

void main() {
  testWidgets('muestra un indicador de carga mientras espera', (tester) async {
    await tester.pumpWidget(
      _wrap(_clientReturning(200, {'recipes': _recipes})),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('muestra la lista de recetas devuelta por la API', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(_clientReturning(200, {'recipes': _recipes})),
    );
    await tester.pumpAndSettle();

    expect(find.text('Espaguetis a la Carbonara'), findsOneWidget);
    expect(find.text('Chef María López'), findsOneWidget);
    expect(find.text('Tortilla de patatas'), findsOneWidget);
    expect(find.text('Chef Juan Pérez'), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(2));
  });

  testWidgets('no repite la petición al redibujar la pantalla', (tester) async {
    var calls = 0;
    final client = MockClient((request) async {
      calls++;
      return http.Response(
        jsonEncode({'recipes': _recipes}),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });

    await tester.pumpWidget(_wrap(client));
    await tester.pumpAndSettle();
    // Reconstruye el árbol con el mismo widget: antes esto disparaba otra petición.
    await tester.pumpWidget(_wrap(client));
    await tester.pumpAndSettle();

    expect(calls, 1);
    expect(find.text('Espaguetis a la Carbonara'), findsOneWidget);
  });

  testWidgets('muestra "No hay recetas" si la lista está vacía', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(_clientReturning(200, {'recipes': []})));
    await tester.pumpAndSettle();

    expect(find.text('No hay recetas'), findsOneWidget);
  });

  testWidgets('muestra un error si la API responde con fallo', (tester) async {
    await tester.pumpWidget(_wrap(_clientReturning(500, {})));
    await tester.pumpAndSettle();

    expect(find.textContaining('Error al cargar recetas: 500'), findsOneWidget);
  });

  testWidgets('al tocar una receta navega a su detalle', (tester) async {
    await tester.pumpWidget(
      _wrap(_clientReturning(200, {'recipes': _recipes})),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tortilla de patatas'));
    await tester.pumpAndSettle();

    expect(find.byType(RecipeDetail), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Tortilla de patatas'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('el botón + abre el formulario de nueva receta', (tester) async {
    await tester.pumpWidget(
      _wrap(_clientReturning(200, {'recipes': _recipes})),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.byType(RecipeForm), findsOneWidget);
    expect(find.text('Add New Recipe'), findsOneWidget);
  });
}
