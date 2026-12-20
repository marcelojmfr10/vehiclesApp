import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:vehicles_app/helpers/api_helper.dart';
import 'package:vehicles_app/models/token.dart';

Map<String, dynamic> userJson({String id = 'u1', int userType = 0}) => {
  'firstName': 'Ana',
  'lastName': 'Paz',
  'documentType': {'id': 1, 'description': 'CC'},
  'document': '123',
  'address': 'Calle 1',
  'imageId': '',
  'imageFullPath': 'http://x/a.png',
  'userType': userType,
  'fullName': 'Ana Paz',
  'id': id,
  'userName': 'ana@x.com',
  'email': 'ana@x.com',
  'phoneNumber': '555',
  'vehiclesCount': 0,
};

Map<String, dynamic> tokenJson({int days = 1, int userType = 0}) => {
  'token': 'abc',
  'expiration': DateTime.now()
      .toUtc()
      .add(Duration(days: days))
      .toIso8601String(),
  'user': userJson(userType: userType),
};

Token fakeToken({int days = 1, int userType = 0}) =>
    Token.fromJson(tokenJson(days: days, userType: userType));

/// ApiHelper backed by a MockClient that records every request.
ApiHelper fakeApi(
  List<http.Request> log, {
  Map<String, Object?> routes = const {},
  int status = 200,
  bool online = true,
}) => ApiHelper(
  client: MockClient((request) async {
    log.add(request);
    final body = routes['${request.method} ${request.url.path}'];
    return http.Response(
      body == null ? '' : jsonEncode(body),
      status,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  }),
  isOnline: () async => online,
);
