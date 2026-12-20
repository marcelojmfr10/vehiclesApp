import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehicles_app/helpers/api_helper.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/form_provider.dart';

import 'fakes.dart';

ProviderContainer containerWith(ApiHelper api) => ProviderContainer.test(
  retry: (_, _) => null,
  overrides: [apiHelperProvider.overrideWithValue(api)],
);

void main() {
  final log = <http.Request>[];
  setUp(() {
    log.clear();
    SharedPreferences.setMockInitialValues({});
  });

  group('ApiHelper', () {
    test('sends bearer token and json body', () async {
      await fakeApi(log).post('/api/Brands', {'description': 'x'}, fakeToken());
      expect(log.single.headers['authorization'], 'bearer abc');
      expect(jsonDecode(log.single.body), {'description': 'x'});
    });

    test('put and delete append the id', () async {
      final api = fakeApi(log);
      await api.put('/api/Brands', 3, {'id': 3}, fakeToken());
      await api.delete('/api/Brands', 3, fakeToken());
      expect(log.map((r) => '${r.method} ${r.url.path}'), [
        'PUT /api/Brands/3',
        'DELETE /api/Brands/3',
      ]);
    });

    test('expired token never reaches the server', () async {
      await expectLater(
        fakeApi(log).delete('/api/Brands', 1, fakeToken(days: -1)),
        throwsA(isA<ApiException>()),
      );
      expect(log, isEmpty);
    });

    test('offline throws', () async {
      await expectLater(
        fakeApi(log, online: false).delete('/api/Brands', 1, fakeToken()),
        throwsA(predicate((e) => '$e'.contains('internet'))),
      );
    });

    test('error status throws the server message', () async {
      final api = fakeApi(
        log,
        status: 400,
        routes: {'POST /api/Vehicles': 'Placa duplicada'},
      );
      await expectLater(
        api.post('/api/Vehicles', {}, fakeToken()),
        throwsA(predicate((e) => '$e' == 'Placa duplicada')),
      );
    });
  });

  group('Auth', () {
    final routes = {'POST /api/Account/CreateToken': tokenJson()};

    test('restores a remembered session', () async {
      SharedPreferences.setMockInitialValues({
        'isRemembered': true,
        'userBody': jsonEncode(tokenJson()),
      });
      final c = containerWith(fakeApi(log));
      expect((await c.read(authProvider.future))?.user.id, 'u1');
    });

    test('ignores an expired session', () async {
      SharedPreferences.setMockInitialValues({
        'isRemembered': true,
        'userBody': jsonEncode(tokenJson(days: -1)),
      });
      final c = containerWith(fakeApi(log));
      expect(await c.read(authProvider.future), isNull);
    });

    test('login persists when remembered, logout clears', () async {
      final c = containerWith(fakeApi(log, routes: routes));
      c.listen(authProvider, (_, _) {});
      await c.read(authProvider.future);
      await c.read(authProvider.notifier).login('ana@x.com', '123456', true);
      final prefs = await SharedPreferences.getInstance();
      expect(c.read(authProvider).value?.token, 'abc');
      expect(prefs.getBool('isRemembered'), true);
      await c.read(authProvider.notifier).logout();
      expect(c.read(authProvider).value, isNull);
      expect(prefs.getString('userBody'), '');
    });

    test('wrong password throws friendly message', () async {
      final c = containerWith(fakeApi(log, status: 400));
      await c.read(authProvider.future);
      await expectLater(
        c.read(authProvider.notifier).login('a@x.com', '123456', true),
        throwsA(predicate((e) => '$e' == 'Email o contraseña incorrectos')),
      );
    });
  });

  group('FormController', () {
    test('validate stores errors and reports validity', () {
      final c = containerWith(fakeApi(log));
      c.listen(formControllerProvider('a'), (_, _) {});
      final form = c.read(formControllerProvider('a').notifier);
      expect(form.validate({'description': 'obligatorio'}), false);
      expect(
        c.read(formControllerProvider('a')).errors['description'],
        'obligatorio',
      );
      expect(form.validate({'description': null}), true);
    });

    test('run returns the error message and clears busy', () async {
      final c = containerWith(fakeApi(log));
      c.listen(formControllerProvider('a'), (_, _) {});
      final form = c.read(formControllerProvider('a').notifier);
      expect(await form.run(() async => throw ApiException('mal')), 'mal');
      expect(await form.run(() async {}), isNull);
      expect(c.read(formControllerProvider('a')).busy, false);
    });
  });

  group('validators', () {
    test('money accepts zero and comma, rejects text and negatives', () {
      expect(Validators.money('0'), isNull);
      expect(Validators.money('1,5'), isNull);
      expect(Validators.money('abc'), isNotNull);
      expect(Validators.money('-1'), isNotNull);
      expect(Validators.price('0'), isNotNull);
    });

    test('mileage, model, plaque, email', () {
      expect(Validators.mileage('1.5'), isNotNull);
      expect(Validators.mileage('10'), isNull);
      expect(Validators.model('1899'), isNotNull);
      expect(Validators.model('2020'), isNull);
      expect(Validators.plaque('ABC123'), isNull);
      expect(Validators.plaque('12'), isNotNull);
      expect(Validators.email('a@b.com'), isNull);
      expect(Validators.email('a@'), isNotNull);
    });
  });
}
