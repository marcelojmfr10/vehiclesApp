import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:vehicles_app/models/token.dart';

import 'constants.dart';

class ApiException implements Exception {
  ApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

class ApiHelper {
  ApiHelper({required this.client, required this.isOnline});

  final http.Client client;
  final Future<bool> Function() isOnline;

  /// Returns the raw body so the caller can persist it.
  Future<String> login(String email, String password) async {
    final response = await _send(
      'POST',
      '/api/Account/CreateToken',
      body: {'userName': email, 'password': password},
    );
    if (response.statusCode >= 400) {
      throw ApiException('Email o contraseña incorrectos');
    }
    return response.body;
  }

  Future<List<T>> getList<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson,
    Token token,
  ) async {
    final body = _check(await _send('GET', path, token: token)).body;
    final decoded = body.isEmpty ? null : jsonDecode(body);
    return [
      for (final item in (decoded ?? []) as List)
        fromJson(item as Map<String, dynamic>),
    ];
  }

  Future<T> getOne<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson,
    Token token,
  ) async {
    final response = _check(await _send('GET', path, token: token));
    return fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<void> post(String path, Map<String, dynamic> body, Token token) async {
    _check(await _send('POST', path, body: body, token: token));
  }

  Future<void> put(
    String path,
    Object id,
    Map<String, dynamic> body,
    Token token,
  ) async {
    _check(await _send('PUT', '$path/$id', body: body, token: token));
  }

  Future<void> delete(String path, Object id, Token token) async {
    _check(await _send('DELETE', '$path/$id', token: token));
  }

  http.Response _check(http.Response response) {
    if (response.statusCode < 400) return response;
    throw ApiException(
      response.body.isEmpty
          ? 'Error del servidor (${response.statusCode}).'
          : _plain(response.body),
    );
  }

  String _plain(String body) {
    try {
      final decoded = jsonDecode(body);
      return decoded is String ? decoded : body;
    } on FormatException {
      return body;
    }
  }

  Future<http.Response> _send(
    String method,
    String path, {
    Map<String, dynamic>? body,
    Token? token,
  }) async {
    if (token != null &&
        !DateTime.parse(token.expiration).isAfter(DateTime.now())) {
      throw ApiException(
        'Sus credenciales se han vencido, por favor cierre sesión y vuelva a ingresar al sistema',
      );
    }
    if (!await isOnline()) {
      throw ApiException('Verifica que estés conectado a internet.');
    }

    final request = http.Request(method, Uri.parse('${Constants.apiUrl}$path'));
    request.headers.addAll({
      'content-type': 'application/json',
      'accept': 'application/json',
      if (token != null) 'authorization': 'bearer ${token.token}',
    });
    if (body != null) request.body = jsonEncode(body);

    try {
      return await http.Response.fromStream(await client.send(request));
    } on http.ClientException {
      throw ApiException('No fue posible conectar con el servidor.');
    }
  }
}
