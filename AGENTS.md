# AGENTS.md

App Flutter (Android, iOS, web) para un taller de vehículos. UI y mensajes en español; código en inglés.

## Comandos

```sh
flutter pub get
flutter run
flutter analyze
flutter test
flutter test test/screens_test.dart --plain-name "brand list filters and saves"
dart run build_runner build   # tras cambiar providers con @riverpod
dart format lib test
```

`*.g.dart` se versionan: regenerar y commitear junto al provider.

## Arquitectura

- Flujo: `screens/` → `providers/` → `helpers/api_helper.dart` → REST (`helpers/constants.dart`).
- Sesión: `authProvider` (persistida en `SharedPreferences` con "Recordarme"). `MyApp` elige Wait/Login/Home según su estado; login y logout no navegan.
- `sessionTokenProvider` asume sesión activa. `isMechanicProvider` (`userType == 0`) separa mecánico (gestiona todo) de cliente (sus vehículos).
- Lecturas: un provider por recurso en `data_providers.dart`; tras escribir, `ref.invalidate`.
- Escrituras: `formControllerProvider(formId)` guarda valores editados, errores y `busy`. Ejecutar con `runAction` (`components/common.dart`), que muestra el error.
- Errores: `ApiHelper` lanza `ApiException` con mensaje para el usuario. Sin reintentos automáticos (`ProviderScope(retry:)`); botón "Reintentar" en `AsyncView`.
- Catálogos simples (marcas, etc.): lista con `ListScaffold` + edición con `CatalogForm`. Ver `brands_screen.dart` / `brand_screen.dart`.
- Fotos: se envían en base64.

## Convenciones

- Pantallas sin `StatefulWidget`: estado en Riverpod (`ConsumerWidget`).
- Validadores en `helpers/validators.dart`: devuelven mensaje o `null`.
- `riverpod_lint` activo; `unsupported_provider_value` desactivado (rompe el analyzer).

## Tests

Sin red: `test/fakes.dart` provee `fakeApi` (`MockClient` que registra requests), `fakeToken` y JSON de ejemplo.
