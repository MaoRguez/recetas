import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:recetas/main.dart';
import 'package:recetas/screens/home_screen.dart';

void main() {
  testWidgets('La app arranca y muestra "Recipe Book"', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Recipe Book'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
