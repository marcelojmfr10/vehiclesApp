import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehicles_app/models/token.dart';
import 'package:vehicles_app/models/user.dart';
import 'package:vehicles_app/providers/api_provider.dart';

part 'auth_provider.g.dart';

/// Current session; null when nobody is logged in.
@Riverpod(keepAlive: true)
class Auth extends _$Auth {
  @override
  Future<Token?> build() async {
    final prefs = await SharedPreferences.getInstance();
    if (!(prefs.getBool('isRemembered') ?? false)) return null;
    final body = prefs.getString('userBody');
    if (body == null || body.isEmpty) return null;
    final token = Token.fromJson(jsonDecode(body) as Map<String, dynamic>);
    return DateTime.parse(token.expiration).isAfter(DateTime.now())
        ? token
        : null;
  }

  Future<void> login(String email, String password, bool remember) async {
    final body = await ref.read(apiHelperProvider).login(email, password);
    final token = Token.fromJson(jsonDecode(body) as Map<String, dynamic>);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isRemembered', remember);
    await prefs.setString('userBody', remember ? body : '');
    state = AsyncData(token);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isRemembered', false);
    await prefs.setString('userBody', '');
    state = const AsyncData(null);
  }

  /// Reloads the logged user after a profile change.
  Future<void> refreshUser() async {
    final current = state.value;
    if (current == null) return;
    final user = await ref
        .read(apiHelperProvider)
        .getOne('/api/Users/${current.user.id}', User.fromJson, current);
    final token = Token(
      token: current.token,
      expiration: current.expiration,
      user: user,
    );
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('isRemembered') ?? false) {
      await prefs.setString('userBody', jsonEncode(token.toJson()));
    }
    state = AsyncData(token);
  }
}

@riverpod
Token sessionToken(Ref ref) => ref.watch(authProvider).value!;

/// Mechanics (userType 0) manage the workshop; customers only their vehicles.
@riverpod
bool isMechanic(Ref ref) => ref.watch(authProvider).value?.user.userType == 0;
