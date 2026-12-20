import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehicles_app/models/detail.dart';
import 'package:vehicles_app/models/procedure.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/screens/brands_screen.dart';
import 'package:vehicles_app/screens/detail_screen.dart';
import 'package:vehicles_app/screens/history_info_screen.dart';
import 'package:vehicles_app/screens/home_screen.dart';
import 'package:vehicles_app/screens/login_screen.dart';
import 'package:vehicles_app/screens/user_info_screen.dart';
import 'package:vehicles_app/screens/user_screen.dart';
import 'package:vehicles_app/screens/vehicle_screen.dart';

import 'fakes.dart';

final log = <http.Request>[];

const catalog = [
  {'id': 1, 'description': 'Aceite', 'price': 10},
  {'id': 2, 'description': 'Frenos', 'price': 20},
];

final detailJson = {
  'id': 5,
  'procedure': catalog[0],
  'laborPrice': 10,
  'sparePartsPrice': 2.5,
  'totalPrice': 12.5,
  'remarks': null,
};

final historyJson = {
  'id': 7,
  'date': '2026-01-01T10:00:00',
  'dateLocal': '2026-01-01T05:00:00',
  'mileage': 100,
  'remarks': 'revisión',
  'details': [detailJson],
  'detailsCount': 1,
  'totalLabor': 10,
  'totalSpareParts': 2.5,
  'total': 12.5,
};

final vehicleJson = {
  'id': 3,
  'vehicleType': {'id': 1, 'description': 'Carro'},
  'brand': {'id': 1, 'description': 'Aceite'},
  'model': 2020,
  'plaque': 'ABC123',
  'line': 'L',
  'color': 'Rojo',
  'remarks': null,
  'vehiclePhotos': [],
  'vehiclePhotosCount': 0,
  'imageFullPath': 'http://x/n.png',
  'histories': [historyJson],
  'historiesCount': 1,
};

Map<String, Object?> get routes => {
  'GET /api/Procedures': catalog,
  'GET /api/Brands': catalog,
  'GET /api/VehicleTypes': catalog,
  'GET /api/DocumentTypes': catalog,
  'GET /api/Users/u1': {
    ...userJson(),
    'vehicles': [vehicleJson],
  },
  'GET /api/Vehicles/3': vehicleJson,
  'GET /api/Histories/7': historyJson,
};

/// Pumps [screen] on top of a root route so it can be popped.
Future<void> pump(
  WidgetTester tester,
  Widget screen, {
  int userType = 0,
}) async {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({
    'isRemembered': true,
    'userBody': jsonEncode(tokenJson(userType: userType)),
  });
  log.clear();
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      apiHelperProvider.overrideWithValue(fakeApi(log, routes: routes)),
    ],
  );
  addTearDown(container.dispose);
  await container.read(authProvider.future);
  final key = GlobalKey<NavigatorState>();
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        navigatorKey: key,
        home: const Scaffold(body: Text('raiz')),
      ),
    ),
  );
  key.currentState!.push(MaterialPageRoute<void>(builder: (_) => screen));
  await settle(tester);
}

/// Network images never settle, so pump a fixed number of frames.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await settle(tester);
}

Future<void> enter(WidgetTester tester, String label, String text) async {
  await tester.enterText(find.widgetWithText(TextFormField, label), text);
  await tester.pump();
}

Iterable<String> writes() =>
    log.where((r) => r.method != 'GET').map((r) => '${r.method} ${r.url.path}');

Map<String, dynamic> sent() =>
    jsonDecode(log.lastWhere((r) => r.method != 'GET').body)
        as Map<String, dynamic>;

DetailScreen detailScreen(Detail detail) =>
    DetailScreen(userId: 'u1', vehicleId: 3, historyId: 7, detail: detail);

Detail newDetail() => Detail(
  id: 0,
  procedure: Procedure(id: 0, description: '', price: 0),
  laborPrice: 0,
  sparePartsPrice: 0,
  totalPrice: 0,
  remarks: '',
);

const historyInfo = HistoryInfoScreen(userId: 'u1', vehicleId: 3, historyId: 7);

