# Recipe Book 🍝

[![CI](https://github.com/MaoRguez/recetas/actions/workflows/ci.yml/badge.svg)](https://github.com/MaoRguez/recetas/actions/workflows/ci.yml)

Aplicación Flutter de libro de recetas. Muestra un listado de recetas obtenido de una API REST (simulada con [Mockoon](https://mockoon.com/)), permite ver el detalle de cada receta y añadir nuevas mediante un formulario.

## Funcionalidades

- Listado de recetas con imagen, nombre y autor.
- Pantalla de detalle de cada receta.
- Formulario para añadir recetas con validación de campos (nombre, autor, URL de imagen y descripción).
- Estados de carga, error y lista vacía.

## Estructura

```
lib/
├── main.dart                  # App y pantalla principal con pestañas
├── screens/
│   ├── home_screen.dart       # Listado de recetas (consume la API)
│   └── recipe_detail.dart     # Detalle de una receta
└── widgets/
    └── recipe_form.dart       # Formulario de nueva receta
mock/
└── recipes_mockoon.json       # Entorno de Mockoon con la API simulada
.github/workflows/
└── ci.yml                     # Integración continua (GitHub Actions)
test/                          # Tests de widgets
```

## Requisitos

- [Flutter](https://docs.flutter.dev/get-started/install) (Dart SDK ^3.14)
- [Mockoon](https://mockoon.com/download/) (app de escritorio o CLI)

## Puesta en marcha

### 1. Levantar la API simulada

**Con la app de escritorio:** abre Mockoon → *Open environment* → selecciona `mock/recipes_mockoon.json` → pulsa ▶ para iniciarlo.

**Con la CLI:**

```bash
npx @mockoon/cli start --data mock/recipes_mockoon.json
```

La API queda disponible en `http://localhost:3001`:

| Método | Ruta       | Descripción               |
|--------|------------|---------------------------|
| GET    | `/recipes` | Devuelve la lista de recetas |

### 2. Ejecutar la app

```bash
flutter pub get
flutter run
```

> **Nota para el emulador de Android:** dentro del emulador `localhost` apunta al propio emulador, no a tu ordenador. Cambia la URL en `lib/screens/home_screen.dart` a `http://10.0.2.2:3001/recipes` (o usa `adb reverse tcp:3001 tcp:3001`).

## Tests

```bash
flutter test
```

Los tests no necesitan Mockoon: `HomeScreen` acepta un `http.Client` opcional y los tests le inyectan un `MockClient` con respuestas simuladas.

## Integración continua (CI)

Cada `push` y cada pull request hacia `main` lanza el workflow [`.github/workflows/ci.yml`](.github/workflows/ci.yml) en GitHub Actions, que:

1. Instala Flutter 3.50.2 (canal stable).
2. Ejecuta `flutter pub get`.
3. Comprueba el formato del código con `dart format`.
4. Analiza el código con `flutter analyze`.
5. Ejecuta los tests con `flutter test`.

Si algún paso falla, la ejecución se marca en rojo. Puedes ver el historial en la pestaña [Actions](https://github.com/MaoRguez/recetas/actions).

Para comprobar en local lo mismo que la CI antes de hacer `push`:

```bash
dart format lib test
flutter analyze
flutter test
```

> Si cambias de versión de Flutter, actualiza también `flutter-version` en `ci.yml`.
