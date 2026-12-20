import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehicles_app/main.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/screens/home_screen.dart';
import 'package:vehicles_app/screens/login_screen.dart';

import 'fakes.dart';

void main() {
  testWidgets('login shows home and logout returns to login', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final log = <http.Request>[];
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          apiHelperProvider.overrideWithValue(
            fakeApi(
              log,
              routes: {'POST /api/Account/CreateToken': tokenJson()},
            ),
          ),
        ],
        child: const MyApp(),
      ),
    );

    Future<void> settle() async {
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await settle();
    await tester.enterText(find.byType(TextFormField).at(0), 'ana@x.com');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.tap(find.text('Iniciar Sesión'));
    await settle();
    expect(find.byType(HomeScreen), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await settle();
    await tester.tap(find.text('Cerrar Sesión'));
    await settle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