void main() {
  testWidgets('new detail is validated then posted', (tester) async {
    await pump(tester, detailScreen(newDetail()));
    await tap(tester, find.text('Guardar'));
    expect(writes(), isEmpty);
    expect(find.text('Debes seleccionar un procedimiento.'), findsOneWidget);

    await tap(tester, find.byType(DropdownButtonFormField<int>));
    await tap(tester, find.text('Frenos').last);
    await enter(tester, 'Valor mano de obra', '30');
    await enter(tester, 'Valor repuestos', '1,5');
    await tap(tester, find.text('Guardar'));

    expect(writes(), ['POST /api/Details']);
    expect(sent(), {
      'historyId': 7,
      'procedureId': 2,
      'laborPrice': 30.0,
      'sparePartsPrice': 1.5,
      'remarks': '',
    });
    expect(find.text('raiz'), findsOneWidget);
  });

  testWidgets('existing detail is updated', (tester) async {
    await pump(tester, detailScreen(Detail.fromJson(detailJson)));
    await enter(tester, 'Comentario', 'listo');
    await tap(tester, find.text('Guardar'));
    expect(writes(), ['PUT /api/Details/5']);
    expect(sent()['id'], 5);
    expect(sent()['remarks'], 'listo');
  });

  testWidgets('detail is deleted only after confirming', (tester) async {
    await pump(tester, detailScreen(Detail.fromJson(detailJson)));
    await tap(tester, find.text('Borrar'));
    await tap(tester, find.text('No'));
    expect(writes(), isEmpty);
    await tap(tester, find.text('Borrar'));
    await tap(tester, find.text('Sí'));
    expect(writes(), ['DELETE /api/Details/5']);
  });

  testWidgets('mechanic edits own profile, without delete', (tester) async {
    await pump(tester, const HomeScreen());
    await tap(tester, find.byTooltip('Open navigation menu'));
    await tap(tester, find.text('Editar Perfil'));
    expect(find.byType(UserScreen), findsOneWidget);
    expect(find.text('Borrar'), findsNothing);
    await enter(tester, 'Nombres', 'Eva');
    await tap(tester, find.text('Guardar'));
    expect(writes(), ['PUT /api/Users/u1']);
    expect(sent()['firstName'], 'Eva');
    expect(sent()['image'], isNull);
    expect(log.last.method, 'GET', reason: 'session user is refreshed');
  });

  testWidgets('customer opens Mis Vehículos', (tester) async {
    await pump(tester, const HomeScreen(), userType: 1);
    await tap(tester, find.byTooltip('Open navigation menu'));
    expect(find.text('Marcas'), findsNothing);
    await tap(tester, find.text('Mis Vehículos'));
    expect(find.byType(UserInfoScreen), findsOneWidget);
    expect(find.text('ABC123'), findsOneWidget);
    expect(find.byIcon(Icons.edit), findsNothing);
  });

  testWidgets('customer sees histories read only', (tester) async {
    await pump(tester, historyInfo, userType: 1);
    expect(find.text('Aceite'), findsWidgets);
    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.byKey(const Key('editHistory')), findsNothing);
  });

  testWidgets('adds a vehicle from user info', (tester) async {
    await pump(tester, const UserInfoScreen(userId: 'u1'));
    await tap(tester, find.byType(FloatingActionButton));
    expect(find.byType(VehicleScreen), findsOneWidget);

    await tap(tester, find.byType(DropdownButtonFormField<int>).at(0));
    await tap(tester, find.text('Aceite').last);
    await tap(tester, find.byType(DropdownButtonFormField<int>).at(1));
    await tap(tester, find.text('Frenos').last);
    await enter(tester, 'Línea', 'Sport');
    await enter(tester, 'Color', 'Azul');
    await enter(tester, 'Modelo', '2022');
    await enter(tester, 'Placa', 'xyz987');
    await tap(tester, find.text('Guardar'));

    expect(writes(), ['POST /api/Vehicles']);
    expect(sent()['model'], 2022);
    expect(sent()['plaque'], 'XYZ987');
    expect(sent()['userId'], 'u1');
    expect(find.byType(UserInfoScreen), findsOneWidget);
  });

  testWidgets('deleting a history leaves its info screen', (tester) async {
    await pump(tester, historyInfo);
    await tap(tester, find.byKey(const Key('editHistory')));
    await tap(tester, find.text('Borrar'));
    await tap(tester, find.text('Sí'));
    expect(writes(), ['DELETE /api/Histories/7']);
    expect(find.text('raiz'), findsOneWidget);
  });

  testWidgets('brand list filters and saves', (tester) async {
    await pump(tester, const BrandsScreen());
    await tap(tester, find.byIcon(Icons.filter_alt));
    await tester.enterText(find.byType(TextField), 'fre');
    await tap(tester, find.text('Filtrar'));
    expect(find.text('Aceite'), findsNothing);
    await tap(tester, find.text('Frenos'));
    await enter(tester, 'Descripción', 'Honda');
    await tap(tester, find.text('Guardar'));
    expect(writes(), ['PUT /api/Brands/2']);
    expect(sent(), {'id': 2, 'description': 'Honda'});
  });

  testWidgets('login validates and has no register button', (tester) async {
    await pump(tester, const LoginScreen());
    expect(find.text('Nuevo Usuario'), findsNothing);
    await tap(tester, find.text('Iniciar Sesión'));
    expect(find.text('Debes ingresar un email.'), findsOneWidget);
    expect(writes(), isEmpty);
  });
}
